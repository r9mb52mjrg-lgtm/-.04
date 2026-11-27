using System.Data.SqlClient;
namespace HelpDesk.Data {
 public static class Database {
  // Change InitialCatalog to the database name created by Database/01_CreateDatabase.sql.
  private const string ConnectionString = @"Data Source=localhost\SQLEXPRESS;Initial Catalog=HelpDesk_Volobuev;Integrated Security=True;Encrypt=False;";
  public static SqlConnection GetConnection(){ return new SqlConnection(ConnectionString); }
 }
}
