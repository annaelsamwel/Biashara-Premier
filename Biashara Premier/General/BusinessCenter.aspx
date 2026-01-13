<%@ Page Title="Business Center" Language="C#" MasterPageFile="~/General/GeneralSettings.master" AutoEventWireup="true" CodeBehind="BusinessCenter.aspx.cs" Inherits="Biashara_Premier.General.BusinessCenter" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="GeneralTitle" runat="server">
    /Business Center
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="GeneralContent" runat="server">
    <div class="row">
        <div class="col-sm-9">
            <div class="card">
                <div class="card-header text-center">
                    <h6>Business Center</h6>
                </div>
                <div class="card-body">
<dx:ASPxGridView ID="ASPxGridView1" runat="server" AutoGenerateColumns="False" KeyFieldName="CenterID" DataSourceID="ObjectDataSource1" EnableTheming="True" Theme="MaterialCompact" Width="100%">
          <ClientSideEvents RowClick="function(s, e) {
	
                        
        var key = s.GetRowKey(e.visibleIndex);
                        BusinessID=key;
                      CallBackLocation.PerformCallback('L|' + key.toString());
        
    
}" />
    
    <SettingsEditing Mode="PopupEditForm">
        </SettingsEditing>
        <SettingsBehavior AllowSelectByRowClick="True" />
        <SettingsPopup>
            <EditForm HorizontalAlign="Center" Modal="True" VerticalAlign="WindowCenter">
            </EditForm>
        </SettingsPopup>
        <SettingsSearchPanel Visible="True" />
        <EditFormLayoutProperties>
            <Items>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Description">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Issuing Stock">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Adding Stock">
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
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataCheckColumn FieldName="isProject" LoadReadOnlyValueFromDataModel="True" VisibleIndex="4" Visible="False">
            </dx:GridViewDataCheckColumn>
            <dx:GridViewDataCheckColumn FieldName="Blocked" LoadReadOnlyValueFromDataModel="True" VisibleIndex="5">
            </dx:GridViewDataCheckColumn>
            <dx:GridViewDataTextColumn FieldName="CreatedBy" LoadReadOnlyValueFromDataModel="True" VisibleIndex="6" Visible="False">
            </dx:GridViewDataTextColumn>
            <dx:GridViewCommandColumn ShowEditButton="True" VisibleIndex="7" ShowNewButtonInHeader="True">
            </dx:GridViewCommandColumn>
            <dx:GridViewDataComboBoxColumn FieldName="IssuingStock" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2">
                <PropertiesComboBox DataSourceID="IssuingDataSouce" TextField="AttrDescription" ValueField="attrId">
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataComboBoxColumn FieldName="AddingStock" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3">
                <PropertiesComboBox DataSourceID="AddingDataSouce" TextField="AttrDescription" ValueField="attrId">
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
        </Columns>
    </dx:ASPxGridView>
    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" InsertMethod="SaveCenter" SelectMethod="GetCenters" TypeName="Biashara_Premier.Services.General.CenterService" UpdateMethod="SaveCenter">
        <InsertParameters>
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="isProject" Type="Int32" DefaultValue="0" />
            <asp:Parameter Name="Blocked" Type="Boolean" />
            <asp:Parameter Name="CenterID" Type="Int32" />
            <asp:Parameter Name="IssuingStock" Type="Int32" />
            <asp:Parameter Name="AddingStock" Type="Int32" />
        </InsertParameters>
        <SelectParameters>
            <asp:Parameter DefaultValue="0" Name="isProject" Type="Int32" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="isProject" Type="Int32" DefaultValue="0" />
            <asp:Parameter Name="Blocked" Type="Boolean" />
            <asp:Parameter Name="CenterID" Type="Int32" />
            <asp:Parameter Name="IssuingStock" Type="Int32" />
            <asp:Parameter Name="AddingStock" Type="Int32" />
        </UpdateParameters>
    </asp:ObjectDataSource>
                    <asp:ObjectDataSource ID="IssuingDataSouce" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.General.AttributeService">
                        <SelectParameters>
                            <asp:Parameter DefaultValue="105" Name="AttrTypeId" Type="Int32" />
                        </SelectParameters>
                    </asp:ObjectDataSource>
                    <asp:ObjectDataSource ID="AddingDataSouce" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.General.AttributeService">
                        <SelectParameters>
                            <asp:Parameter DefaultValue="105" Name="AttrTypeId" Type="Int32" />
                        </SelectParameters>
                    </asp:ObjectDataSource>
                </div>
            </div>


        </div>
          <div class="col-sm-3">
              <div class="card">
                <div class="card-header text-center">
                    <h6>Stock Location</h6>
                </div>
                <div class="card-body">
                    <dx:ASPxCallbackPanel ID="ASPxCallbackPanel1" ClientInstanceName="CallBackLocation" runat="server" Width="100%" OnCallback="ASPxCallbackPanel1_Callback">
                        <PanelCollection>
                            <dx:PanelContent>
                    <dx:ASPxTreeView ID="ASPxTreeView1" runat="server" AllowCheckNodes="True" Theme="MaterialCompact" Width="100%">
                        <ClientSideEvents CheckedChanged="function(s, e) {
	CallBackLocation.PerformCallback('G|' + e.node.name + '|' + BusinessID.toString())
}" />
                    </dx:ASPxTreeView>

                            </dx:PanelContent>
                        </PanelCollection>
                    </dx:ASPxCallbackPanel>
                </div></div>
          </div>
          
    </div>

    
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ScriptPlace" runat="server">
    <script>
       
         var BusinessID = 0;
    </script>
</asp:Content>