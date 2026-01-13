using Biashara_Premier.Services;
using Biashara_Premier.Services.General;
using DevExpress.Web;
using Microsoft.Reporting.WebForms;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Biashara_Premier.General
{
    public partial class Article : System.Web.UI.Page
    {

       

        private class ArticlePreviewModel
        {
            public int ID { get; set; }
            public string Code { get; set; }
            public string Category { get; set; }
            public string Description { get; set; }
            public float Cost { get; set; }
            public float Price { get; set; }
            public float SalePrice { get; set; }
            public string UOM { get; set; }
            public string BOM { get; set; }
            public string Tax { get; set; }
            public string Group { get; set; }
            public int TaxCategory { get; set; }
            public int ArticleGroup { get; set; }
            public int? CurrencyID { get; set; }
            public string Currency { get; set; }
            public bool Disabled { get; set; }
            public int UOMID { get; set; }
            public int CategoryID { get; set; }
            public int BOMID { get; set; }
            public bool CheckStock { get; set; }
            public int AddigStock { get; set; }
            public int IssueingStock { get; set; }
            public float MinQuantity { get; set; }
            public string SaleAccount { get; set; }
            public string CostAccount { get; set; }
            public string StockAccount { get; set; }
            public string SaleAC { get; set; }
            public string CostAC { get; set; }
            public string StockAC { get; set; }
            public bool HasEmpty { get; set; }
            public int SubCategory { get; set; }
        }


        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void ArticleList_CellEditorInitialize(object sender, DevExpress.Web.ASPxGridViewEditorEventArgs e)
        {
            ASPxGridView grid = sender as ASPxGridView;
            if (e.Column.FieldName == "Account_id")
            {
                e.Editor.ReadOnly = !grid.IsNewRowEditing;
                e.Editor.BackColor = Color.WhiteSmoke;
            }
        }


        private List<ArticlePreviewModel> GetArticleList()
        {
            DataSource s = new DataSource();
            Services.Parameter p = new Services.Parameter();
            p.sp = "uspGetAllArticles";
            var o = s.LoadDataAsync(p);
            List<ArticlePreviewModel> ret = Newtonsoft.Json.JsonConvert.DeserializeObject<List<ArticlePreviewModel>>(o);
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
                ReportViewer1.LocalReport.DataSources.Add(new ReportDataSource("dsReports_Articles", GetArticleList()));



                ReportViewer1.LocalReport.Refresh();
            }
        }

        protected void ReportViewer2_Load(object sender, EventArgs e)
        {
            if (Request["__EVENTARGUMENT"] != "")
            {
                int i = 0;
                if (int.TryParse(Request["__EVENTARGUMENT"], out i) == false) return;
                int ID = Convert.ToInt32(Request["__EVENTARGUMENT"]);
                CompanyService cs = new CompanyService();
                CustomerSuplierService customerSuplier = new CustomerSuplierService();



                ReportViewer2.LocalReport.DataSources.Add(new ReportDataSource("CompanyInfo", cs.GetCompanyInfo()));
                ReportViewer2.LocalReport.DataSources.Add(new ReportDataSource("dsReports_PriceList", GetArticleList()));



                ReportViewer2.LocalReport.Refresh();
            }
        }

        protected void ReportViewer1_ReportError(object sender, Microsoft.Reporting.WebForms.ReportErrorEventArgs e)
        {
            e.Handled = true;
        }
    }
}