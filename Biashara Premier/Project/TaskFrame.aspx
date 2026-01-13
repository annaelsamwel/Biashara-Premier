<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TaskFrame.aspx.cs" Inherits="Biashara_Premier.Project.TaskFrame" %>

<%@ Register Assembly="DevExpress.Web.ASPxTreeList.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.ASPxGantt" TagPrefix="dx" %>
<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="~/lib/bootstrap/dist/css/bootstrap.min.css" rel="stylesheet" />
      <link href="~/Content/adminlte.min.css" rel="stylesheet" />
  
</head>
<body>
    <form id="form1" runat="server">
        <div>
             <dx:ASPxGantt ID="ASPxGantt1" ClientInstanceName="clientGantt" runat="server" EnableViewState="False" Height="700px"  Width="100%" TasksDataSourceID="GanttDataSource" AutoGenerateColumns="False" Theme="Metropolis">
      
        <Columns>
          
            <dx:GanttColumn FieldName="TaskName" Caption="Title" Width="360" />
            <dx:GanttColumn FieldName="StartDate" Caption="Start Date" Width="100" DisplayFormat="dd MMM yyyy" />
            <dx:GanttColumn FieldName="EndDate" Caption="End Date" Width="100" DisplayFormat="dd MMM yyyy" />
          
        </Columns>
        <Mappings>
              <Task ID="TaskID" ParentID="ParentID" Title="TaskName" Start="StartDate" End="EndDate" Progress="Progress" />
        </Mappings>
        <SettingsGanttView ShowResources="False" />
    </dx:ASPxGantt>

    <asp:ObjectDataSource ID="GanttDataSource" runat="server" SelectMethod="GetTasks" TypeName="Biashara_Premier.Services.Project.ProjectService">
        <SelectParameters>
            <asp:SessionParameter DefaultValue="0" Name="ProjectID" SessionField="ProjectID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource> 
        </div>

        <asp:ScriptManager runat="server">
                <Scripts>
                   
                   
                    <asp:ScriptReference Path="~/lib/jquery/dist/jquery.min.js" />
                    <asp:ScriptReference Path="~/lib/bootstrap/dist/js/bootstrap.bundle.min.js" />
                   
                </Scripts>
            </asp:ScriptManager>

        <script>
        function Open(s) {
            console.dir(s.item)
            s.contextMenuItems = [];
            var objM = {
            headerText: "View Task",
        eventHandler: test,
        isDefault: true,
        disable: false,
        menuId: "Vwtsk",
        parentMenuId: null
            }

            var objM2 = {
            headerText: "Add Sub Task",
        eventHandler: test,
        isDefault: true,
        disable: false,
        menuId: "Vwtsk1",
        parentMenuId: null
            }
            s.contextMenuItems.push(objM)
             s.contextMenuItems.push(objM2)
          
        }
        function test(s) {
            alert("hi")
        }
        function ReloadData(id) {
            pnlUpdate.PerformCallback(id);
            <%-- var s = "<%: TreeGrid.ClientID%>"

            __doPostBack(s, id.toString());--%>
        }
        function RecordDoubleClicked(s) {
            if (s.data.level == 0) {
                console.dir(s.data.TaskID)
                grdSubTask.PerformCallback(s.data.TaskID)
                frmSubTasks.Show();
            }
        }
        function TreeGrid_Load(s) {
            console.dir(s);
        }
    </script>
    </form>
</body>
</html>
