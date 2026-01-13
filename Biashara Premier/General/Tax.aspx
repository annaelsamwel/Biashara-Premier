<%@ Page Title="Tax" Language="C#" MasterPageFile="~/General/GeneralSettings.master" AutoEventWireup="true" CodeBehind="Tax.aspx.cs" Inherits="Biashara_Premier.General.Tax" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="GeneralTitle" runat="server">
    /Tax
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="GeneralContent" runat="server">
    <dx:ASPxGridView ID="ASPxGridView1" runat="server" KeyFieldName="TaxID" AutoGenerateColumns="False" DataSourceID="ObjectDataSource1" EnableTheming="True" Theme="MaterialCompact" Width="100%">
        <SettingsEditing Mode="PopupEditForm">
        </SettingsEditing>
        <Columns>
            <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" VisibleIndex="5">
            </dx:GridViewCommandColumn>
            <dx:GridViewDataTextColumn FieldName="TaxID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="0">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Tax" LoadReadOnlyValueFromDataModel="True" VisibleIndex="1">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Rate" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Description" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="EFDCategory" LoadReadOnlyValueFromDataModel="True" VisibleIndex="4">
            </dx:GridViewDataTextColumn>
        </Columns>
    </dx:ASPxGridView>
    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" InsertMethod="SaveTax" SelectMethod="GetTaxes" TypeName="Biashara_Premier.Services.General.TaxService" UpdateMethod="SaveTax">
        <InsertParameters>
            <asp:Parameter Name="TaxID" Type="Int32" />
            <asp:Parameter Name="Tax" Type="String" />
            <asp:Parameter Name="Rate" Type="Single" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="EFDCategory" Type="Int32" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="TaxID" Type="Int32" />
            <asp:Parameter Name="Tax" Type="String" />
            <asp:Parameter Name="Rate" Type="Single" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="EFDCategory" Type="Int32" />
        </UpdateParameters>
    </asp:ObjectDataSource>
</asp:Content>
