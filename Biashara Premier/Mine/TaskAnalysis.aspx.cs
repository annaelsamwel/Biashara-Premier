using Biashara_Premier.Services.General;
using Biashara_Premier.Services.Project;
using Microsoft.Reporting.WebForms;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Biashara_Premier.Mine
{
    public partial class TaskAnalysis : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void ReportViewer1_Load(object sender, EventArgs e)
        {
            if (Request["__EVENTARGUMENT"] != "")
            {
             
                CompanyService cs = new CompanyService();
                ProjectService s = new ProjectService();

                //TaskAnalyisis

                //ReportViewer1.LocalReport.SetParameters(new Microsoft.Reporting.WebForms.ReportParameter("Comment", manager.GetDefault(6026).DefNvarchar));
                ReportViewer1.LocalReport.DataSources.Add(new ReportDataSource("CompanyInfo", cs.GetCompanyInfo()));
                ReportViewer1.LocalReport.DataSources.Add(new ReportDataSource("TaskAnalyisis", s.GetProjectTaskAnalysis(1)));


                ReportViewer1.LocalReport.Refresh();
            }
        }
    }
}