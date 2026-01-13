
using Biashara_Premier.Services.Project;

using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Syncfusion.XlsIO;
using Syncfusion.EJ.Export;
using System.Collections;

namespace Biashara_Premier.Project
{
    public partial class Task : System.Web.UI.Page
    {

      
        
       
        protected void Page_Load(object sender, EventArgs e)
        {


            ProjectService s = new ProjectService();
            s.GetProjectTaskAnalysis(1);
            if (!IsCallback)
            {
                

            }
        }

        protected void grdSubTask_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            HttpContext.Current.Session["AttrID"] = e.Parameters;
            grdSubTask.DataBind();
        }

      

        protected void Panel1_Load(object sender, EventArgs e)
        {
            //this.Panel1.Controls.Clear();
            //TreeGrid tr = new TreeGrid();
            //tr.ChildMapping = "SubTasks";
            //tr.TreeColumnIndex = 1;
            //tr.Load = "TreeGrid_Load";
            //tr.IsResponsive = true;
            //ProjectService s = new ProjectService();
            //tr.Columns.Add(new Syncfusion.JavaScript.Models.TreeGridColumn { HeaderText = "Task Id", Field = "TaskID", Width = 45 });
            //tr.Columns.Add(new Syncfusion.JavaScript.Models.TreeGridColumn { HeaderText = "Task Name", Field = "TaskName" });
            //tr.Columns.Add(new Syncfusion.JavaScript.Models.TreeGridColumn { HeaderText = "Start Date", Field = "StartDate" });
            //tr.Columns.Add(new Syncfusion.JavaScript.Models.TreeGridColumn { HeaderText = "End Date", Field = "EndDate" });
            //tr.Columns.Add(new Syncfusion.JavaScript.Models.TreeGridColumn { HeaderText = "Duration", Field = "Duration" });
            //tr.Columns.Add(new Syncfusion.JavaScript.Models.TreeGridColumn { HeaderText = "Progress", Field = "Progress" });

            //this.Panel1.Controls.Add(tr);
            //tr.DataSource = s.GetTasks(1);
            //tr.DataBind();
        }
        protected void TreeGridControlExporting_ServerPdfExporting(object sender, Syncfusion.JavaScript.Web.TreeGridEventArgs e)
        {
            ProjectService s = new ProjectService();
            var d = s.GetTasks();
            PdfExport exp = new PdfExport();
            
            TreeGridExportSettings settings = new TreeGridExportSettings();
            settings.Theme = ExportTheme.FlatLime;
            settings.PageOrientation = Syncfusion.Pdf.PdfPageOrientation.Landscape;
           
            exp.Export(this.TreeGridControlDefault.Model, d, settings, "ProjectTask");
        }

        protected void TreeGridControlExporting_ServerExcelExporting(object sender, Syncfusion.JavaScript.Web.TreeGridEventArgs e)
        {
            ProjectService s = new ProjectService();
            var d = s.GetTasks();
            ExcelExport exp = new ExcelExport();
            TreeGridExportSettings settings = new TreeGridExportSettings();
            settings.Theme = ExportTheme.FlatLime;
            exp.Export(this.TreeGridControlDefault.Model, d, "ProjectTask.xlsx", ExcelVersion.Excel2010, new TreeGridExportSettings() { Theme = ExportTheme.BootstrapTheme });
        }
        protected void ASPxCallback1_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            Session["ProjectID"] = e.Parameter;
            ProjectService s = new ProjectService();
            var d=  s.GetTasks();
            e.Result = Newtonsoft.Json.JsonConvert.SerializeObject(d);
        }

        protected void grdSubTask_RowInserted(object sender, DevExpress.Web.Data.ASPxDataInsertedEventArgs e)
        {
            grdSubTask.JSProperties["cpIsRowChanged"] = true;
        }

        protected void grdSubTask_RowUpdated(object sender, DevExpress.Web.Data.ASPxDataUpdatedEventArgs e)
        {
            grdSubTask.JSProperties["cpIsRowChanged"] = true;
        }

        protected void ASPxGridView1_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            Session["CurrentTaskID"] = e.Parameters;
            this.ASPxGridView1.DataBind();
            this.ASPxGridView2.DataBind();

        }
    }
}