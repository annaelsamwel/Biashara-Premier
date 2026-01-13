
using Biashara_Premier.Models.General;
using Biashara_Premier.Models.Sales;
using Biashara_Premier.Services;
using Biashara_Premier.Services.General;
using Biashara_Premier.Services.Sales;
using Microsoft.Reporting.WebForms;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Biashara_Premier.Sales
{
    public partial class Quotation : System.Web.UI.Page
    {

        protected override void OnInit(EventArgs e)
        {
            if (!IsCallback)
            {
                HttpContext.Current.Session["POSArticles"] = null;

            }
            base.OnInit(e);
        }
        protected void Page_Load(object sender, EventArgs e)
        {



            if (Request.Params["q"] == "1")
            {
                this.Label1.Text = "Customer Quotation";
                this.Title = "Customer Quotation";
                lblType.Text = "Customer";
            }
            
            else
            {
                Response.Redirect("~/");
            }
        }

        protected void ASPxGridView2_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            string Command = e.Parameters.Split("|".ToCharArray()[0])[0];
            if (Command == "Add")
            {
                string i = e.Parameters.Split("|".ToCharArray()[0])[1];
                string q = e.Parameters.Split("|".ToCharArray()[0])[2];
                int qty = Convert.ToInt32(q);
                int itm = Convert.ToInt32(i);
                if (Session["ArticleToSale"] == null)
                {
                    ArticleService article = new ArticleService();
                    Session["ArticleToSale"] = article.GetArticles();
                }
                if (Session["POSArticles"] == null)
                {
                    POSService p = new POSService();
                    p.GetPOSArticle();
                }

                List<Article> a = (List<Article>)Session["ArticleToSale"];
                List<POSCurrentArticle> lst = (List<POSCurrentArticle>)Session["POSArticles"];

                Article At = a.FindLast(v => v.ID == itm);
                if (At == null) return;
                POSCurrentArticle As = lst.FindLast(v => v.ID == At.ID);
                if (As == null)
                {
                    As = new POSCurrentArticle();
                    As.ID = At.ID;
                    As.Price = (float)At.Price;
                    As.Qty = qty;
                    As.SalePrice = (float)At.SalePrice;
                    As.Code = At.Code;
                    As.Description = At.Description;
                    As.TaxCategory = (int)At.TaxCategory;
                    As.Total = As.SalePrice * As.Qty;
                    As.Price = (float)At.Price;
                    As.tnxTempID = Guid.NewGuid();
                    lst.Add(As);
                }
                else
                {
                    As.Qty += qty;
                    As.Total = As.SalePrice * As.Qty;
                    if (As.Qty <= 0)
                    {
                        lst.Remove(As);
                    }
                }

                Session["POSArticles"] = lst;
            }
            if (Command == "Clear") Session["POSArticles"] = null;

            ASPxGridView2.DataBind();
        }

        protected void CheckCallBack_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            if (Session["POSArticles"] == null)
            {
                e.Result = "0";
                return;
            }
            List<POSCurrentArticle> lst = (List<POSCurrentArticle>)Session["POSArticles"];
            if (lst.Count == 0)
            {
                e.Result = "0";
                return;
            }

            e.Result = "1";
        }

        protected void ASPxGridView1_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            var Data = Newtonsoft.Json.JsonConvert.DeserializeObject<QuoteModel>(e.Parameters);

            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();

            if (Data.ID != null)
            {

                values.Add(new ParamValue { Value = Data.ID.ToString() });
               
                values.Add(new ParamValue { Value = HttpContext.Current.Session["UserID"].ToString() });
                
                p.Keys = values;
                p.sp = "uspCreateCreditOrderFromQuotation";
                 s.LoadDataAsync(p);
                goto L;
            }
            
     
            values.Add(new ParamValue { Value = Data.Customer });
            values.Add(new ParamValue { Value = Request.Params["q"] });
            values.Add(new ParamValue { Value = Data.Date });
            values.Add(new ParamValue { Value = Data.Validity });
            values.Add(new ParamValue { Value = HttpContext.Current.Session["UserID"].ToString() });
            values.Add(new ParamValue { Value = HttpContext.Current.Session["BusinessCenter"].ToString() });
            p.Keys = values;
            p.sp = "uspinsQuotation";
            var o = s.LoadDataAsync(p);

            var CID = Newtonsoft.Json.JsonConvert.DeserializeObject<List<QuoteIDModel>>(o);
            List<POSCurrentArticle> lst = (List<POSCurrentArticle>)Session["POSArticles"];
            foreach(POSCurrentArticle rw in lst)
            {
                s = new Services.DataSource();
                p = new Services.Parameter();
                values = new List<ParamValue>();
                values.Add(new ParamValue { Value = CID[0].N.ToString() });
                values.Add(new ParamValue { Value = rw.ID.ToString() });
                values.Add(new ParamValue { Value = rw.Qty.ToString()});
               
                p.Keys = values;
                p.sp = "uspinsQuotationDetails";
                s.LoadDataAsync(p);
            }
           
            L:

            ASPxGridView1.DataBind();

        }

        public string CheckStatus(string st, object id)
        {
            if (st == "OPEN")
            {
                return "<a class='text - info'  href='javascript: CreateOrder(" + id.ToString() + " )' ><i class='fas fa-plus-circle'></i> Create Order</a>";
            }

            return "";
        }
        private class QuoteIDModel
        {
            public int N { get; set; }
        }
        private class QuoteModel
        {
      
            public string Customer { get; set; }
            public string Date { get; set; }
            public string Validity { get; set; }
            public int? ID { get; set; }
        }

        protected void ReportViewer1_Load(object sender, EventArgs e)
        {
            if (Request["__EVENTARGUMENT"] != "")
            {
                int ID = Convert.ToInt32(Request["__EVENTARGUMENT"]);
                CompanyService cs = new CompanyService();
                CustomerSuplierService customerSuplier = new CustomerSuplierService();

                CreditTNXService s = new CreditTNXService();
                var QT = s.GetQuotationByID(ID);
                if (QT.Count == 0)
                {
                   
                    return;
                }
                GeneralSettings ss = new GeneralSettings();
            
                List<DefaultModel> data = ss.GetDefauls();
               var manager = new DefaultsManager(data);
             
                ReportViewer1.LocalReport.SetParameters(new Microsoft.Reporting.WebForms.ReportParameter("Comment", manager.GetDefault(6026).DefNvarchar));
                ReportViewer1.LocalReport.DataSources.Add(new ReportDataSource("CompanyInfo", cs.GetCompanyInfo()));
                ReportViewer1.LocalReport.DataSources.Add(new ReportDataSource("Customer", customerSuplier.GetCustomerSupplierByAccount(QT[0].Account_id)));
                ReportViewer1.LocalReport.DataSources.Add(new ReportDataSource("Quotation", s.GetQuotationByID(ID)));
                ReportViewer1.LocalReport.DataSources.Add(new ReportDataSource("Details", s.GetQuotationDetailsByID(ID)));


                ReportViewer1.LocalReport.Refresh();
            }
        }
    }
}

