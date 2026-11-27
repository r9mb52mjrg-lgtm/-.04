using System.Data.SqlClient; using System.Windows; using HelpDesk.Helpers; using HelpDesk.Services;
namespace HelpDesk.Views {
 public partial class LoginWindow : Window {
  private readonly AuthService authService=new AuthService();
  public LoginWindow(){InitializeComponent(); LoginTextBox.Focus();}
  private void LoginButton_Click(object sender,RoutedEventArgs e){ var login=LoginTextBox.Text.Trim(); var password=PasswordInput.Password; if(string.IsNullOrWhiteSpace(login)||string.IsNullOrEmpty(password)){MessageBox.Show("Введите логин и пароль.","Проверка данных",MessageBoxButton.OK,MessageBoxImage.Warning);return;} try { var user=authService.Authenticate(login,password); if(user==null){MessageBox.Show("Неверный логин или пароль либо учетная запись отключена.","Вход не выполнен",MessageBoxButton.OK,MessageBoxImage.Warning);return;} UserSession.Start(user); var main=new MainWindow(); Application.Current.MainWindow=main; main.Show(); Close(); } catch(SqlException ex){MessageBox.Show("Не удалось подключиться к базе данных. Проверьте SQL Server и настройки подключения.

"+ex.Message,"Ошибка базы данных",MessageBoxButton.OK,MessageBoxImage.Error);} }
 }
}
