<%@ Page Title="Currency" Language="C#" MasterPageFile="~/General/GeneralSettings.master" AutoEventWireup="true" CodeBehind="Currency.aspx.cs" Inherits="Biashara_Premier.General.Currency" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="GeneralTitle" runat="server">
    /Currency
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="GeneralContent" runat="server">
    <dx:ASPxGridView ID="ASPxGridView1" KeyFieldName="CurrencyID" runat="server" AutoGenerateColumns="False" DataSourceID="ObjectDataSource1" EnableTheming="True" Theme="MaterialCompact" Width="100%">
        <SettingsEditing Mode="PopupEditForm">
        </SettingsEditing>
        <Columns>
            <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" VisibleIndex="5">
            </dx:GridViewCommandColumn>
            <dx:GridViewDataTextColumn FieldName="CurrencyID" LoadReadOnlyValueFromDataModel="True" VisibleIndex="0" Visible="False">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Currency" LoadReadOnlyValueFromDataModel="True" VisibleIndex="1" Caption="Symbol">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Description" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataCheckColumn FieldName="isLocal" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3">
            </dx:GridViewDataCheckColumn>
            <dx:GridViewDataTextColumn FieldName="Rate" LoadReadOnlyValueFromDataModel="True" VisibleIndex="4">
            </dx:GridViewDataTextColumn>
        </Columns>
    </dx:ASPxGridView>
    <asp:ObjectDataSource ID="ObjectDataSource1"  runat="server" InsertMethod="SaveCurrency" SelectMethod="GetCurrencys" TypeName="Biashara_Premier.Services.General.CurrencyService" UpdateMethod="SaveCurrency">
        <InsertParameters>
            <asp:Parameter Name="CurrencyID" Type="Int32" />
            <asp:Parameter Name="Currency" Type="String" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="Local" Type="Boolean" />
            <asp:Parameter Name="Rate" Type="Single" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="CurrencyID" Type="Int32" />
            <asp:Parameter Name="Currency" Type="String" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="Local" Type="Boolean" />
            <asp:Parameter Name="Rate" Type="Single" />
        </UpdateParameters>
    </asp:ObjectDataSource>
</asp:Content>
