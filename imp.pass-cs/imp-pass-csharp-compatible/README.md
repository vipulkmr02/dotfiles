# Imp.Pass C# API port source package

This archive contains source files for `dotnet/ImpPass.Api`. It is not a precompiled binary.

## Build from the beginning

1. Extract this archive.
2. Enter the project folder: `cd ImpPass.Api`.
3. Restore NuGet dependencies: `dotnet restore`.
4. Compile: `dotnet build`.
5. Configure Google Application Default Credentials and project ID, then run: `export GOOGLE_CLOUD_PROJECT="your-project-id"; dotnet run`.

The .NET CLI does not write application logic. `dotnet new webapi` scaffolds a template; `.csproj` describes the project/dependencies; `.cs` files implement behavior; `dotnet restore` downloads dependencies; `dotnet build` compiles.

## Files

- `ImpPass.Api.csproj`: project definition, .NET 10 target, NuGet packages.
- `Program.cs`: routes, HTTP behavior, dependency registration, error handling.
- `ImpPassStore.cs`: Firestore operations and user/session/password records.
- `PasswordCrypto.cs`: JS-style SHA-1/base64url IDs, base64url helpers, JWK key representation, AES-GCM format.
- `appsettings.json`: logging defaults.

## Compatibility facts and serious limitation

This source follows the observed JS Firestore conventions: user IDs and pID IDs are `base64url(SHA1(UTF8(value)))`; password hashes are `base64url(UTF8(BCrypt hash))`; sessions are stored in `sessions` with `userId`, JWK-shaped `key`, and epoch-millisecond timestamps; password documents are under `data/{userId}/passwords` with `pID` and `enc: {cipher, iv}`. JS `encryptwjkey` uses AES-GCM with a 32-byte IV, so BouncyCastle is included to support that legacy IV length.

**Critical original JavaScript bug:** `src/crypt.ts` generates a fresh random 32-byte PBKDF2 salt inside every `deriveKey()` call and does not persist it. `getKey()` therefore creates a different AES key each login. `src/middlewares.ts` calls `getKey(password)` on login, so the next login generally cannot decrypt records encrypted under a previous session's key. The standalone `encrypt()` and `decrypt()` helpers have the same problem because each derives a key with a new salt.

A C# port cannot recover a missing historical salt or key from the master password alone. This package preserves the observed data shapes and supports the session-key encryption format, but **cannot safely guarantee decryption of legacy records from a previous login**. Do not test against valuable production records or run change-password operations until this is addressed. The proper fix needs a versioned, shared key-derivation/migration design in both JS and C# and access to the actual old decryption key to migrate existing records.

## Verification

This source package has not been compiled or integration-tested against your Google Cloud project. Run `dotnet restore` and `dotnet build`, then test against a disposable Firestore project. Do not commit credentials or service-account JSON files.
