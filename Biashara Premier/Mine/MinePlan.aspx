<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MinePlan.aspx.cs" Inherits="Biashara_Premier.Mine.MinePlan" %>

<%@ Register Assembly="Syncfusion.EJ.Web, Version=19.3460.0.43, Culture=neutral, PublicKeyToken=3d67ed1f87d44c89" Namespace="Syncfusion.JavaScript.Web" TagPrefix="ej" %>

<%@ Register Assembly="DevExpress.Web.ASPxTreeList.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.ASPxGantt" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="Syncfusion.EJ, Version=19.3460.0.43, Culture=neutral, PublicKeyToken=3d67ed1f87d44c89" namespace="Syncfusion.JavaScript.Models" tagprefix="ej" %>
<asp:Content ID="Content1" ContentPlaceHolderID="Headers" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h5>Mine Plan</h5>
    <ej:gantt runat="server" ID="ctl00" 
        
      TaskIdMapping="ID"   
    TaskNameMapping="Subject" 
    StartDateMapping="StartDate" 
    EndDateMapping="EndDate"             
    ProgressMapping="PercentComplete"
    ParentTaskIdMapping="ParentID"
    DurationMapping="Duration" 
        DataSourceID="TastkDataSource" Width="100%" WorkWeek="Monday,Tuesday,Wednesday,Thursday,Friday,Saturday,Sunday" DurationUnit="Hour">
       <EditSettings AllowEditing="true" AllowAdding="true" AllowDeleting="true" ShowDeleteConfirmDialog="true"  AllowIndent="true" EditMode="cellEditing" />
            <ToolbarSettings ShowToolbar="true" ToolbarItems="add,edit,delete,update,cancel,indent,outdent,expandAll,collapseAll,prevTimeSpan,nextTimeSpan,excelExport,pdfExport,search"  />
            <SizeSettings Width="100%" Height="450px" />
    </ej:gantt>
    <asp:ObjectDataSource ID="TastkDataSource" runat="server" SelectMethod="GetTask" TypeName="Biashara_Premier.Services.Mine.MiningService">
        <SelectParameters>
            <asp:Parameter DefaultValue="1" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
    
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ScriptPlace" runat="server">
</asp:Content>
