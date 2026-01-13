<%@ Page Title="Defaults" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Defaults.aspx.cs" Inherits="Biashara_Premier.General.Defaults" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<%@ Register Src="~/UserControls/General/GeneralDefaults.ascx" TagPrefix="uc1" TagName="GeneralDefaults" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h5>Defaults</h5>
    <hr />
    <div>
<dx:ASPxPageControl ID="ASPxPageControl1" runat="server" ClientInstanceName="GeneralDefaultCallBack" Theme="MaterialCompact" Width="100%" ActiveTabIndex="0" EnableTabScrolling="True" Height="400px" TabPosition="Left">
        <TabPages>
            <dx:TabPage Text="General Defaults">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl1" runat="server">
                        <uc1:GeneralDefaults runat="server" ID="GeneralDefaults1" />
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="POS Defaults">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl2" runat="server">

                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="Account Defaults">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl3" runat="server">

                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="Inventory Defaults">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl4" runat="server">

                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="Asset Defaults">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl5" runat="server">

                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>
    </dx:ASPxPageControl>
    </div>
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ScriptPlace" runat="server">

</asp:Content>