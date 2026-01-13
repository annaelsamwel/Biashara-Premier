using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Biashara_Premier.General
{
    public partial class Attribute : System.Web.UI.Page
    {
        protected override void OnInit(EventArgs e)
        {
            if(!IsCallback) Session["AttributeType"] = null;

            base.OnInit(e);
        }
        protected void Page_Load(object sender, EventArgs e)
        {
           
        }

        protected void ASPxGridView1_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            Session["AttributeType"] = e.Parameters;
            ASPxGridView1.DataBind();

        }
    }
}