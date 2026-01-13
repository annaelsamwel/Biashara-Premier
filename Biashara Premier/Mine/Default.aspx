<%@ Page Title="Mine Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Biashara_Premier.Mine.Default" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="Headers" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h5>Mining Project</h5>
    <dx:ASPxGridView ID="grvData" runat="server" KeyFieldName="ID" AutoGenerateColumns="False" DataSourceID="MinProjectDataSource" EnableTheming="True" Theme="MaterialCompact" Width="100%">
        <SettingsEditing Mode="PopupEditForm">
        </SettingsEditing>
        <SettingsPopup>
            <EditForm HorizontalAlign="Center" Modal="True" VerticalAlign="WindowCenter" Width="800px">
            </EditForm>
        </SettingsPopup>
        <EditFormLayoutProperties ColCount="2" ColumnCount="2">
            <Items>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Mine Name">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Start Date">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="2" ColumnName="Description" ColumnSpan="2">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Mineral Reserve">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="UOM">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Mine Category">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Mineral Type">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="City">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Country">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="2" ColumnName="Location" ColumnSpan="2">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Latitude">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Longitude">
                </dx:GridViewColumnLayoutItem>
                <dx:EditModeCommandLayoutItem ColSpan="2" ColumnSpan="2" HorizontalAlign="Right">
                </dx:EditModeCommandLayoutItem>
            </Items>
        </EditFormLayoutProperties>
        <Columns>
            <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" VisibleIndex="13">
            </dx:GridViewCommandColumn>
            <dx:GridViewDataTextColumn FieldName="ID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="0">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="MineName" LoadReadOnlyValueFromDataModel="True" VisibleIndex="1">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataDateColumn FieldName="StartDate" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2">
                <PropertiesDateEdit DisplayFormatString="dd MMMM yyyy">
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesDateEdit>
            </dx:GridViewDataDateColumn>
            <dx:GridViewDataTextColumn FieldName="Description" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3" Visible="False">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="MineralReserve" LoadReadOnlyValueFromDataModel="True" VisibleIndex="5">
                <PropertiesTextEdit DisplayFormatString="N2">
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
                <CellStyle HorizontalAlign="Right">
                </CellStyle>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="City" LoadReadOnlyValueFromDataModel="True" VisibleIndex="8">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Country" LoadReadOnlyValueFromDataModel="True" VisibleIndex="9">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Location" LoadReadOnlyValueFromDataModel="True" VisibleIndex="10" Visible="False">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Latitude" LoadReadOnlyValueFromDataModel="True" VisibleIndex="11" Visible="False">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Longitude" LoadReadOnlyValueFromDataModel="True" VisibleIndex="12" Visible="False">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataComboBoxColumn FieldName="MineCategory" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" VisibleIndex="4">
                <PropertiesComboBox DataSourceID="CategoryDataSource" TextField="AttrDescription" ValueField="attrId">
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataComboBoxColumn FieldName="MineralType" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" VisibleIndex="6">
                <PropertiesComboBox DataSourceID="TypeDataSource" TextField="AttrDescription" ValueField="attrId">
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataComboBoxColumn FieldName="UOM" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" VisibleIndex="7">
                <PropertiesComboBox DataSourceID="UOMDataSource" TextField="AttrDescription" ValueField="attrId">
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
        </Columns>
        <Styles>
            <EditForm HorizontalAlign="Center">
            </EditForm>
        </Styles>
    </dx:ASPxGridView>
    <asp:ObjectDataSource ID="MinProjectDataSource" runat="server" SelectMethod="GetMineProjects" TypeName="Biashara_Premier.Services.Mine.MiningService" DataObjectTypeName="Biashara_Premier.Services.Mine.MiningService+MineProjectModel" InsertMethod="SaveMineProject" UpdateMethod="SaveMineProject"></asp:ObjectDataSource>
    <asp:ObjectDataSource ID="CategoryDataSource" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.GeneralSettings">
        <SelectParameters>
            <asp:Parameter DefaultValue="126" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="TypeDataSource" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.GeneralSettings">
        <SelectParameters>
            <asp:Parameter DefaultValue="127" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="UOMDataSource" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.GeneralSettings">
        <SelectParameters>
            <asp:Parameter DefaultValue="106" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ScriptPlace" runat="server">
</asp:Content>
