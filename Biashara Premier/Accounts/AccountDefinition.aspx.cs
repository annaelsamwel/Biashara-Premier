using Biashara_Premier.Services;
using Biashara_Premier.Services.General;
using Microsoft.Reporting.WebForms;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Biashara_Premier.Accounts
{
    public partial class AccountDefinition : System.Web.UI.Page
    {


   

        public class AccountChart
        {
            public string AccountType { get; set; }
            public string AccountGroup { get; set; }
            public string HeaderName { get; set; }
            public int AssetID { get; set; }
            public string AccountNo { get; set; }
            public string AccountName { get; set; }
            public int HeaderID { get; set; }
            public int HeaderLevel { get; set; }
            public string HeaderAccount { get; set; }
            public string HeaderAccountNO { get; set; }
            public int HeaderLevel1 { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            //Services.Accounts.AccountDefinitionService s = new Services.Accounts.AccountDefinitionService();
            //s.GetAnAccountHeader(0);
            Session["IncomeStatement"] = 0;
            if (!IsCallback)
            {
                Session["header"] = 0;
            }
           
        }
        private List<AccountChart> GetAccountCharts()
        {
            DataSource s = new DataSource();
            Services.Parameter p = new Services.Parameter();
            p.sp = "uspGetCharOfAccount";
            var o = s.LoadDataAsync(p);
            List<AccountChart> ret = Newtonsoft.Json.JsonConvert.DeserializeObject<List<AccountChart>>(o);
            return ret;
        }

        protected void ReportViewer1_Load(object sender, EventArgs e)
        {
            if (Request["__EVENTARGUMENT"] != "")
            {
                int i = 0;
                if (int.TryParse(Request["__EVENTARGUMENT"], out i) == false) return;
                int ID = Convert.ToInt32(Request["__EVENTARGUMENT"]);
                CompanyService cs = new CompanyService();
                CustomerSuplierService customerSuplier = new CustomerSuplierService();



                ReportViewer1.LocalReport.DataSources.Add(new ReportDataSource("CompanyInfo", cs.GetCompanyInfo()));
                  ReportViewer1.LocalReport.DataSources.Add(new ReportDataSource("dsReports_", GetAccountCharts()));



                ReportViewer1.LocalReport.Refresh();
            }
        }
        protected void ASPxCallbackPanel1_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (e.Parameter == "1")
            {
                Session["IncomeStatement"] = 0;
                rdoFinancialPosition.Visible = true;
                rdoFinancialPosition.Items[0].Selected = true;
            }
            else
            {
                rdoFinancialPosition.Visible = false;
                Session["IncomeStatement"] = 1;
            }
        }

        protected void cmbAccountGroup_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            Session["mode"] = e.Parameter;
            cmbAccountGroup.DataBind();
        }

        protected void ASPxGridView1_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            Session["header"] = e.Parameters;
            AccountTable.DataBind();
        }

        protected void ReportViewer1_ReportError(object sender, ReportErrorEventArgs e)
        {
            e.Handled = true;
        }
    }
}