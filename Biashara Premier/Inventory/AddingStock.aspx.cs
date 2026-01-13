using Biashara_Premier.Models.Inventory;
using Biashara_Premier.Services;
using Biashara_Premier.Services.Inventory;
using Biashara_Premier.Utility;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Biashara_Premier.Inventory
{
    public partial class AddingStock : System.Web.UI.Page
    {
        protected override void OnInit(EventArgs e)
        {
            if (!IsCallback)
            {
                Session["AddingStockMode"] = 0;
            }
            base.OnInit(e);
        }
        protected void Page_Load(object sender, EventArgs e)
        {


        }

        public class SingleArticle
        {
            public int ID { get; set; }
            public string Code { get; set; }
            public string Description { get; set; }
            public float Cost { get; set; }
            public float Price { get; set; }
            public int TaxCategory { get; set; }
            public int Group { get; set; }
            public bool Disabled { get; set; }
            public int Currency { get; set; }
            public bool CheckStock { get; set; }
            public int AddigStock { get; set; }
            public int IssueingStock { get; set; }
            public int UOM { get; set; }
            public int BOM { get; set; }
            public int Category { get; set; }
            public float MinQuantity { get; set; }
            public string SaleAccount { get; set; }
            public string CostAccount { get; set; }
            public string StockAccount { get; set; }
        }

        protected void cmbDescription_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            Session["AddingStockMode"] = e.Parameter;
            cmbDescription.DataBind();
        }

        protected void CostCallBack_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            //
            DataManager m = new DataManager();
            var o = m.GetSPDataTable("getArticleByID", e.Parameter);
            var d = Newtonsoft.Json.JsonConvert.DeserializeObject<List<SingleArticle>>(o);
            e.Result = d[0].Cost.ToString();
        }

        public class ClientArticleModel
        {
            public int ID { get; set; }
            public double Quantity { get; set; }
            public double Cost { get; set; }
            public DateTime? ExpiryDate { get; set; }
            public string BatchNumber { get; set; }
        }

        protected void AddCallback_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            List<StockArticleModel> Temp = new List<StockArticleModel>();
            Temp = (List<StockArticleModel>)Session["TempStockArticles"];
            var d = Newtonsoft.Json.JsonConvert.DeserializeObject<ClientArticleModel>(e.Parameter);
            d.ExpiryDate = (d.ExpiryDate == null ? new DateTime(2090, 1, 1) : d.ExpiryDate);
            d.BatchNumber = (d.BatchNumber == null ? "" : d.BatchNumber);
            var dr = Temp.FindLast(x => x.ID == d.ID);

            ArticleService article = new ArticleService();
            var a = article.GetArticles();
            var dt = a.FindLast(x => x.ID == d.ID);
            if (dr == null)
            {
                Temp.Add(new StockArticleModel
                {
                    ID = d.ID,
                    Cost = d.Cost,
                    BatchNumber = d.BatchNumber,
                    Quantity = d.Quantity,
                    ExpiryDate = (DateTime)d.ExpiryDate
                                                                    ,
                    Description = dt.Description,
                    Code = dt.Code
                    ,
                    Total = d.Quantity * d.Cost
                });


            }
            else
            {
                dr.BatchNumber = d.BatchNumber;
                dr.ExpiryDate = (DateTime)d.ExpiryDate;
                dr.Quantity += d.Quantity;
                dr.Cost = d.Cost;
                if (dr.Quantity <= 0) Temp.Remove(dr);
            }

            Session["TempStockArticles"] = Temp;
        }

        protected void ASPxGridView2_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            ASPxGridView2.DataBind();
        }

        private class ProcessModel
        {
            public int Mode { get; set; }
            public string Account { get; set; }
            public DateTime Date { get; set; }
        }

        private class MainModel
        {
            public int MainID { get; set; } 
        }
        protected void ASPxCallback1_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            List<StockArticleModel> Temp = new List<StockArticleModel>();
            Temp = (List<StockArticleModel>)Session["TempStockArticles"];
            if (Temp.Count == 0)
            {
                e.Result = "There is no Item to process";
                return;
            }
            try
            {
                var d = Newtonsoft.Json.JsonConvert.DeserializeObject<ProcessModel>(e.Parameter);
                double Amount = 0;
                if (d.Mode == 0)//Manual Adding Stock
                {
                    DataManager m = new DataManager();
                    var o = m.GetSPDataTable("uspGetStockMainIDOnline", Session["UserID"], d.Date, Session["BusinessCenter"]);
                    var dt = Newtonsoft.Json.JsonConvert.DeserializeObject<List<MainModel>>(o);
                    foreach(StockArticleModel dr in Temp)
                    {
                        Amount += dr.Cost * dr.Quantity;
                        m.GetSPBoolean("uspInsStock", dr.ID, d.Date, dr.ExpiryDate, dr.Cost, dr.Quantity, Session["AddingStock"], "",        
                                        Session["UserID"], dt[0].MainID, "Online", "MANUAL ADD STOCK", dr.BatchNumber);
                    }

                    m.GetSPBoolean("uspInsACTnx", d.Account, Amount, 0, d.Date, Session["UserID"], dt[0].MainID, 0, 1, dt[0].MainID, "Online", "MANUAL ADD STOCK");


                }
                Session["TempStockArticles"] = null;
                e.Result = "OK";
            }
            catch(Exception ex)
            {
                e.Result = "Error " + ex.Message;
            }
        }
    }
}