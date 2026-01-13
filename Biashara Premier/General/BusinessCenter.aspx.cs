using Biashara_Premier.Services;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Biashara_Premier.General
{
    public partial class BusinessCenter : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Services.GeneralSettings atr = new Services.GeneralSettings();
                List<Services.Attribute> lst = atr.GetAttributes(105);
                foreach (Services.Attribute u in lst)
                {
                    DevExpress.Web.TreeViewNode nd = new DevExpress.Web.TreeViewNode(u.AttrDescription, u.attrId.ToString());
                    this.ASPxTreeView1.Nodes.Add(nd);
                }
            }
         
        }

        protected void ASPxCallbackPanel1_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            string Command = e.Parameter.Split("|".ToCharArray()[0])[0];
            if (Command == "G")
            {
                string value = e.Parameter.Split("|".ToCharArray()[0])[1];
                string UserID = e.Parameter.Split("|".ToCharArray()[0])[2];
                if (UserID == "0") return;
                DevExpress.Web.TreeViewNode nd = this.ASPxTreeView1.Nodes.FindByName(value);



                DataSource s = new DataSource();
                Services.Parameter p = new Services.Parameter();
                p.sp = "uspinsCenterStockLocation";
                List<ParamValue> values = new List<ParamValue>();
                values.Add(new ParamValue { Value = UserID.ToString() });
                values.Add(new ParamValue { Value = value.ToString() });
                values.Add(new ParamValue { Value = s.BoolToInt(nd.Checked).ToString() });
                p.Keys = values;
                var o = s.LoadDataAsync(p);



            }
            else
            {
                string UserID = e.Parameter.Split("|".ToCharArray()[0])[1];

                DataSource s = new DataSource();
                Services.Parameter p = new Services.Parameter();
                p.sp = "uspGetStockLocationByCenterID";
                List<ParamValue> values = new List<ParamValue>();

                values.Add(new ParamValue { Value = UserID.ToString() });


                p.Keys = values;
                var o = s.LoadDataAsync(p);
                var ar = Newtonsoft.Json.JsonConvert.DeserializeObject<List<LocationCenter>>(o);
                foreach (DevExpress.Web.TreeViewNode n in this.ASPxTreeView1.Nodes)
                {
                    n.Checked = false;
                    LocationCenter user = ar.Find(x => x.AttrID.ToString() == n.Name);
                    if (user != null) n.Checked = true;
                }
            }
        }
    }
    internal class LocationCenter
    {
        public int CenterID { get; set; }
        public int AttrID { get; set; }
    }
}