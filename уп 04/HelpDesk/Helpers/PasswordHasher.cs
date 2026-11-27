using System;
using System.Security.Cryptography;
namespace HelpDesk.Helpers {
 public static class PasswordHasher {
  private const int Iterations = 100000; private const int SaltSize = 16; private const int HashSize = 32;
  public static string HashPassword(string password) { if (password == null) throw new ArgumentNullException("password"); var salt=new byte[SaltSize]; using(var rng=RandomNumberGenerator.Create()) rng.GetBytes(salt); using(var pbkdf2=new Rfc2898DeriveBytes(password,salt,Iterations)) return Iterations+"$"+Convert.ToBase64String(salt)+"$"+Convert.ToBase64String(pbkdf2.GetBytes(HashSize)); }
  public static bool VerifyPassword(string password,string encoded) { if(string.IsNullOrEmpty(password)||string.IsNullOrEmpty(encoded)) return false; try { var p=encoded.Split('$'); if(p.Length!=3) return false; int iterations=int.Parse(p[0]); if(iterations<10000||iterations>2000000) return false; byte[] salt=Convert.FromBase64String(p[1]), expected=Convert.FromBase64String(p[2]); using(var pbkdf2=new Rfc2898DeriveBytes(password,salt,iterations)) { byte[] actual=pbkdf2.GetBytes(expected.Length); int diff=actual.Length^expected.Length; for(int i=0;i<actual.Length&&i<expected.Length;i++) diff|=actual[i]^expected[i]; return diff==0; } } catch { return false; } }
 }
}
