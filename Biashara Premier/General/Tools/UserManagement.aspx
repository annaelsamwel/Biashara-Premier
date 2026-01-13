<%@ Page Title="User Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserManagement.aspx.cs" Inherits="Biashara_Premier.General.Tools.UserManagement" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<%@ Register Src="~/UserControls/General/Tools/ucGroupRights.ascx" TagPrefix="uc1" TagName="ucGroupRights" %>
<%@ Register Src="~/UserControls/General/Tools/ucUserManagement.ascx" TagPrefix="uc2" TagName="ucUserManagement" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h5>User Management</h5>
    <hr />

    <dx:ASPxPageControl ID="ASPxPageControl1" runat="server" ActiveTabIndex="0" Theme="MaterialCompact" Width="100%">
        <TabPages>
            <dx:TabPage Text="Group Rights"><ContentCollection>
<dx:ContentControl runat="server">
    <uc1:ucGroupRights runat="server" ID="ucGroupRights" />
</dx:ContentControl>
</ContentCollection>
            </dx:TabPage>
              <dx:TabPage Text="User Management"><ContentCollection>
<dx:ContentControl runat="server">
    <uc2:ucUserManagement runat="server" id="ucUserManagement" />
</dx:ContentControl>
</ContentCollection>
            </dx:TabPage>
        </TabPages>
    </dx:ASPxPageControl>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ScriptPlace" runat="server">
    <script>
        var CurrentRightGroup = 0;
         var CurrentUserID = 0;
    </script>
</asp:Content>
