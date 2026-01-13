using System;
using System.Collections.Generic;
using System.Linq;
using System.Security;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Biashara_Premier
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
           
            if (Session["UserID"] == null)
            {
                if (Request.Path.ToLower() == "/default.aspx".ToLower())
                {
                  //  Response.Redirect("~/login");
                }
                else
                {
                   // Response.Redirect("~/login?p=" + SecurityElement.Escape(Request.Path));
                }
             
            }
            Session["CurrentDate"] = DateTime.Today;
           
           
        }
    }
}