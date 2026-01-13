using Biashara_Premier.Models.General;
using Biashara_Premier.Models.Inventory;
using Biashara_Premier.Models.Sales;
using Biashara_Premier.Services;
using Biashara_Premier.Services.Sales;
using Biashara_Premier.Utility;
using DevExpress.Web;
using Microsoft.Ajax.Utilities;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace Biashara_Premier.Sales
{
    public class SingleOrder
    {
        public long OrderNo { get; set; }
    }
    public class TempArticle
    {
        public int ID { get; set; }
        public string Code { get; set; }
        public string Description { get; set; }
        public float Qty { get; set; }
        public float Price { get; set; }
        public float SalePrice { get; set; }
        public float Total { get; set; }
        public object TaxRate { get; set; }
        public int TaxCategory { get; set; }
        public int DiscountCategory { get; set; }
        public float Discount { get; set; }
        public string tnxTempID { get; set; }
        public string GuidValue { get; set; }
        public string Comment { get; set; }
        public float QtyOrdered { get; set; }
        public object EFD { get; set; }
    }

    public class OrderLocation
    {
        public int Number { get; set; }
        public int RefNo { get; set; }
    }
    public class AttrMap
    {
        public int attrId { get; set; }
        public int? MapID { get; set; }
        public int? MapType { get; set; }
        public string Description { get; set; }
        public string AttrDescription { get; set; }
        public string AttrCode { get; set; }
    }
    public partial class POS : System.Web.UI.Page
    {
        private void MapBilling()
        {
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = 2.ToString() });
            values.Add(new ParamValue { Value = "" });
            p.Keys = values;
            p.sp = "uspGetMappingByBiillingPoint";
            articleMapps.Value = s.LoadDataAsync(p);
        }

        private void LoadArticletosale()
        {
            ArticleService article = new ArticleService();
            Session["ArticleToSale"] = article.GetArticles();
            AllAticles.Value = Newtonsoft.Json.JsonConvert.SerializeObject((List<Article>)Session["ArticleToSale"]);
        }
        private void LoadOrderLocation()
        {
            GeneralSettings Gen = new GeneralSettings();
            var attr = Gen.GetAttributes(104);
            var sortedList = attr.OrderBy(q => q.attrId).ToList();
            int count = 0;
            Panel stk = null;
            foreach (Services.Attribute d in sortedList)
            {
                if (count == 0)
                {
                    stk = new Panel();
                    stk.CssClass = "row";
                    pnlOrderLocation.Controls.Add(stk);
                }
                Panel col = new Panel();
                col.CssClass = "w-25 p-1";
                stk.Controls.Add(col);
                var btn = new Literal();
                btn.Text = "<input id='L_" + d.attrId.ToString() + "' type='button' style='background-color:#586e8c; color:#FFFF; width:100%' class='btn btnLocation' value='" + d.AttrDescription + "' />";

                col.Controls.Add(btn);
                count += 1;
                if (count == 4) count = 0;
            }

        }
        protected override void OnInit(EventArgs e)
        {
            if (!IsCallback)
            {
                Session["POSArticles"] = null;
                Session["CurrentOrder"] = null;
                Session["OrderCustomerNo"] = null;
            }
            base.OnInit(e);
        }
        protected void Page_Load(object sender, EventArgs e)
        {


            if (!IsCallback)
            {

                Response.AppendHeader("Access-Control-Allow-Origin", "*");
                Response.AppendHeader("Access-Control-Allow-Methods", "GET,POST");
                Response.AddHeader("Access-Control-Allow-Headers", "Content-Type, Accept, X-Requested-With");
                if (Session["StockLocation"] == null) Session["StockLocation"] = 228;
                if (Session["UserID"] == null)
                {
                   

                }
                LoadOrderLocation();
                LoadArticletosale();
                MapBilling();
                Services.DataSource s = new Services.DataSource();
                Services.Parameter p = new Services.Parameter();
                List<ParamValue> values = new List<ParamValue>();
                values.Add(new ParamValue { Value = 1.ToString() });
                p.Keys = values;
                p.sp = "uspGetAttrMapping";
                var o = s.LoadDataAsync(p);
                var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<AttrMap>>(o);
                int count = 0;
                int i = 0;
                Panel rw = null;
                foreach (AttrMap dd in C)
                {
                    if (count == 0)
                    {
                        rw = new Panel();
                        rw.CssClass = "row";
                        pnlButtonGroup.Controls.Add(rw);
                    }
                    Panel col = new Panel();
                    if (i == 0)
                    {
                        var btn1 = new Literal();
                        btn1.Text = "<input id='G_" + dd.attrId.ToString() + "' type='button' style='background-color:" + dd.Description + "; color:#000000' class='posGroupedButons' value='" + dd.AttrDescription + "' />";
                        G1.Controls.Add(btn1);
                        //btn.OnClientClick = "return false;";
                    }
                    if (i == 1)
                    {
                        var btn1 = new Literal();
                        btn1.Text = "<input id='G_" + dd.attrId.ToString() + "' type ='button' style='background-color:" + dd.Description + "; color:#000000' class='posGroupedButons' value='" + dd.AttrDescription + "' />";
                        G2.Controls.Add(btn1);
                        //btn.OnClientClick = "return false;";
                    }
                    if (i == 2)
                    {
                        var btn1 = new Literal();
                        btn1.Text = "<input id='G_" + dd.attrId.ToString() + "' type='button' style='background-color:" + dd.Description + "; color:#000000' class='posGroupedButons' value='" + dd.AttrDescription + "' />";
                        G3.Controls.Add(btn1);
                        //btn.OnClientClick = "return false;";
                    }
                    col.CssClass = "w-25 p-1";
                    rw.Controls.Add(col);
                    var btn = new Literal();
                    btn.Text = "<input id='G_" + dd.attrId.ToString() + "' type='button' style='background-color:" + dd.Description + "; color:#000000' class='posGroupedButons' value='" + dd.AttrDescription + "' />";
                    //btn.OnClientClick = "return false;";
                    //btn.UseSubmitBehavior = false;
                    //btn.Text = dd.AttrDescription;
                    //btn.BackColor = ColorTranslator.FromHtml(dd.Description);
                    //btn.CssClass = "posButonGroup";
                    col.Controls.Add(btn);
                    count += 1;
                    i += 1;
                    if (count == 4) count = 0;

                }
            }
        }
        
        private bool CheckStockQuantity(int ID, double Value)
        {
        
            DataManager Man = new DataManager();
            var o = Man.GetSPDataTable("uspGetCurrentStockByArticleIDLocation", Session["IssuingStock"], ID);
           var d= Newtonsoft.Json.JsonConvert.DeserializeObject<List<InventoryLevelModel>>(o);
            if(d[0].Quantity< Value)
            {
                return false;
            }

            return true;
        }
        protected void ASPxGridView1_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {

            string Command = e.Parameters.Split("|".ToCharArray()[0])[0];
            try
            {

              
                if (Command == "Clear")
                {
                    Session["POSArticles"] = null;
                    Session["CurrentOrder"] = null;
                    Session["OrderCustomerNo"] = null;
                }

                if (Command == "Load")
                {

                    Services.DataSource s = new Services.DataSource();
                    Services.Parameter p = new Services.Parameter();
                    List<ParamValue> values = new List<ParamValue>();
                    values.Add(new ParamValue { Value = e.Parameters.Split("|".ToCharArray()[0])[1] });
                    values.Add(new ParamValue { Value = e.Parameters.Split("|".ToCharArray()[0])[2] });
                    p.Keys = values;
                    p.sp = "uspGetTempItem";
                    var o = s.LoadDataAsync(p);
                    List<TempArticle> temps = Newtonsoft.Json.JsonConvert.DeserializeObject<List<TempArticle>>(o);
                    List<POSCurrentArticle> lst = (List<POSCurrentArticle>)Session["POSArticles"];
                    if (lst.Count == 0)
                    {
                        foreach (TempArticle d in temps)
                        {
                            POSCurrentArticle rw = new POSCurrentArticle();
                            rw.ID = d.ID;
                            rw.Code = d.Code;
                            rw.Description = d.Description;
                            rw.Qty = d.Qty;
                            rw.QtyOrdered = d.QtyOrdered;
                            rw.SalePrice = d.SalePrice;
                            rw.Price = d.Price;
                            rw.Total = d.Qty * d.SalePrice;
                            rw.TaxCategory = d.TaxCategory;
                            rw.tnxTempID = Guid.Parse(d.tnxTempID);
                            lst.Add(rw);

                        }
                        Session["POSArticles"] = lst;
                    }

                }


            }

            catch
            {

            }




            ASPxGridView1.DataBind();



        }
        private class ReceiptInfor
        {
            public int ID { get; set; }
            public int ReceiptNO { get; set; }
        }
        protected void PaymentCallBack_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            int TillID = 0;
            DateTime Previouse24Hour = DateTime.Now.AddHours(-24);
            POSService pOS = new POSService();
            List<Till> Tl = pOS.GetOpenTills();
            if (Tl.Count > 0)
            {
                if (Tl[0].StartDateTime < Previouse24Hour)
                {
                    TillID = -1;
                    e.Result = "-1";
                    return;
                }
                else
                {
                    TillID = Tl[0].ID;
                    Session["TillID"] = TillID;
                }

            }
            else
            {
                DataManager Man = new DataManager();
                Man.GetSPDataTable("uspinsNewTill", Session["UserID"]);
                Tl = pOS.GetOpenTills();
                Session["TillID"] = Tl[0].ID;
            }
            List<POSCurrentArticle> lst = (List<POSCurrentArticle>)Session["POSArticles"];
            double Total = 0;
            if (lst != null)
            {
                foreach (POSCurrentArticle p in lst)
                {
                    Total += p.Total;
                }

            }

            e.Result = Total.ToString();
        }

        protected void OrderLocationCallBack_Callback(object source, CallbackEventArgs e)
        {
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = Session["BusinessCenter"].ToString() });
            p.Keys = values;
            p.sp = "uspGetOrderLocationWithCustomerOnline";
            e.Result = s.LoadDataAsync(p);
        }

        protected void CustomerNoCallBack_Callback(object source, CallbackEventArgs e)
        {

            List<POSCurrentArticle> lst = (List<POSCurrentArticle>)Session["POSArticles"];
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = e.Parameter });

            p.Keys = values;
            p.sp = "uspGetActiveOrderByCustomerLocation";
            e.Result = s.LoadDataAsync(p) + "|" + Session["UserID"].ToString() + "|" + lst.Count.ToString();

        }

        protected void PressOrderCallBack_Callback(object source, CallbackEventArgs e)
        {
            try
            {
                List<POSCurrentArticle> lst = (List<POSCurrentArticle>)Session["POSArticles"];
                if (lst.Count == 0) return;
                long OrderID = Convert.ToInt64(e.Parameter.Split("|".ToCharArray()[0])[0]);
                int TableNo = Convert.ToInt32(e.Parameter.Split("|".ToCharArray()[0])[1]);
                int CustomerNo = Convert.ToInt32(e.Parameter.Split("|".ToCharArray()[0])[2]);
                if (OrderID == 0)
                {

                    //var d = s.GetSPDataTable("uspInsOrder", data.TableNo, 0, 0, 0, data.UserID, 0, 101, data.CustomerNo, "");
                    //data.OrderID = Convert.ToInt32(d.Rows[0][0]);
                    Services.DataSource s = new Services.DataSource();
                    Services.Parameter p = new Services.Parameter();
                    List<ParamValue> values = new List<ParamValue>();
                    values.Add(new ParamValue { Value = TableNo.ToString() });
                    values.Add(new ParamValue { Value = 0.ToString() });
                    values.Add(new ParamValue { Value = 0.ToString() });
                    values.Add(new ParamValue { Value = 0.ToString() });
                    values.Add(new ParamValue { Value = Session["UserID"].ToString() });
                    values.Add(new ParamValue { Value = 0.ToString() });
                    values.Add(new ParamValue { Value = 101.ToString() });
                    values.Add(new ParamValue { Value = CustomerNo.ToString() });
                    values.Add(new ParamValue { Value = "" });
                    values.Add(new ParamValue { Value = Session["BusinessCenter"].ToString() });
                    p.Keys = values;
                    p.sp = "uspInsOrderOnline";
                    var o = s.LoadDataAsync(p);
                    List<SingleOrder> order = Newtonsoft.Json.JsonConvert.DeserializeObject<List<SingleOrder>>(o);
                    OrderID = order[0].OrderNo;
                }

                foreach (POSCurrentArticle dr in lst)
                {
                    //s.GetSPBoolean("uspInsertTrans", Guid.Parse(dr.tnxTempID), dr.ID, dr.Qty, dr.SalePrice, dr.Price,
                    //                         data.OrderID, 0, 101, 0, Guid.NewGuid(), "", dr.Qty, DBNull.Value, stocklocation, data.CustomerNo);
                    //Session["StockLocation"]

                    Services.DataSource s = new Services.DataSource();
                    Services.Parameter p = new Services.Parameter();
                    List<ParamValue> values = new List<ParamValue>();
                    values.Add(new ParamValue { Value = dr.tnxTempID.ToString() });
                    values.Add(new ParamValue { Value = dr.ID.ToString() });
                    values.Add(new ParamValue { Value = dr.Qty.ToString() });
                    values.Add(new ParamValue { Value = dr.SalePrice.ToString() });
                    values.Add(new ParamValue { Value = dr.Price.ToString() });
                    values.Add(new ParamValue { Value = OrderID.ToString() });
                    values.Add(new ParamValue { Value = dr.TaxCategory.ToString() });
                    values.Add(new ParamValue { Value = 101.ToString() });
                    values.Add(new ParamValue { Value = 0.ToString() });
                    values.Add(new ParamValue { Value = Guid.NewGuid().ToString() });
                    values.Add(new ParamValue { Value = "" });
                    values.Add(new ParamValue { Value = dr.Qty.ToString() });
                    values.Add(new ParamValue { Value = 0.ToString() });
                    values.Add(new ParamValue { Value = Session["StockLocation"].ToString() });
                    values.Add(new ParamValue { Value = CustomerNo.ToString() });
                    p.Keys = values;
                    p.sp = "uspInsertTrans";
                    s.LoadDataAsync(p);
                }

                List<POSCurrentArticle> DatatTable = new List<POSCurrentArticle>();
                double Total = 0;
                foreach (POSCurrentArticle d in lst)
                {
                    if (d.Qty > d.QtyOrdered)
                    {
                        POSCurrentArticle rw = new POSCurrentArticle();
                        rw.ID = d.ID;
                        rw.Code = d.Code;
                        rw.Description = d.Description;
                        rw.Qty = d.Qty - d.QtyOrdered;
                        rw.QtyOrdered = d.QtyOrdered;
                        rw.SalePrice = d.SalePrice;
                        rw.Price = d.Price;
                        rw.Total = d.Qty * d.SalePrice;
                        rw.TaxCategory = d.TaxCategory;
                        Total += rw.Total;
                        DatatTable.Add(rw);
                    }


                }
                ReceiptModel receipt = new ReceiptModel();
                CompanyProfile co = new CompanyProfile();

                receipt.ReceiptNo = OrderID.ToString() + " - " + TableNo.ToString() + " - " + CustomerNo.ToString();
                receipt.DataTable = DatatTable;
                receipt.Cost = Total;
                receipt.Address = co.Addresss;
                receipt.City = co.City;
                receipt.CompanyName = co.CompanyName;
                receipt.Country = co.Country;
                receipt.Email = co.Email;
                receipt.Financial = false;
                receipt.hasVRN = co.HasVRN;
                receipt.Phone = co.Phone;
                receipt.PhysicalAddress = co.PhysicalAddress;
                receipt.TIN = co.TIN;
                receipt.VRN = co.VRN;
                receipt.Web = co.Web;
                receipt.isReceipt = false;
                receipt.UserName = Session["UserName"].ToString();
                receipt.Footer = "THANKS";
                receipt.Title = "POS ORDER";
                receipt.Currency = co.LocalCurrency;
                e.Result = Newtonsoft.Json.JsonConvert.SerializeObject(receipt);
            }
            catch { }
        }

        protected void MakePaymentCallBack_Callback(object source, CallbackEventArgs e)
        {
            try
            {


                double Required = Convert.ToDouble(e.Parameter.Split("|".ToCharArray()[0])[1]);
                double PaidAmount = Convert.ToDouble(e.Parameter.Split("|".ToCharArray()[0])[2]);
                var Change = PaidAmount - Required;
                List<POSCurrentArticle> lst = (List<POSCurrentArticle>)Session["POSArticles"];
                DataManager Man = new DataManager();
                var CurrentGuid = Guid.NewGuid();
                double TotalDiscountValue = 0;
                if (Session["OrderCustomerNo"] == null) Session["OrderCustomerNo"] = 0;
                if (Session["CurrentOrder"] == null) Session["CurrentOrder"] = 0;
                GeneralSettings s = new GeneralSettings();
                List<DefaultModel> data = s.GetDefauls();
                var manager = new DefaultsManager(data);
                var CASHBook = manager.GetDefault(2023).DefNvarchar;
                foreach (POSCurrentArticle dr in lst)
                {
                    if (dr.Comment == null) dr.Comment = "";
                    Man.GetSPBoolean("uspInsertTrans", dr.tnxTempID, dr.ID, dr.Qty, dr.SalePrice, dr.Price,
                                       Session["CurrentOrder"], dr.TaxCategory, dr.DiscountCategory, dr.Discount, CurrentGuid, dr.Comment, dr.QtyOrdered, dr.EFD, Session["IssuingStock"], Session["OrderCustomerNo"]);

                }

                var o = Man.GetSPDataTable("uspInsSalesonline", Session["UserID"], 3, CurrentGuid, TotalDiscountValue, 101, 0, Session["IssuingStock"], "Online", "POS", 0, Session["TillID"], Session["BusinessCenter"]);
                var dt = Newtonsoft.Json.JsonConvert.DeserializeObject<List<ReceiptInfor>>(o);
                Man.GetSPBoolean("uspInsACTnx2", CASHBook, Required, 1, DateTime.Now, Session["UserID"], dt[0].ID,
                                            0, 1, 0, "POS SALES", "Online", "POS");





                ReceiptModel receipt = new ReceiptModel();
                CompanyProfile co = new CompanyProfile();

                receipt.ReceiptNo = dt[0].ReceiptNO.ToString();
                receipt.DataTable = lst;
                receipt.Cost = Required;
           
                receipt.Address = co.Addresss;
                receipt.City = co.City;
                receipt.CompanyName = co.CompanyName;
                receipt.Country = co.Country;
                receipt.Email = co.Email;
                receipt.Financial = true;
                receipt.hasVRN = co.HasVRN;
                receipt.Phone = co.Phone;
                receipt.PhysicalAddress = co.PhysicalAddress;
                receipt.TIN = co.TIN;
                receipt.VRN = co.VRN;
                receipt.Web = co.Web;
                receipt.isReceipt = true;
                receipt.UserName = Session["UserName"].ToString();
                receipt.Footer = "THANKS";
                receipt.Title = "CHASH RECEIPT";
                receipt.Currency = co.LocalCurrency;
                e.Result = Newtonsoft.Json.JsonConvert.SerializeObject(receipt);


            }
            catch { }
   
        }

        protected void AddCheckCallBack_Callback(object source, CallbackEventArgs e)
        {
            try
            {
               
                    string desc = e.Parameter.Split("|".ToCharArray()[0])[1];
                    string q = e.Parameter.Split("|".ToCharArray()[0])[2];
                    int qty = Convert.ToInt32(q);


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

                    Article At = a.FindLast(v => v.Description == desc);
                    if (At == null) return;
                    POSCurrentArticle As = lst.FindLast(v => v.ID == At.ID);
                    if (As == null)
                    {
                    if(CheckStockQuantity(At.ID, qty) == false)
                    {
                        e.Result = "0";
                        return;
                    }
                      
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

                    double d = As.Qty + qty;
                    if (CheckStockQuantity(At.ID,d) == false)
                    {
                        e.Result = "0";
                        return;
                    }
                    As.Qty += qty;
                        As.Total = As.SalePrice * As.Qty;
                        if (As.Qty <= 0)
                        {
                            lst.Remove(As);
                        }
                    }

                    Session["POSArticles"] = lst;

                }
           
            catch { }

        }
    }
}