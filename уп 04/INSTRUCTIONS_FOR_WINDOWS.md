# Запуск HelpDesk на Windows

1. Установите Visual Studio с рабочей нагрузкой «Разработка классических приложений .NET» и компонентом .NET Framework 4.7 targeting pack.
2. Установите SQL Server Express (экземпляр SQLEXPRESS) и SQL Server Management Studio.
3. Откройте `HelpDesk.sln`.
4. В SSMS выполните `Database/01_CreateDatabase.sql`, затем при желании `Database/02_Verify.sql`.
5. Если имя экземпляра или базы отличается, поправьте `HelpDesk/Data/Database.cs`.
6. Соберите и запустите проект клавишей F5.
7. Проверьте входы `admin` / `Admin123!`, `support1` / `Support123!`, `user1` / `User123!`. Не используйте эти демонстрационные пароли в личных учетных записях.
8. Сделайте фактические снимки экранов для отчетов. Заполните результаты проверки SQL Server и взаимной проверки в отчете №8.

Сборка и запуск не были выполнены при подготовке поставки: здесь нет Windows, .NET Framework и SQL Server.
