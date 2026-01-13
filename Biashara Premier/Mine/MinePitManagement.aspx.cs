using Biashara_Premier.Services.Mine;
using Biashara_Premier.Utility;
using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Biashara_Premier.Mine
{
    public partial class MinePitManagement : System.Web.UI.Page
    {
        protected override void OnInit(EventArgs e)
        {
            if (!IsCallback) { 
                HttpContext.Current.Session["MineProjectID"] = null;
                Session["MinePitID"] = null; 
            }
            base.OnInit(e);
        }
        protected void Page_Load(object sender, EventArgs e)
        {
         
        }

        protected void ASPxGridView1_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            HttpContext.Current.Session["MineProjectID"] = Convert.ToInt32(e.Parameters);
            ASPxGridView1.DataBind();
        }

        private class FeatureModel
        {
          public int ID { get; set; }
           public int Project { get; set; }
        }
        protected void grdFeature_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
           var data =  Newtonsoft.Json.JsonConvert.DeserializeObject<FeatureModel>(e.Parameters);
            HttpContext.Current.Session["MinePitID"] = data.ID;
            foreach (GridViewColumn c in grdFeature.Columns)
            {
                if (typeof(GridViewCommandColumn) == c.GetType())
                {
                    GridViewCommandColumn bt = (GridViewCommandColumn)c;
                    bt.Visible = true;

                }
            }
            if (data.Project > 0)
            {
                foreach (GridViewColumn c in grdFeature.Columns)
                {
                    if (typeof(GridViewCommandColumn) == c.GetType())
                    {
                        GridViewCommandColumn bt = (GridViewCommandColumn)c;
                        bt.Visible = false;

                    }
                }
            }
           
         
            grdFeature.DataBind();
        }
        private class StartProjectModel
        {
            public int PitID { get; set; }
            public DateTime StartDate { get; set; }
            public DateTime EndDate { get; set; }
        }
        protected void ASPxCallback1_Callback(object source, CallbackEventArgs e)
        {
          var obj =  Newtonsoft.Json.JsonConvert.DeserializeObject<StartProjectModel>(e.Parameter);
            if(obj.StartDate> obj.EndDate)
            {
                e.Result = "ERROR";
                return;
            }
     
            DataManager Man = new DataManager();
           Man.GetSPDataTable("uspinsMinePitStarting", obj.PitID, Session["UserID"],obj.StartDate,obj.EndDate);
            e.Result = "OK";
        }
    }
}