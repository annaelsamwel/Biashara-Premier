using Biashara_Premier.Utility;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Biashara_Premier
{
    public partial class Login : System.Web.UI.Page
    {

        public class BusinessInforModel
        {
            public int CenterID { get; set; }
            public string Description { get; set; }
            public bool isProject { get; set; }
            public bool Blocked { get; set; }
            public int CreatedBy { get; set; }
            public object CreatedDate { get; set; }
            public int IssuingStock { get; set; }
            public int AddingStock { get; set; }
            public string IssuingName { get; set; }
            public string AddingName { get; set; }
        }


        

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void ASPxButton1_Click(object sender, EventArgs e)
        {

            Models.General.Login login = new Models.General.Login();
            var User = login.UserLogin(this.txtUserNam.Text, this.txtPassword.Text);
            if (User != null)
            {
                DataManager Man = new DataManager();
                var o = Man.GetSPDataTable("uspGetCenterByID", User.usrFlag);
                var dt = Newtonsoft.Json.JsonConvert.DeserializeObject<List<BusinessInforModel>>(o);
                if (dt.Count == 1)
                {
                    Session["IssuingStock"] = dt[0].IssuingStock;
                    Session["BusinessCenter"] = dt[0].CenterID;
                    Session["IssuingStockName"] = dt[0].IssuingName;
                    Session["BusinessCenterName"] = dt[0].Description;
                    Session["AddingStock"] = dt[0].AddingStock;
                    Session["AddingStockName"] = dt[0].AddingName;
                }
                Session["UserID"] = User.usrPid;
                Session["UserName"] = User.usrName;
                if(Request.Params["p"] != null)
                {
                    
                    Response.Redirect(Request.Params["p"]);
                }
                else
                {
                    Response.Redirect("~/");
                }
             
            }
        }
    }
}