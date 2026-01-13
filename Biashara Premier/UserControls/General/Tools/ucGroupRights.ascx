<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="ucGroupRights.ascx.cs" Inherits="Biashara_Premier.UserControls.General.Tools.ucGroupRights" %>
<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<div class="row">
    <div class="col-sm-5">
      <div class="card">
          <div class="card-header text-center ">
              USER GROUPS
          </div>
          <div class="card-body" style="z-index:20">
                <dx:ASPxGridView ID="ASPxGridView1" KeyFieldName="usrPid" runat="server" AutoGenerateColumns="False" DataSourceID="ObjectDataSource1" EnableTheming="True" Theme="MaterialCompact" Width="100%" OnCellEditorInitialize="ASPxGridView1_CellEditorInitialize" OnInitNewRow="ASPxGridView1_InitNewRow" OnRowInserting="ASPxGridView1_RowInserting">
                    <ClientSideEvents RowClick="function(s, e) {
	
                        
        var key = s.GetRowKey(e.visibleIndex);
                        CurrentRightGroup=key;
                      ChangeCheckBox.PerformCallback('L|' + key.toString());
        
    
}" />
                    <SettingsEditing Mode="PopupEditForm">
                    </SettingsEditing>
                    <SettingsBehavior AllowSelectByRowClick="True" />
                    <SettingsPopup>
                        <EditForm HorizontalAlign="Center" Modal="True" VerticalAlign="WindowCenter" Width="300px">
                        </EditForm>
                    </SettingsPopup>
                    <EditFormLayoutProperties>
                        <Items>
                            <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Group Name">
                            </dx:GridViewColumnLayoutItem>
                            <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Blocked">
                            </dx:GridViewColumnLayoutItem>
                            <dx:EditModeCommandLayoutItem ColSpan="1">
                            </dx:EditModeCommandLayoutItem>
                        </Items>
                    </EditFormLayoutProperties>
                    <Columns>
                        <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" VisibleIndex="5">
                        </dx:GridViewCommandColumn>
                        <dx:GridViewDataTextColumn FieldName="usrPid" LoadReadOnlyValueFromDataModel="True" VisibleIndex="0" Visible="False">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="usrName" LoadReadOnlyValueFromDataModel="True" VisibleIndex="1" Caption="Group Name">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="PepId" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2" Visible="False">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataCheckColumn FieldName="usrIsGroup" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3" Visible="False">
                        </dx:GridViewDataCheckColumn>
                        <dx:GridViewDataCheckColumn FieldName="usrIsBlocked" LoadReadOnlyValueFromDataModel="True" VisibleIndex="4" Caption="Blocked">
                        </dx:GridViewDataCheckColumn>
                    </Columns>
                </dx:ASPxGridView>
                <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" DataObjectTypeName="Biashara_Premier.Models.General.User" SelectMethod="GetUsers" TypeName="Biashara_Premier.Models.General.Login" UpdateMethod="SaveUser" InsertMethod="SaveUser">
                    <SelectParameters>
                        <asp:Parameter DefaultValue="1" Name="usrIsGroup" Type="Int32" />
                    </SelectParameters>
                </asp:ObjectDataSource>
          </div>
      </div>
    </div>
     <div class="col-sm-7" style="overflow:auto; max-height:500px; border:1px #eeee solid">
         <dx:ASPxCallbackPanel ID="ASPxCallbackPanel1" runat="server" Width="100%" ClientInstanceName="ChangeCheckBox" OnCallback="ASPxCallbackPanel1_Callback">
             <PanelCollection>
                 <dx:PanelContent>
            <dx:ASPxTreeView ID="ASPxTreeView1" runat="server" AllowCheckNodes="True" Theme="MaterialCompact" Width="100%">
                <ClientSideEvents CheckedChanged="function(s, e) {

	ChangeCheckBox.PerformCallback('C|' + e.node.name + '|' + CurrentRightGroup.toString())
}" />
             <Styles>
                 <Node ForeColor="#0066FF">
                 </Node>
             </Styles>
             
         </dx:ASPxTreeView>
                 </dx:PanelContent>
             </PanelCollection>
         </dx:ASPxCallbackPanel>
         
     </div>
</div>

