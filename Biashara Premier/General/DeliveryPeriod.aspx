<%@ Page Title="Delivery Period" Language="C#" MasterPageFile="~/General/GeneralSettings.master" AutoEventWireup="true" CodeBehind="DeliveryPeriod.aspx.cs" Inherits="Biashara_Premier.General.DeliveryPeriod" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="GeneralTitle" runat="server">
    /Delivery Period
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="GeneralContent" runat="server">
    <dx:ASPxGridView ID="ASPxGridView1" runat="server" AutoGenerateColumns="False" KeyFieldName="PeriodID" DataSourceID="ObjectDataSource1" EnableTheming="True" Theme="MaterialCompact" Width="100%">
        <SettingsEditing Mode="PopupEditForm">
        </SettingsEditing>
        <SettingsPopup>
            <EditForm HorizontalAlign="Center" Modal="True" VerticalAlign="WindowCenter">
            </EditForm>
        </SettingsPopup>
        <SettingsSearchPanel Visible="True" />
        <Columns>
            <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" VisibleIndex="4">
            </dx:GridViewCommandColumn>
            <dx:GridViewDataTextColumn FieldName="PeriodID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="0">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Description" LoadReadOnlyValueFromDataModel="True" VisibleIndex="1">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn Caption="No Days" FieldName="Days" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataCheckColumn FieldName="Blocked" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3">
            </dx:GridViewDataCheckColumn>
        </Columns>
    </dx:ASPxGridView>
    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" InsertMethod="SaveDeliveryPeriod" SelectMethod="GetDeliveryPeriods" TypeName="Biashara_Premier.Services.General.DeliveryPeriodService" UpdateMethod="SaveDeliveryPeriod">
        <InsertParameters>
            <asp:Parameter Name="Days" Type="Int32" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="Blocked" Type="Boolean" />
            <asp:Parameter Name="PeriodID" Type="Int32" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="Days" Type="Int32" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="Blocked" Type="Boolean" />
            <asp:Parameter Name="PeriodID" Type="Int32" />
        </UpdateParameters>
    </asp:ObjectDataSource>
</asp:Content>
