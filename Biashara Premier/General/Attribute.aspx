<%@ Page Title="Attribute" Language="C#" MasterPageFile="~/General/GeneralSettings.master" AutoEventWireup="true" CodeBehind="Attribute.aspx.cs" Inherits="Biashara_Premier.General.Attribute" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="GeneralTitle" runat="server">
    /Attribute
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="GeneralContent" runat="server">
    <div class="row">
        <div class="col-sm-4">
            <div class="form-group">
                <label>Attribute Type</label>
                <dx:ASPxComboBox ID="cmbType" runat="server" DataSourceID="ObjectDataSource2" EnableTheming="True" TextField="AttrTypeDescription" Theme="MaterialCompact" ValueField="AttrTypeId" Width="100%">
                    <ClientSideEvents ValueChanged="function(s, e) {
	cmbOnchange(s, e)
}" />
                </dx:ASPxComboBox>
            </div>
        </div>
    </div>

    <dx:ASPxGridView ID="ASPxGridView1" runat="server" KeyFieldName="attrId" ClientInstanceName="GridMain" AutoGenerateColumns="False" DataSourceID="ObjectDataSource1" EnableTheming="True" Theme="MaterialCompact" Width="100%" OnCustomCallback="ASPxGridView1_CustomCallback">
        <SettingsEditing Mode="PopupEditForm">
        </SettingsEditing>
        <SettingsPopup>
            <EditForm HorizontalAlign="Center" Modal="True" VerticalAlign="Middle">
            </EditForm>
        </SettingsPopup>
        <SettingsSearchPanel Visible="True" />
        <EditFormLayoutProperties>
            <Items>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Description">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Code">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Blocked">
                </dx:GridViewColumnLayoutItem>
                <dx:EditModeCommandLayoutItem ColSpan="1">
                </dx:EditModeCommandLayoutItem>
            </Items>
        </EditFormLayoutProperties>
        <Columns>
            <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" VisibleIndex="6">
            </dx:GridViewCommandColumn>
            <dx:GridViewDataTextColumn FieldName="attrId" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="0">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn Caption="Description" FieldName="AttrDescription" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataCheckColumn Caption="Blocked" FieldName="AttrIsBlocked" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3">
            </dx:GridViewDataCheckColumn>
            <dx:GridViewDataCheckColumn FieldName="AttrIsSystem" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="4">
            </dx:GridViewDataCheckColumn>
            <dx:GridViewDataTextColumn Caption="Code" FieldName="AttrCode" LoadReadOnlyValueFromDataModel="True" VisibleIndex="5">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn Caption="Type" FieldName="AttrTypeId" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="1">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
        </Columns>
    </dx:ASPxGridView>
    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" InsertMethod="SaveAttribute" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.General.AttributeService" UpdateMethod="SaveAttribute">
        <InsertParameters>
            <asp:Parameter Name="AttrTypeId" Type="Int32" />
            <asp:Parameter Name="AttrDescription" Type="String" />
            <asp:Parameter Name="AttrIsBlocked" Type="Boolean" />
            <asp:Parameter Name="AttrIsSystem" Type="Boolean" />
            <asp:Parameter Name="AttrCode" Type="String" />
            <asp:Parameter Name="attrId" Type="Int32" />
        </InsertParameters>
        <SelectParameters>
            <asp:SessionParameter DefaultValue="0" Name="AttrTypeId" SessionField="AttributeType" Type="Int32" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="AttrTypeId" Type="Int32" />
            <asp:Parameter Name="AttrDescription" Type="String" />
            <asp:Parameter Name="AttrIsBlocked" Type="Boolean" />
            <asp:Parameter Name="AttrIsSystem" Type="Boolean" />
            <asp:Parameter Name="AttrCode" Type="String" />
            <asp:Parameter Name="attrId" Type="Int32" />
        </UpdateParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="ObjectDataSource2" runat="server" SelectMethod="GetAttrTypes" TypeName="Biashara_Premier.Services.General.AttributeService"></asp:ObjectDataSource>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ScriptPlace" runat="server">
    <script>
        function cmbOnchange(s, e) {

            GridMain.PerformCallback(s.GetValue());
            
        }
    </script>
</asp:Content>

