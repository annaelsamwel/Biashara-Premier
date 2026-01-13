<%@ Page Title="Task" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Task.aspx.cs" Inherits="Biashara_Premier.Project.Task" %>

<%@ Register Assembly="Syncfusion.EJ.Web, Version=19.3460.0.43, Culture=neutral, PublicKeyToken=3d67ed1f87d44c89" Namespace="Syncfusion.JavaScript.Web" TagPrefix="ej" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>


<%@ Register assembly="Syncfusion.EJ, Version=19.3460.0.43, Culture=neutral, PublicKeyToken=3d67ed1f87d44c89" namespace="Syncfusion.JavaScript.Models" tagprefix="ej" %>


<asp:Content ID="Content1" ContentPlaceHolderID="Headers" runat="server">
   <style>
       .e-menuitem, .e-tgcontextmenu-mouseover{
            width:150px!important;
            height:40px!important;
          
       }
      
       .e-tgcontextmenu-label{
           width:250px!important;
            padding-bottom:5px!important;
           

       }
      .e-tgcontextmenu-label span{
          font-size:medium!important;
         
          
       }
     
   </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h5>Task</h5>
    <div class="row">
        <div class="col-sm-4">
            <div class="form-group">
                <label>Project</label>
                <dx:ASPxComboBox ID="cmbProject" ClientInstanceName="cmbProject" Theme="MaterialCompact" Width="100%" runat="server" DataSourceID="ProjectDataSource" TextField="ProjectName" ValueField="ID">
                    <ClientSideEvents ValueChanged="function(s, e) {
