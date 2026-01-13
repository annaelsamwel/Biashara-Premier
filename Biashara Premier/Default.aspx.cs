using Biashara_Premier.Services;
using Biashara_Premier.Services.DashBoard;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Biashara_Premier
{
    public partial class _Default : Page
    {

     
        private class CountModel
        {
            public int Number { get; set; }
            public float? Amount { get; set; }
        }

    
        protected void Page_Load(object sender, EventArgs e)
        {
           
            if (Session["UserID"] == null) return;

            
            // Services.DataSource s = new Services.DataSource();
            // Services.Parameter p = new Services.Parameter();
            // List<ParamValue> values = new List<ParamValue>();
            // values.Add(new ParamValue { Value = Session["UserID"].ToString() });
            // p.Keys = values;
            // p.sp = "uspGetNumberOfPeddingCustomerOrders";
            //var o= s.LoadDataAsync(p);
            // var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<CountModel>>(o);
            // this.lblCustomerOrders.Text = C[0].Number.ToString("N0");

            // p.sp = "uspGetNumberPOSPendingOrders";
            //  o = s.LoadDataAsync(p);
            //  C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<CountModel>>(o);
            // this.lblPosOrders.Text = C[0].Number.ToString("N0");

            // p.sp = "uspGetTotalMothSales";
            // o = s.LoadDataAsync(p);
            // C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<CountModel>>(o);
            //  double Am = 0;
            // if (C[0].Amount != null) Am = Convert.ToDouble( C[0].Amount);
            // this.lblSales.Text =Am.ToString("N2") ;
        }
    }
}