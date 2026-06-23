// page 90100 LoginPage
// {
//     PageType = Card;
//     ApplicationArea = All;
//     UsageCategory = Administration;

//     layout
//     {
//         area(Content)
//         {
//             usercontrol(LoginControl; LoginControlAddIn)
//             {
//                 ApplicationArea = All;

//                 trigger Login(UserName: Text; Password: Text)
//                 begin
//                     if (UserName = 'admin') and (Password = '123') then
//                         Message('Login Success')
//                     else
//                         CurrPage.LoginControl.SetMessage('Invalid Username or Password');
//                 end;
//             }
//         }
//     }
// }