ReloadData(cmbProject.GetValue())	
}" />
                </dx:ASPxComboBox>
                <asp:ObjectDataSource ID="ProjectDataSource" runat="server" SelectMethod="GetProjects" TypeName="Biashara_Premier.Services.Project.ProjectService"></asp:ObjectDataSource>
            </div>
        </div>
    </div>
    
     <ej:TreeGrid runat="server" RecordDoubleClick="RecordDoubleClicked" ClientIDMode="Static" ContextMenuOpen="Open" ID="TreeGridControlDefault"  ChildMapping="SubTasks" Create="Create"  TreeColumnIndex="1" IsResponsive="true" OnServerPdfExporting="TreeGridControlExporting_ServerPdfExporting" OnServerExcelExporting="TreeGridControlExporting_ServerExcelExporting">
            <Columns>
                <ej:TreeGridColumn HeaderText="Task Id" Field="TaskID" Width="45" Visible="false" />
                <ej:TreeGridColumn HeaderText="Task Name" Field="TaskName" />
                <ej:TreeGridColumn HeaderText="Start Date" Field="StartDate"  />
                <ej:TreeGridColumn HeaderText="End Date" Field="EndDate"  />
                <ej:TreeGridColumn HeaderText="Duration(Days)" Field="Duration" />
                <ej:TreeGridColumn HeaderText="Progress" Field="Progress" />
            </Columns>
         <ContextMenuSettings ShowContextMenu="true"
                ContextMenuItems="add,edit,delete" />
            <SizeSettings Width="100%" Height="450px" />
         <ToolbarSettings ShowToolbar="true" ToolbarItems="pdfExport,excelExport" />
        </ej:TreeGrid>
    <dx:ASPxCallback ID="ASPxCallback1" runat="server" ClientInstanceName="pnlUpdate" OnCallback="ASPxCallback1_Callback" >
        <ClientSideEvents CallbackComplete="function(s, e) {
 var object1 = JSON.parse(e.result)
           CreateNewtreeGrid(object1)

           
             
}" />
    </dx:ASPxCallback>
    

  
    
      
    <dx:ASPxPopupControl ID="ASPxPopupControl2" runat="server" ClientInstanceName="frmSubTasks" MinHeight="200px"  PopupHorizontalAlign="WindowCenter" Modal="True" HeaderText="Sub Tasks"
        PopupVerticalAlign="WindowCenter" Width="750px" Theme="MaterialCompact" BackColor="White" AllowDragging="True" CloseAction="CloseButton" ShowMaximizeButton="True"   >
        <ClientSideEvents CloseUp="function(s, e) {
	
}" />
        <ContentCollection>
           
            <dx:PopupControlContentControl runat="server">

                <dx:ASPxGridView ID="grdSubTask" KeyFieldName="ID" runat="server" ClientInstanceName="grdSubTask" AutoGenerateColumns="False" DataSourceID="TasksDataSource" EnableTheming="True" Theme="MaterialCompact" Width="100%" OnCustomCallback="grdSubTask_CustomCallback" OnRowInserted="grdSubTask_RowInserted" OnRowUpdated="grdSubTask_RowUpdated">
                    <ClientSideEvents EndCallback="function(s, e) {
                        if (s.cpIsRowChanged) {  
                         ReloadData(cmbProject.GetValue()); 
                        delete s.cpIsRowChanged;  
                            }  
	
                        }" />
                    <SettingsEditing Mode="PopupEditForm">
                    </SettingsEditing>
                    <SettingsPopup>
                        <EditForm HorizontalAlign="WindowCenter" Modal="True" VerticalAlign="WindowCenter" Width="600px">
                        </EditForm>
                    </SettingsPopup>
                    <EditFormLayoutProperties>
                        <Items>
                            <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Task Name">
                            </dx:GridViewColumnLayoutItem>
                            <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Start Date">
                            </dx:GridViewColumnLayoutItem>
                            <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="End Date">
                            </dx:GridViewColumnLayoutItem>
                            <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Progress">
                            </dx:GridViewColumnLayoutItem>
                            <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Duration">
                            </dx:GridViewColumnLayoutItem>
                            <dx:EditModeCommandLayoutItem ColSpan="1">
                            </dx:EditModeCommandLayoutItem>
                        </Items>
                    </EditFormLayoutProperties>
                    <Columns>
                        <dx:GridViewCommandColumn ShowEditButton="True" ShowInCustomizationForm="True" ShowNewButtonInHeader="True" VisibleIndex="8">
                        </dx:GridViewCommandColumn>
                        <dx:GridViewDataTextColumn FieldName="ID" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" Visible="False" VisibleIndex="0">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="AttrID" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" Visible="False" VisibleIndex="1">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn Caption="Task Name" FieldName="Subject" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" VisibleIndex="2">
                            <PropertiesTextEdit>
                                <ValidationSettings>
                                    <RequiredField IsRequired="True" />
                                </ValidationSettings>
                            </PropertiesTextEdit>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataDateColumn FieldName="StartDate" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" VisibleIndex="3">
                            <PropertiesDateEdit DisplayFormatString="dd MMMM yyyy" EditFormat="Custom" EditFormatString="dd MMMM yyyy">
                                <ValidationSettings>
                                    <RequiredField IsRequired="True" />
                                </ValidationSettings>
                            </PropertiesDateEdit>
                        </dx:GridViewDataDateColumn>
                        <dx:GridViewDataDateColumn FieldName="EndDate" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" VisibleIndex="4">
                            <PropertiesDateEdit DisplayFormatString="dd MMMM yyyy" EditFormat="Custom" EditFormatString="dd MMMM yyyy">
                                <ValidationSettings>
                                    <RequiredField IsRequired="True" />
                                </ValidationSettings>
                            </PropertiesDateEdit>
                        </dx:GridViewDataDateColumn>
                        <dx:GridViewDataTextColumn FieldName="ProjectID" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" Visible="False" VisibleIndex="6">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Duration" LoadReadOnlyValueFromDataModel="True" ReadOnly="True" ShowInCustomizationForm="True" VisibleIndex="7">
                            <PropertiesTextEdit>
                                <ValidationSettings>
                                    <RequiredField IsRequired="True" />
                                </ValidationSettings>
                            </PropertiesTextEdit>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataComboBoxColumn FieldName="Progress" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" VisibleIndex="5">
                            <PropertiesComboBox DataSourceID="TasksProgressDataSource" TextField="Percentage" ValueField="Percentage">
                                <ValidationSettings>
                                    <RequiredField IsRequired="True" />
                                </ValidationSettings>
                            </PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>
                    </Columns>
                </dx:ASPxGridView>
               
              

                <asp:ObjectDataSource ID="TasksDataSource" runat="server" DataObjectTypeName="Biashara_Premier.Services.Project.ProjectService+TaskModel" InsertMethod="SaveTask" SelectMethod="GetTaskByProject" TypeName="Biashara_Premier.Services.Project.ProjectService" UpdateMethod="SaveTask">
                    <SelectParameters>
                        <asp:SessionParameter DefaultValue="0" Name="ID" SessionField="ProjectID" Type="Int32" />
                        <asp:SessionParameter DefaultValue="0" Name="AttrID" SessionField="AttrID" Type="Int32" />
                    </SelectParameters>
                </asp:ObjectDataSource>
                <asp:ObjectDataSource ID="TasksProgressDataSource" runat="server" SelectMethod="GetTaskProgresses" TypeName="Biashara_Premier.Services.Project.ProjectService"></asp:ObjectDataSource>
               
              

            </dx:PopupControlContentControl>

        </ContentCollection>

    </dx:ASPxPopupControl>
     <dx:ASPxPopupControl ID="ASPxPopupControl1" runat="server" ClientInstanceName="frmResource" MinHeight="200px"  PopupHorizontalAlign="WindowCenter" Modal="True" HeaderText="Resources"
        PopupVerticalAlign="WindowCenter" Width="750px" Theme="MaterialCompact" BackColor="White" AllowDragging="True" CloseAction="CloseButton" ShowMaximizeButton="True"   >
        <ClientSideEvents CloseUp="function(s, e) {
	
}" />
        <ContentCollection>
           
            <dx:PopupControlContentControl runat="server">

         <dx:ASPxPageControl ID="citiesTabPage" Width="100%" runat="server" ActiveTabIndex="0" EnableHierarchyRecreation="True" >
        <TabPages>
            <dx:TabPage Text="Personel">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl1" runat="server">
                        <dx:ASPxGridView ID="ASPxGridView1" ClientInstanceName="grdPersonel" runat="server" AutoGenerateColumns="False" DataSourceID="TaskHumanResouceDataSource" EnableTheming="True" KeyFieldName="ID" OnCustomCallback="ASPxGridView1_CustomCallback" Theme="MaterialCompact" Width="100%">
                            <SettingsEditing Mode="PopupEditForm">
                            </SettingsEditing>
                            <SettingsBehavior ConfirmDelete="True" />
                            <SettingsPopup>
                                <EditForm HorizontalAlign="Center" Modal="True" VerticalAlign="WindowCenter" Width="400px">
                                </EditForm>
                            </SettingsPopup>
                            <EditFormLayoutProperties>
                                <Items>
                                    <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Person">
                                    </dx:GridViewColumnLayoutItem>
                                     <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Title">
                                    </dx:GridViewColumnLayoutItem>
                                    <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Cost Per Day">
                                    </dx:GridViewColumnLayoutItem>
                                    <dx:EditModeCommandLayoutItem ColSpan="1">
                                    </dx:EditModeCommandLayoutItem>
                                </Items>
                            </EditFormLayoutProperties>
                            <Columns>
                                <dx:GridViewCommandColumn ShowDeleteButton="True" ShowEditButton="True" ShowInCustomizationForm="True" ShowNewButtonInHeader="True" VisibleIndex="5">
                                </dx:GridViewCommandColumn>
                                <dx:GridViewDataTextColumn FieldName="ID" ShowInCustomizationForm="True" Visible="False" VisibleIndex="0">
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="TaskID" ShowInCustomizationForm="True" Visible="False" VisibleIndex="1">
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="CostPerDay" ShowInCustomizationForm="True" VisibleIndex="4">
                                    <PropertiesTextEdit DisplayFormatString="N2">
                                        <ValidationSettings>
                                            <RequiredField IsRequired="True" />
                                        </ValidationSettings>
                                        <Style HorizontalAlign="Right">
                                        </Style>
                                    </PropertiesTextEdit>
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataComboBoxColumn Caption="Person" FieldName="PeopleID" ShowInCustomizationForm="True" VisibleIndex="2">
                                    <PropertiesComboBox DataSourceID="PersonDataSource" TextField="FullName" ValueField="PeopleID">
                                        <ValidationSettings>
                                            <RequiredField IsRequired="True" />
                                        </ValidationSettings>
                                    </PropertiesComboBox>
                                </dx:GridViewDataComboBoxColumn>
                                <dx:GridViewDataComboBoxColumn Caption="Title" FieldName="AttrID" ShowInCustomizationForm="True" VisibleIndex="3">
                                    <PropertiesComboBox DataSourceID="TitletaSource" TextField="AttrDescription" ValueField="attrId">
                                    </PropertiesComboBox>
                                </dx:GridViewDataComboBoxColumn>
                            </Columns>
                        </dx:ASPxGridView>
                        <asp:ObjectDataSource ID="TaskHumanResouceDataSource" runat="server" DataObjectTypeName="Biashara_Premier.Services.Project.ProjectService+TaskHumanResourceModel" DeleteMethod="DeleteTaskHumanResource" InsertMethod="SaveTaskHumanResource" SelectMethod="GetTaskHumanResources" TypeName="Biashara_Premier.Services.Project.ProjectService" UpdateMethod="SaveTaskHumanResource"></asp:ObjectDataSource>
                        <asp:ObjectDataSource ID="PersonDataSource" runat="server" SelectMethod="GetPeopleCurrentCompany" TypeName="Biashara_Premier.Services.General.PeopleService"></asp:ObjectDataSource>
                     <asp:ObjectDataSource ID="TitletaSource" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.GeneralSettings">
                        <SelectParameters>
                            <asp:Parameter DefaultValue="134" Name="ID" Type="Int32" />
                        </SelectParameters>
    </asp:ObjectDataSource>
                    
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="Machinery">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl2" runat="server">
                          <dx:ASPxGridView ID="ASPxGridView2" ClientInstanceName="grdMachinery" OnCustomCallback="ASPxGridView1_CustomCallback" runat="server" AutoGenerateColumns="False" DataSourceID="TaskMachieryDataSource" EnableTheming="True" KeyFieldName="ID" Theme="MaterialCompact" Width="100%">
                              <SettingsEditing Mode="PopupEditForm">
                              </SettingsEditing>
                              <SettingsBehavior ConfirmDelete="True" />
                              <SettingsPopup>
                                  <EditForm HorizontalAlign="Center" Modal="True" VerticalAlign="WindowCenter" Width="400px">
                                  </EditForm>
                              </SettingsPopup>
                              <EditFormLayoutProperties>
                                  <Items>
                                      <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Machinery">
                                      </dx:GridViewColumnLayoutItem>
                                      <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Cost Per Day">
                                      </dx:GridViewColumnLayoutItem>
                                      <dx:EditModeCommandLayoutItem ColSpan="1">
                                      </dx:EditModeCommandLayoutItem>
                                  </Items>
                              </EditFormLayoutProperties>
                              <Columns>
                                  <dx:GridViewCommandColumn ShowDeleteButton="True" ShowEditButton="True" ShowInCustomizationForm="True" ShowNewButtonInHeader="True" VisibleIndex="4">
                                  </dx:GridViewCommandColumn>
                                  <dx:GridViewDataTextColumn FieldName="ID" ShowInCustomizationForm="True" Visible="False" VisibleIndex="0">
                                  </dx:GridViewDataTextColumn>
                                  <dx:GridViewDataTextColumn FieldName="TaskID" ShowInCustomizationForm="True" Visible="False" VisibleIndex="1">
                                  </dx:GridViewDataTextColumn>
                                  <dx:GridViewDataTextColumn Caption="Cost Per Day" FieldName="CostPerday" ShowInCustomizationForm="True" VisibleIndex="3">
                                      <PropertiesTextEdit DisplayFormatString="N2">
                                          <ValidationSettings>
                                              <RequiredField IsRequired="True" />
                                          </ValidationSettings>
                                          <Style HorizontalAlign="Right">
                                          </Style>
                                      </PropertiesTextEdit>
                                  </dx:GridViewDataTextColumn>
                                  <dx:GridViewDataComboBoxColumn Caption="Machinery" FieldName="MachineryID" ShowInCustomizationForm="True" VisibleIndex="2">
                                      <PropertiesComboBox DataSourceID="MachineryListDataSource" TextField="Description" ValueField="ID">
                                          <ValidationSettings>
                                              <RequiredField IsRequired="True" />
                                          </ValidationSettings>
                                      </PropertiesComboBox>
                                  </dx:GridViewDataComboBoxColumn>
                              </Columns>
                          </dx:ASPxGridView>
                          <asp:ObjectDataSource ID="TaskMachieryDataSource" runat="server" DataObjectTypeName="Biashara_Premier.Services.Project.ProjectService+TaskMachineryModel" DeleteMethod="DeleteTaskMachinery" InsertMethod="SaveTaskMachinery" SelectMethod="GetTaskMachineries" TypeName="Biashara_Premier.Services.Project.ProjectService" UpdateMethod="SaveTaskMachinery"></asp:ObjectDataSource>
                        <asp:ObjectDataSource ID="MachineryListDataSource" runat="server" SelectMethod="GetMachineries" TypeName="Biashara_Premier.Services.MachineryService"></asp:ObjectDataSource>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            
        </TabPages>
    </dx:ASPxPageControl>       
               
              

                
              

            </dx:PopupControlContentControl>

        </ContentCollection>

    </dx:ASPxPopupControl>
    

   
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ScriptPlace" runat="server">
    <script>
        
       var CurrentTaskMenuData
        function Open(s) {
            //console.dir(s)
            var Level = s.item.level
             CurrentTaskMenuData = s.item;
           
            s.contextMenuItems = [];
            if (Level == 0) {
                var objM = {
                    headerText: "Preview Task",
                    eventHandler: PreviewTask,
                    isDefault: true,
                    disable: false,
                    menuId: "Vwtsk",
                    parentMenuId: null
                }

                var objM2 = {
                    headerText: "Add Sub Task",
                    eventHandler: AddSubTask,
                    isDefault: true,
                    disable: false,
                    menuId: "Vwtsk1",
                    parentMenuId: null
                }
                s.contextMenuItems.push(objM)
                s.contextMenuItems.push(objM2)
            } else {
                var objM = {
                    headerText: "View Sub Task",
                    eventHandler: ViewSubTask,
                    isDefault: true,
                    disable: false,
                    menuId: "Vwtsk",
                    parentMenuId: null
                }

                var objM2 = {
                    headerText: "Add Resources",
                    eventHandler: AddResources,
                    isDefault: true,
                    disable: false,
                    menuId: "Vwtsk1",
                    parentMenuId: null
                }
                s.contextMenuItems.push(objM)
                s.contextMenuItems.push(objM2)
            }
        }
        function test(s) {
           
        }
        function CreateNewtreeGrid(Source) {
            $(function () {
            $("#TreeGridControlDefault").ejTreeGrid({
                dataSource: Source,
               
               
               
            })
        });
        }

        
        function ReloadData(id) {
        
            pnlUpdate.PerformCallback(id);
          
        }
        function RecordDoubleClicked(s) {
            if (s.data.level == 0) {

                grdSubTask.PerformCallback(s.data.TaskID)
                frmSubTasks.SetHeaderText("Sub Task - " + s.data.TaskName)
                frmSubTasks.Show();

            }
            else if (s.data.level == 1) {
               
                 frmResource.SetHeaderText("Resources - " + s.data.TaskName)
                frmResource.Show();
                grdPersonel.PerformCallback(s.data.TaskID)
                grdMachinery.PerformCallback(s.data.TaskID)
            }
        }
     
        function TreeGrid_Load(s) {
            //myTreeData = s;
          
        }
        function Create(s) {
            
          
        }

        ///
        function PreviewTask() {

        }
        function AddSubTask() {
                grdSubTask.PerformCallback(CurrentTaskMenuData.TaskID)
                frmSubTasks.Show();
        }
        function ViewSubTask() {

        }
        function AddResources() {
            frmResource.SetHeaderText("Resources - " + CurrentTaskMenuData.TaskName)
            grdPersonel.PerformCallback(CurrentTaskMenuData.TaskID)
            grdMachinery.PerformCallback(CurrentTaskMenuData.TaskID)
            frmResource.Show();
        }
    </script>

</asp:Content>
