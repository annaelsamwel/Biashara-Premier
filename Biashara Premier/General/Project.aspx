<%@ Page Title="" Language="C#" MasterPageFile="~/General/GeneralSettings.master" AutoEventWireup="true" CodeBehind="Project.aspx.cs" Inherits="Biashara_Premier.General.Project" %>
<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="GeneralTitle" runat="server">
    /Project
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="GeneralContent" runat="server">
    <dx:ASPxGridView ID="ASPxGridView1" runat="server" AutoGenerateColumns="False" KeyFieldName="CenterID" DataSourceID="ObjectDataSource1" EnableTheming="True" Theme="MaterialCompact" Width="100%">
        <SettingsEditing Mode="PopupEditForm">
        </SettingsEditing>
        <SettingsPopup>
            <EditForm HorizontalAlign="Center" Modal="True" VerticalAlign="WindowCenter">
            </EditForm>
        </SettingsPopup>
        <SettingsSearchPanel Visible="True" />
        <EditFormLayoutProperties>
            <Items>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Description">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Blocked">
                </dx:GridViewColumnLayoutItem>
                <dx:EditModeCommandLayoutItem ColSpan="1">
                </dx:EditModeCommandLayoutItem>
            </Items>
        </EditFormLayoutProperties>
        <Columns>
            <dx:GridViewDataTextColumn FieldName="CenterID" LoadReadOnlyValueFromDataModel="True" VisibleIndex="0" Visible="False">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Description" LoadReadOnlyValueFromDataModel="True" VisibleIndex="1">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataCheckColumn FieldName="isProject" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2" Visible="False">
            </dx:GridViewDataCheckColumn>
            <dx:GridViewDataCheckColumn FieldName="Blocked" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3">
            </dx:GridViewDataCheckColumn>
            <dx:GridViewDataTextColumn FieldName="CreatedBy" LoadReadOnlyValueFromDataModel="True" VisibleIndex="4" Visible="False">
            </dx:GridViewDataTextColumn>
            <dx:GridViewCommandColumn ShowEditButton="True" VisibleIndex="5" ShowNewButtonInHeader="True">
            </dx:GridViewCommandColumn>
        </Columns>
    </dx:ASPxGridView>
    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" InsertMethod="SaveCenter" SelectMethod="GetCenters" TypeName="Biashara_Premier.Services.General.CenterService" UpdateMethod="SaveCenter">
        <InsertParameters>
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="isProject" Type="Int32" DefaultValue="1" />
            <asp:Parameter Name="Blocked" Type="Boolean" />
            <asp:Parameter Name="CenterID" Type="Int32" />
        </InsertParameters>
        <SelectParameters>
            <asp:Parameter DefaultValue="1" Name="isProject" Type="Int32" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="isProject" Type="Int32" DefaultValue="1" />
            <asp:Parameter Name="Blocked" Type="Boolean" />
            <asp:Parameter Name="CenterID" Type="Int32" />
        </UpdateParameters>
    </asp:ObjectDataSource>
</asp:Content>
