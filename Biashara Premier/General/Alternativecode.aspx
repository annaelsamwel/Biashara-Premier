<%@ Page Title="Alternative code" Language="C#" MasterPageFile="~/General/GeneralSettings.master" AutoEventWireup="true" CodeBehind="Alternativecode.aspx.cs" Inherits="Biashara_Premier.General.Alternativecode" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="GeneralTitle" runat="server">
    /Alternative code
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="GeneralContent" runat="server">
    <dx:ASPxGridView ID="ASPxGridView1" runat="server" AutoGenerateColumns="False" KeyFieldName="ParentID; ChildID" DataSourceID="ObjectDataSource1" EnableTheming="True" Theme="MaterialCompact" Width="100%">
        <SettingsEditing Mode="PopupEditForm">
        </SettingsEditing>
        <SettingsPopup>
            <EditForm HorizontalAlign="Center" Modal="True" VerticalAlign="WindowCenter">
            </EditForm>
        </SettingsPopup>
        <SettingsSearchPanel Visible="True" />
        <EditFormLayoutProperties>
            <Items>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Parent">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Child">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Quantity">
                </dx:GridViewColumnLayoutItem>
                <dx:EditModeCommandLayoutItem ColSpan="1">
                </dx:EditModeCommandLayoutItem>
            </Items>
        </EditFormLayoutProperties>
        <Columns>
            <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" VisibleIndex="3">
            </dx:GridViewCommandColumn>
            <dx:GridViewDataTextColumn FieldName="Quantity" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataComboBoxColumn Caption="Parent" FieldName="ParentID" LoadReadOnlyValueFromDataModel="True" VisibleIndex="0">
                <PropertiesComboBox DataSourceID="ParentDataSource" TextField="Description" ValueField="ID">
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataComboBoxColumn Caption="Child" FieldName="ChildID" LoadReadOnlyValueFromDataModel="True" VisibleIndex="1">
                <PropertiesComboBox DataSourceID="ChildDataSource" TextField="Description" ValueField="ID">
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
        </Columns>
    </dx:ASPxGridView>
    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" InsertMethod="SaveAltenativeCode" SelectMethod="GetAlternativeCodes" TypeName="Biashara_Premier.Services.ArticleService" UpdateMethod="SaveAltenativeCode">
        <InsertParameters>
            <asp:Parameter Name="ParentID" Type="Int32" />
            <asp:Parameter Name="ChildID" Type="Int32" />
            <asp:Parameter Name="Quantity" Type="Single" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="ParentID" Type="Int32" />
            <asp:Parameter Name="ChildID" Type="Int32" />
            <asp:Parameter Name="Quantity" Type="Single" />
        </UpdateParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="ParentDataSource" runat="server" SelectMethod="GetArticlesByBOM" TypeName="Biashara_Premier.Services.ArticleService">
        <SelectParameters>
            <asp:Parameter DefaultValue="28" Name="BOM" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="ChildDataSource" runat="server" SelectMethod="GetArticlesByBOM" TypeName="Biashara_Premier.Services.ArticleService">
        <SelectParameters>
            <asp:Parameter DefaultValue="30" Name="BOM" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
</asp:Content>
