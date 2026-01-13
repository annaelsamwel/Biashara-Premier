<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="ucUserManagement.ascx.cs" Inherits="Biashara_Premier.UserControls.General.Tools.ucUserManagement" %>
<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>




<div class="row">
    <div class="col-sm-6">
      <div class="card">
          <div class="card-header text-center ">
              USERS
          </div>
          <div class="card-body" style="z-index:20">
                <dx:ASPxGridView ID="ASPxGridView1" KeyFieldName="usrPid" runat="server" AutoGenerateColumns="False" DataSourceID="ObjectDataSource1" EnableTheming="True" Theme="MaterialCompact" Width="100%">
                    <ClientSideEvents RowClick="function(s, e) {
	
                        
        var key = s.GetRowKey(e.visibleIndex);
                        CurrentUserID=key;
                      ChangeCheckBoxU.PerformCallback('L|' + key.toString());
        
    
}" />
                    <SettingsEditing Mode="PopupEditForm">
                    </SettingsEditing>
                    <SettingsBehavior AllowSelectByRowClick="True" />
                    <SettingsPopup>
                        <EditForm HorizontalAlign="Center" Modal="True" VerticalAlign="WindowCenter" Width="700px">
                        </EditForm>
                    </SettingsPopup>
                    <SettingsSearchPanel Visible="True" />
                    <EditFormLayoutProperties ColCount="2" ColumnCount="2">
                        <Items>
                            <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="User Name">
                            </dx:GridViewColumnLayoutItem>
                            <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Contact">
                            </dx:GridViewColumnLayoutItem>
                            <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Center">
                            </dx:GridViewColumnLayoutItem>
                            <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Blocked">
                            </dx:GridViewColumnLayoutItem>
                            <dx:EditModeCommandLayoutItem ColSpan="2" ColumnSpan="2">
                            </dx:EditModeCommandLayoutItem>
                        </Items>
                    </EditFormLayoutProperties>
                    <Columns>
                        <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" VisibleIndex="6">
                            <CustomButtons>
                                <dx:GridViewCommandColumnCustomButton Text="Reset Password">
                                </dx:GridViewCommandColumnCustomButton>
                            </CustomButtons>
                        </dx:GridViewCommandColumn>
                        <dx:GridViewDataTextColumn FieldName="usrPid" LoadReadOnlyValueFromDataModel="True" VisibleIndex="0" Visible="False">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="usrName" LoadReadOnlyValueFromDataModel="True" VisibleIndex="1" Caption="User Name">
                            <PropertiesTextEdit>
                                <ValidationSettings>
                                    <RequiredField IsRequired="True" />
                                </ValidationSettings>
                            </PropertiesTextEdit>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataCheckColumn FieldName="usrIsGroup" LoadReadOnlyValueFromDataModel="True" VisibleIndex="4" Visible="False">
                        </dx:GridViewDataCheckColumn>
                        <dx:GridViewDataCheckColumn FieldName="usrIsBlocked" LoadReadOnlyValueFromDataModel="True" VisibleIndex="5" Caption="Blocked">
                        </dx:GridViewDataCheckColumn>
                        <dx:GridViewDataComboBoxColumn Caption="Contact" FieldName="PepId" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2">
                            <PropertiesComboBox DataSourceID="ObjectDataSource2" TextField="Surname" ValueField="PeopleID">
                            </PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>
                          
                        <dx:GridViewDataComboBoxColumn FieldName="Center" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3">
                            <PropertiesComboBox DataSourceID="CenterDatasource" TextField="Description" ValueField="CenterID">
                                <ValidationSettings>
                                    <RequiredField IsRequired="True" />
                                </ValidationSettings>
                            </PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>
                          
                    </Columns>
                </dx:ASPxGridView>
                <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" DataObjectTypeName="Biashara_Premier.Models.General.User" SelectMethod="GetUsers" TypeName="Biashara_Premier.Models.General.Login" UpdateMethod="SaveUser" InsertMethod="SaveUser">
                    <SelectParameters>
                        <asp:Parameter DefaultValue="0" Name="usrIsGroup" Type="Int32" />
                    </SelectParameters>
                </asp:ObjectDataSource>
                <asp:ObjectDataSource ID="ObjectDataSource2" runat="server" SelectMethod="GetPeople" TypeName="Biashara_Premier.Services.General.PeopleService"></asp:ObjectDataSource>
                <asp:ObjectDataSource ID="CenterDatasource" runat="server" SelectMethod="GetCenters" TypeName="Biashara_Premier.Services.General.CenterService">
                    <SelectParameters>
                        <asp:Parameter DefaultValue="0" Name="isProject" Type="Int32" />
                    </SelectParameters>
                </asp:ObjectDataSource>
          </div>
      </div>
    </div>

<dx:ASPxCallbackPanel ID="ASPxCallbackPanel1" runat="server" ClientInstanceName="ChangeCheckBoxU"  CssClass="col-sm-6" OnCallback="ASPxCallbackPanel1_Callback">
    <PanelCollection>
        <dx:PanelContent>
            <div class="row">
<div class="col-sm-6">
        <div class="card">
            <div class="card-header">
                USER GROUPS
            </div>
            <div class="card-body">
                <dx:ASPxTreeView ID="ASPxTreeView1" runat="server" AllowCheckNodes="True"  Theme="MaterialCompact" Width="100%">
                    <ClientSideEvents CheckedChanged="function(s, e) {
	ChangeCheckBoxU.PerformCallback('G|' + e.node.name + '|' + CurrentUserID.toString())
}" />
                </dx:ASPxTreeView>
            </div>
        </div>
    </div>
    <div class="col-sm-6">
        <div class="card">
            <div class="card-header">
                BUSINESS CENTERS
            </div>
            <div class="card-body">
                                <dx:ASPxTreeView ID="ASPxTreeView2" runat="server" AllowCheckNodes="True" Theme="MaterialCompact" Width="100%">
                                    <ClientSideEvents CheckedChanged="function(s, e) {
	ChangeCheckBoxU.PerformCallback('C|' + e.node.name + '|' + CurrentUserID.toString())
}" />
                                </dx:ASPxTreeView>

            </div>
        </div>
    </div>
            </div>
    

             </dx:PanelContent>
    </PanelCollection>
</dx:ASPxCallbackPanel>
</div>
       
