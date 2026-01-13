using Biashara_Premier.Services.General;
using Biashara_Premier.Services.Sales;
using Microsoft.Reporting.WebForms;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Biashara_Premier.Report.Pages
{
    public partial class Quotation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(Request.Params["q"]==null)
            {
                Response.Redirect("~/");
                return;
            }
          
            if (!IsPostBack)
            {
               
            }
           
        }
    }
}