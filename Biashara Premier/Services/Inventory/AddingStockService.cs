using Biashara_Premier.Models.Inventory;
using Biashara_Premier.Utility;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services.Inventory
{


    public class AddinstockComboModel
    {
        public string AccountNo { get; set; }
        public string AccountName { get; set; }
        public bool isDeleted { get; set; }
        public int CreatedBy { get; set; }
        public DateTime DateCreated { get; set; }
        public string Description { get; set; }
        public bool isOneSided { get; set; }
        public string RefID { get; set; }
        public bool isForeign { get; set; }
        public int Currency { get; set; }
        public int UserID { get; set; }
        public float OpenBalance { get; set; }
        public bool StockAdjastment { get; set; }
    }

    public class AddingStockService
    {
       public List<StockArticleModel> GetTempStockArticles()
        {
            List<StockArticleModel> ret = new List<StockArticleModel>();
            if(HttpContext.Current.Session["TempStockArticles"] == null)
            {
                HttpContext.Current.Session["TempStockArticles"] = ret;
            }
            else
            {
                ret = (List<StockArticleModel>)HttpContext.Current.Session["TempStockArticles"];
            }

            return ret;
        }
       
        public List<AddinstockComboModel> GetAccountCombo(int mode)
        {
            DataManager Man = new DataManager();
            var Ret = new List<AddinstockComboModel>();
            if (mode == 0)
            {
                var o = Man.GetSPDataTable("uspGetACStockAdjastment");
                 Ret = Newtonsoft.Json.JsonConvert.DeserializeObject<List<AddinstockComboModel>>(o);
            }
            else
            {
                var o = Man.GetSPDataTable("uspGetOrderByCenter",HttpContext.Current. Session["BusinessCenter"],0);
                Ret = Newtonsoft.Json.JsonConvert.DeserializeObject<List<AddinstockComboModel>>(o);
                
            }
            return Ret;
        }
        public List<AddinstockComboModel> GetCustomerOders()
        {
            DataManager Man = new DataManager();
            var Ret = new List<AddinstockComboModel>();
            
                var o = Man.GetSPDataTable("uspGetOrderByCenter", HttpContext.Current.Session["BusinessCenter"], 1);
                Ret = Newtonsoft.Json.JsonConvert.DeserializeObject<List<AddinstockComboModel>>(o);

            
            return Ret;
        }
    }
}