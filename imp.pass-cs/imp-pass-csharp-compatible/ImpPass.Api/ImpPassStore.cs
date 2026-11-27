using System.Security.Cryptography;
using Google.Cloud.Firestore;
using BCrypt.Net;

namespace ImpPass.Api;
public sealed class ImpPassStore(FirestoreDb db) {
    private readonly CollectionReference users=db.Collection("users"), sessions=db.Collection("sessions"), data=db.Collection("data");
    public async Task RegisterAsync(string email,string password) {
        var id=PasswordCrypto.StableId(email); var reference=users.Document(id); if((await reference.GetSnapshotAsync()).Exists) throw new ApiException(400,"User exists");
        // JS stores base64url(UTF8(BCrypt hash)).
        await reference.SetAsync(new Dictionary<string,object>{{"email",email},{"passwordHash",PasswordCrypto.EncodeText(BCrypt.HashPassword(password,10))}});
    }
    public async Task<SessionContext> AuthenticateAsync(string email,string password) {
        var userId=PasswordCrypto.StableId(email); var user=await users.Document(userId).GetSnapshotAsync(); if(!user.Exists) throw new ApiException(400,"User not found");
        var stored=user.GetValue<string>("passwordHash"); string hash; try { hash=PasswordCrypto.DecodeText(stored); } catch(FormatException) { hash=stored; }
        if(!BCrypt.Verify(password,hash)) throw new ApiException(400,"Wrong Password");
        // Mirrors the JS session shape, but cannot recover the JS project's lost PBKDF2 salt.
        return await CreateSessionAsync(userId,PasswordCrypto.NewAesKey());
    }
    public async Task<SessionContext?> GetSessionAsync(string id) {
        var reference=sessions.Document(id); var snap=await reference.GetSnapshotAsync(); if(!snap.Exists) return null;
        var expiry=snap.GetValue<long>("expireOn"); if(DateTimeOffset.UtcNow.ToUnixTimeMilliseconds()>expiry) { await reference.DeleteAsync(); return null; }
        var key=PasswordCrypto.KeyFromJwkMap(snap.GetValue<Dictionary<string,object>>("key")); var userId=snap.GetValue<string>("userId"); var now=DateTimeOffset.UtcNow.ToUnixTimeMilliseconds(); var next=now+600_000;
        await reference.UpdateAsync(new Dictionary<string,object>{{"lastUsedOn",now},{"expireOn",next}}); return new SessionContext(id,userId,key,next);
    }
    private async Task<SessionContext> CreateSessionAsync(string userId,byte[] key) {
        var id=PasswordCrypto.Base64UrlEncode(RandomNumberGenerator.GetBytes(32)); var now=DateTimeOffset.UtcNow.ToUnixTimeMilliseconds(); var expiry=now+600_000;
        await sessions.Document(id).SetAsync(new Dictionary<string,object>{{"userId",userId},{"key",PasswordCrypto.ToJwk(key)},{"createdOn",now},{"lastUsedOn",now},{"expireOn",expiry}}); return new SessionContext(id,userId,key,expiry);
    }
    public async Task CreatePasswordAsync(string pid,string password,SessionContext session) {
        var doc=PasswordDoc(session.UserId,pid); if((await doc.GetSnapshotAsync()).Exists) throw new ApiException(409,"'pID' used, Please use a unique pID"); var enc=PasswordCrypto.Encrypt(password,session.Key);
        await doc.SetAsync(new Dictionary<string,object>{{"pID",pid},{"enc",new Dictionary<string,object>{{"cipher",enc.Cipher},{"iv",enc.Iv}}}});
    }
    public async Task<PasswordRecord> GetPasswordAsync(string pid,SessionContext session) { var doc=await PasswordDoc(session.UserId,pid).GetSnapshotAsync(); if(!doc.Exists) throw new ApiException(400,"Given 'pID' not found"); return new PasswordRecord(doc.Id,doc.GetValue<string>("pID"),PasswordCrypto.Decrypt(ReadEncrypted(doc),session.Key)); }
    public async Task<IReadOnlyList<PasswordRecord>> GetAllPasswordsAsync(SessionContext session) { var snap=await data.Document(session.UserId).Collection("passwords").GetSnapshotAsync(); var list=new List<PasswordRecord>(); foreach(var doc in snap.Documents) list.Add(new(doc.Id,doc.GetValue<string>("pID"),PasswordCrypto.Decrypt(ReadEncrypted(doc),session.Key))); return list; }
    public async Task DeletePasswordAsync(string pid,SessionContext session) { var doc=PasswordDoc(session.UserId,pid); if(!(await doc.GetSnapshotAsync()).Exists) throw new ApiException(400,"Given 'pID' not found"); await doc.DeleteAsync(); }
    public async Task UpdatePasswordAsync(string pid,string password,SessionContext session) { var doc=PasswordDoc(session.UserId,pid); if(!(await doc.GetSnapshotAsync()).Exists) throw new ApiException(400,"Given 'pID' not found"); var enc=PasswordCrypto.Encrypt(password,session.Key); await doc.UpdateAsync("enc",new Dictionary<string,object>{{"cipher",enc.Cipher},{"iv",enc.Iv}}); }
    public async Task UpdatePidAsync(string pid,string newPid,SessionContext session) { var oldRef=PasswordDoc(session.UserId,pid); var old=await oldRef.GetSnapshotAsync(); if(!old.Exists) throw new ApiException(400,"Given 'pID' not found"); var newRef=PasswordDoc(session.UserId,newPid); if((await newRef.GetSnapshotAsync()).Exists) throw new ApiException(409,"'pID' used, Please use a unique pID"); var enc=ReadEncrypted(old); await newRef.SetAsync(new Dictionary<string,object>{{"pID",newPid},{"enc",new Dictionary<string,object>{{"cipher",enc.Cipher},{"iv",enc.Iv}}}}); await oldRef.DeleteAsync(); }
    public async Task<int> ChangeMasterPasswordAsync(string newPassword,SessionContext session) {
        var userRef=users.Document(session.UserId); if(!(await userRef.GetSnapshotAsync()).Exists) throw new ApiException(400,"User not found"); var newKey=PasswordCrypto.NewAesKey(); var collection=data.Document(session.UserId).Collection("passwords"); var snap=await collection.GetSnapshotAsync(); var count=0;
        foreach(var doc in snap.Documents) { var plain=PasswordCrypto.Decrypt(ReadEncrypted(doc),session.Key); var enc=PasswordCrypto.Encrypt(plain,newKey); await doc.Reference.UpdateAsync("enc",new Dictionary<string,object>{{"cipher",enc.Cipher},{"iv",enc.Iv}}); count++; }
        await userRef.UpdateAsync("passwordHash",PasswordCrypto.EncodeText(BCrypt.HashPassword(newPassword,10))); await sessions.Document(session.SessionId).UpdateAsync("key",PasswordCrypto.ToJwk(newKey)); return count;
    }
    public async Task<string?> GetEmailAsync(string userId) { var doc=await users.Document(userId).GetSnapshotAsync(); return doc.Exists?doc.GetValue<string>("email"):null; }
    private DocumentReference PasswordDoc(string userId,string pid)=>data.Document(userId).Collection("passwords").Document(PasswordCrypto.StableId(pid));
    private static EncryptedValue ReadEncrypted(DocumentSnapshot doc) { var map=doc.GetValue<Dictionary<string,object>>("enc"); return new(Convert.ToString(map["cipher"])!,Convert.ToString(map["iv"])!); }
}
