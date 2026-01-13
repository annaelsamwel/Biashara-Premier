<%@ Page Title="" Language="C#" MasterPageFile="~/General/GeneralSettings.master" AutoEventWireup="true" CodeBehind="Machinery.aspx.cs" Inherits="Biashara_Premier.General.Machinery" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="GeneralTitle" runat="server">
    /Machinery
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="GeneralContent" runat="server">

    <br />
    <dx:ASPxGridView ID="ASPxGridView1" runat="server" AutoGenerateColumns="False" DataSourceID="ObjectDataSource1" EnableTheming="True" Theme="MaterialCompact" Width="100%" KeyFieldName="ID">
        <SettingsEditing Mode="PopupEditForm">
        </SettingsEditing>
        <SettingsPopup>
            <EditForm HorizontalAlign="Center" VerticalAlign="WindowCenter" Width="800px">
            </EditForm>
        </SettingsPopup>
        <EditFormLayoutProperties ColCount="2" ColumnCount="2">
            <Items>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Description">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Number">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Machinery Type">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Energy Type">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Unit Type">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Energy UOM">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Energy Unit">
                </dx:GridViewColumnLayoutItem>
                <dx:EditModeCommandLayoutItem ColSpan="2" ColumnSpan="2" HorizontalAlign="Right">
                </dx:EditModeCommandLayoutItem>
            </Items>
        </EditFormLayoutProperties>
        <Columns>
            <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" VisibleIndex="8">
            </dx:GridViewCommandColumn>
            <dx:GridViewDataTextColumn FieldName="ID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="0">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Description" LoadReadOnlyValueFromDataModel="True" VisibleIndex="1">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Number" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn Caption="Energy Unit" FieldName="Unit" LoadReadOnlyValueFromDataModel="True" VisibleIndex="6">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataComboBoxColumn FieldName="MachineryType" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3">
                <PropertiesComboBox DataSourceID="MachineryTypeDataSource" TextField="AttrDescription" ValueField="attrId">
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataComboBoxColumn FieldName="EnergyType" LoadReadOnlyValueFromDataModel="True" VisibleIndex="4">
                <PropertiesComboBox DataSourceID="EnergyTypeDataSource" TextField="AttrDescription" ValueField="attrId">
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataComboBoxColumn Caption="Unit Type" FieldName="EnergyConsuptionUnitType" LoadReadOnlyValueFromDataModel="True" VisibleIndex="5">
                <PropertiesComboBox DataSourceID="UnitTypeDataSource" TextField="AttrDescription" ValueField="attrId">
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataComboBoxColumn FieldName="EnergyUOM" LoadReadOnlyValueFromDataModel="True" VisibleIndex="7">
                <PropertiesComboBox DataSourceID="UOMDataSource" TextField="AttrDescription" ValueField="attrId">
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
        </Columns>
    </dx:ASPxGridView>
    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" SelectMethod="GetMachineries" TypeName="Biashara_Premier.Services.MachineryService" DataObjectTypeName="Biashara_Premier.Services.MachineryService+MachineryModel" InsertMethod="SaveMachinery" UpdateMethod="SaveMachinery"></asp:ObjectDataSource>
    <asp:ObjectDataSource ID="MachineryTypeDataSource" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.GeneralSettings">
        <SelectParameters>
            <asp:Parameter DefaultValue="129" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="EnergyTypeDataSource" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.GeneralSettings">
        <SelectParameters>
            <asp:Parameter DefaultValue="130" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="UnitTypeDataSource" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.GeneralSettings">
        <SelectParameters>
            <asp:Parameter DefaultValue="131" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="UOMDataSource" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.GeneralSettings">
        <SelectParameters>
            <asp:Parameter DefaultValue="132" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
    </asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ScriptPlace" runat="server">
</asp:Content>
