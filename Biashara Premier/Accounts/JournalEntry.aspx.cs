using Biashara_Premier.Utility;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using static Biashara_Premier.Services.Accounts.JournalEntryService;

namespace Biashara_Premier.Accounts
{
    public partial class JournalEntry : System.Web.UI.Page
    {
        protected override void OnInit(EventArgs e)
        {
            if(!IsCallback)
            {
                HttpContext.Current.Session["JournalEntryD"] = null;
            }
            base.OnInit(e);
        }
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void grvDestin_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            grvDestin.DataBind();
        }

        protected void CancelCallback_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            HttpContext.Current.Session["JournalEntryD"] = null;
        }

        private class SourceDataModel
        {
            public string AccountNo { get; set; }
            public Double Amount { get; set; }
            public int isDR { get; set; }
            public DateTime Date { get; set; }
        }
        private class MainIDModel
        {
            public int MainID { get; set; }
            public int ReceiptNo { get; set; }
        }
        protected void ssCall_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            DataManager Man = new DataManager();
            var Data = Newtonsoft.Json.JsonConvert.DeserializeObject<SourceDataModel>(e.Parameter);
            try { 
            if(HttpContext.Current.Session["JournalEntryD"] == null)
                {
                    e.Result = "Destination Account does not contain data";
                    return;
                }

            var lst = (List<JournalEntryModelD>)HttpContext.Current.Session["JournalEntryD"];
                if (lst.Count == 0)
                {
                    e.Result = "Destination Account does not contain data";
                    return;
                }
                double sum = 0;
                foreach(JournalEntryModelD n in lst)
                {
                    sum += n.Amount;
                }

                if(sum != Data.Amount)
                {
                    e.Result = "Source Amount does not match with the Destination Amount";
                    return;
                }

             var str=   Man.GetSPDataTable("uspGetReceiptNoDateTNX", 2021, Session["UserID"], Data.Date, Session["BusinessCenter"]);
             var Mdata = Newtonsoft.Json.JsonConvert.DeserializeObject<List<MainIDModel>>(str);

                Man.GetSPBoolean("uspInsACTnx2", Data.AccountNo, Data.Amount, Data.isDR, Data.Date, Session["UserID"], Mdata[0].MainID,
                                          0, 1, 0, "JOURNAL ENTRY", "Online", "JOURNAL ENTRY");


                foreach (JournalEntryModelD n in lst)
                {
                    Man.GetSPBoolean("uspInsACTnx2", n.AccountNo, n.Amount, (Data.isDR==1?0:1), Data.Date, Session["UserID"], Mdata[0].MainID,
                                          0, 1, 0, "JOURNAL ENTRY", "Online", "JOURNAL ENTRY");
                }
                e.Result = "OK";
            }
            catch(Exception ex)
            {
                e.Result = "Error: " + ex.Message;
            }
        }
    }
}