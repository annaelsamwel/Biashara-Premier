using Biashara_Premier.Models.Inventory;
using Biashara_Premier.Services;
using Biashara_Premier.Services.General;
using Biashara_Premier.Services.Sales;
using Biashara_Premier.Utility;
using Microsoft.Reporting.WebForms;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Biashara_Premier.Sales
{
    public partial class CustomerOrderManagement : System.Web.UI.Page
    {
        protected override void OnInit(EventArgs e)
        {
            if (!IsCallback)
            {
                Session["TempStockArticles"] = null;
            }
            base.OnInit(e);
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            CreditTNXService s = new CreditTNXService();
            s.GetInvoiceUserCenter(1);

        }
        private class ReceiptInfor
        {
            public int ID { get; set; }
            public int ReceiptNO { get; set; }
        }
        protected void cmbDescription_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
           
        }

        protected void ASPxGridView2_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            List<StockArticleModel> Temp = new List<StockArticleModel>();
           // Temp = (List<StockArticleModel>)Session["TempStockArticles"];
            CreditTNXService s = new CreditTNXService();
            var data = s.GetOrderDetailsByID(Convert.ToInt32(e.Parameters));
            foreach(var d in data)
            {
                Temp.Add(new StockArticleModel { ID = d.ArticleID, Cost = d.Cost, Quantity = d.Quantity, Description = d.Description, Code = d.Code, Total = d.Quantity * d.Cost });
                
               
               

            }
            Session["TempStockArticles"] = Temp;
            ASPxGridView2.DataBind();
        }

        private class OrderProcessModel
        {
            public int ID { get; set; }
            public string Comment { get; set; }
        }

        private string GetInvoiceSignature()
        {
            return "";
        }
        protected void ProcessCallBack_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            var Data = Newtonsoft.Json.JsonConvert.DeserializeObject<OrderProcessModel>(e.Parameter);
            List<StockArticleModel> lst = (List<StockArticleModel>)Session["TempStockArticles"];
            DataManager Man = new DataManager();
            var str = Man.GetSPDataTable("uspGetSingleCreditOrder", Data.ID);
            var Acc = Newtonsoft.Json.JsonConvert.DeserializeObject<List<Models.Sales.OrderModel>>(str);
            var CustomerAcc = Acc[0].Account_id;
            //str = Man.GetSPDataTable("uspGetReceiptNo", 10, Session["UserID"]);
            //var Main = Newtonsoft.Json.JsonConvert.DeserializeObject<List<ReceiptInfor>>(str);

            double Required = 0;
            var CurrentGuid = Guid.NewGuid();
            foreach (StockArticleModel dr in lst)
            {
                Required = dr.Quantity * dr.Cost;
                Man.GetSPBoolean("uspInsertTrans", Guid.NewGuid(), dr.ID, dr.Quantity, dr.Cost, dr.Cost,
                                   0, 0, 101, 0, CurrentGuid, Data.Comment, 0, 0, Session["IssuingStock"], 0);

            }

            var o = Man.GetSPDataTable("uspInsSalesonline", Session["UserID"], 3, CurrentGuid, 0, 101, 0, Session["IssuingStock"], "Online", "INVOICE", 0, 0, Session["BusinessCenter"]);
            var Main = Newtonsoft.Json.JsonConvert.DeserializeObject<List<ReceiptInfor>>(o);

            Man.GetSPBoolean("uspinsInvoiceFromOrder", Data.ID, Main[0].ID, Data.Comment, Session["UserID"], GetInvoiceSignature());

            Man.GetSPBoolean("uspInsACTnx2", CustomerAcc + "-CU", Required, 1, DateTime.Now, Session["UserID"], Main[0].ID,
                                           0, 1, 0, "INVOCE SALE", "Online", "INVOICE");
        }

        protected void ASPxGridView1_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            ASPxGridView1.DataBind();
        }

        protected void ReportViewer1_Load(object sender, EventArgs e)
        {
            if (Request["__EVENTARGUMENT"] != "")
            {
                int ID = Convert.ToInt32(Request["__EVENTARGUMENT"]);
                CompanyService cs = new CompanyService();
                CustomerSuplierService customerSuplier = new CustomerSuplierService();

                CreditTNXService s = new CreditTNXService();
                var QT = s.GetInvoiceByID(ID);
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
                ReportViewer1.LocalReport.DataSources.Add(new ReportDataSource("Invoince", s.GetInvoiceByID(ID)));
                ReportViewer1.LocalReport.DataSources.Add(new ReportDataSource("Details", s.GetInvoiceDetailsByID(ID)));


                ReportViewer1.LocalReport.Refresh();
            }
        }

        protected void ReportViewer2_Load(object sender, EventArgs e)
        {
            if (Request["__EVENTARGUMENT"] != "")
            {
                int ID = Convert.ToInt32(Request["__EVENTARGUMENT"]);
                CompanyService cs = new CompanyService();
                CustomerSuplierService customerSuplier = new CustomerSuplierService();

                CreditTNXService s = new CreditTNXService();
                var QT = s.GetInvoiceByID(ID);
                if (QT.Count == 0)
                {

                    return;
                }
                GeneralSettings ss = new GeneralSettings();

                List<DefaultModel> data = ss.GetDefauls();
                var manager = new DefaultsManager(data);

                ReportViewer2.LocalReport.SetParameters(new ReportParameter("Comment", manager.GetDefault(6026).DefNvarchar));
                ReportViewer2.LocalReport.DataSources.Add(new ReportDataSource("CompanyInfo", cs.GetCompanyInfo()));
                ReportViewer2.LocalReport.DataSources.Add(new ReportDataSource("Customer", customerSuplier.GetCustomerSupplierByAccount(QT[0].Account_id)));
                ReportViewer2.LocalReport.DataSources.Add(new ReportDataSource("Invoince", s.GetInvoiceByID(ID)));
                ReportViewer2.LocalReport.DataSources.Add(new ReportDataSource("Details", s.GetInvoiceDetailsByID(ID)));


                ReportViewer2.LocalReport.Refresh();
            }
        }
    }
}