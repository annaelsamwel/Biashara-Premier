<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Biashara_Premier.Login" %>
<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   
     <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Biashara Premier Login</title>
    <link href="~/lib/bootstrap/dist/css/bootstrap.min.css" rel="stylesheet" />
      <link href="~/Content/adminlte.min.css" rel="stylesheet" />
    <link href="~/Content/site.css" rel="stylesheet" />
    <style>
body{
    background-image:url('image/20210824.jpg');
          background-size:cover;
}
.btn-lightblue{
    background-color:#3C8DBC;
}
    </style>
</head>
<body>
    <form id="form1" runat="server" autocomplete="off">
        <div>
           
                        <div class="row" style="margin-top:100px">
                            <div class="col-sm-4"></div>
                             <div class="col-sm-4">
                                 <div class="card">
                                     <div class="card-header bg-lightblue text-center text-white">
                                         <h6>Biashara Premier - Login</h6>
                                     </div>
                                     <div class="card-body">
                                         <div class="form-group">
                                             <label>User Name</label> <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Enter User Name" ControlToValidate="txtUserNam" Font-Size="9pt" ForeColor="Red"></asp:RequiredFieldValidator>
                                             <asp:TextBox ID="txtUserNam" CssClass="form-control" runat="server"></asp:TextBox>
                                         </div>
                                         <div class="form-group">
                                             <label>Password</label> <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Enter Password" ControlToValidate="txtPassword" Font-Size="9pt" ForeColor="Red"></asp:RequiredFieldValidator>
                                             <asp:TextBox ID="txtPassword" CssClass="form-control" runat="server" TextMode="Password"></asp:TextBox>
                                         </div>
                                         <div class="w-100">
                                         <dx:ASPxButton ID="ASPxButton1" runat="server" Text="Login"   OnClick="ASPxButton1_Click" Theme="MaterialCompact" CssClass="btn-lightblue"></dx:ASPxButton>
                                             <a href="#" class="float-right text-lightblue">Reset Password</a>
                                         </div>
                                     </div>
                                 </div>
                             </div>
                             <div class="col-sm-4"></div>
                        </div>
                  
        </div>

        <asp:ScriptManager runat="server">
                <Scripts>
                   
                   
                    <asp:ScriptReference Path="~/lib/jquery/dist/jquery.min.js" />
                    <asp:ScriptReference Path="~/lib/bootstrap/dist/js/bootstrap.bundle.min.js" />
                   
                </Scripts>
            </asp:ScriptManager>
    </form>
</body>
</html>
