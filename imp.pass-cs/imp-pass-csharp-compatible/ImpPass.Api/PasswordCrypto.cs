using System.Security.Cryptography;
using System.Text;
using Org.BouncyCastle.Crypto.Modes;
using Org.BouncyCastle.Crypto.Engines;
using Org.BouncyCastle.Crypto.Parameters;

namespace ImpPass.Api;
public static class PasswordCrypto {
    public static string StableId(string value) => Base64UrlEncode(SHA1.HashData(Encoding.UTF8.GetBytes(value)));
    public static string Base64UrlEncode(byte[] bytes) => Convert.ToBase64String(bytes).TrimEnd('=').Replace('+','-').Replace('/','_');
    public static byte[] Base64UrlDecode(string value) { var s=value.Replace('-','+').Replace('_','/'); s += s.Length%4 switch { 2=>"==", 3=>"=", 0=>"", _=>throw new FormatException("Invalid base64url") }; return Convert.FromBase64String(s); }
    public static string EncodeText(string value) => Base64UrlEncode(Encoding.UTF8.GetBytes(value));
    public static string DecodeText(string value) => Encoding.UTF8.GetString(Base64UrlDecode(value));
    public static byte[] NewAesKey() => RandomNumberGenerator.GetBytes(32);
    public static Dictionary<string,object> ToJwk(byte[] key) => new() { ["kty"]="oct", ["k"]=Base64UrlEncode(key), ["alg"]="A256GCM", ["key_ops"]=new[]{"encrypt","decrypt"}, ["ext"]=true };
    public static byte[] KeyFromJwkMap(IDictionary<string,object> jwk) => Base64UrlDecode(Convert.ToString(jwk["k"])!);
    public static EncryptedValue Encrypt(string plaintext, byte[] key) {
        // The JS implementation uses 32-byte GCM IVs; BouncyCastle supports this legacy format.
        var iv=RandomNumberGenerator.GetBytes(32); var input=Encoding.UTF8.GetBytes(plaintext); var output=new byte[input.Length+16];
        var gcm=new GcmBlockCipher(new AesEngine()); gcm.Init(true,new AeadParameters(new KeyParameter(key),128,iv)); var n=gcm.ProcessBytes(input,0,input.Length,output,0); n+=gcm.DoFinal(output,n);
        return new EncryptedValue(Base64UrlEncode(output[..n]),Base64UrlEncode(iv));
    }
    public static string Decrypt(EncryptedValue encrypted, byte[] key) {
        var iv=Base64UrlDecode(encrypted.Iv); var input=Base64UrlDecode(encrypted.Cipher); var output=new byte[input.Length];
        var gcm=new GcmBlockCipher(new AesEngine()); gcm.Init(false,new AeadParameters(new KeyParameter(key),128,iv)); var n=gcm.ProcessBytes(input,0,input.Length,output,0); n+=gcm.DoFinal(output,n);
        return Encoding.UTF8.GetString(output,0,n);
    }
}
public sealed record EncryptedValue(string Cipher,string Iv);
public sealed record PasswordRecord(string Id,string Pid,string Password);
public sealed record SessionContext(string SessionId,string UserId,byte[] Key,long ExpiresOn);
public sealed class ApiException(int statusCode,string message) : Exception(message) { public int StatusCode {get;}=statusCode; }
