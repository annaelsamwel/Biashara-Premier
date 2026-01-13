using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Biashara_Premier.Services;
using Biashara_Premier.Services.General;

namespace Biashara_Premier.UserControls.General.Tools
{
    internal class UserGroup
    {
        public int UserId { get; set; }
        public int GroupId { get; set; }
    }

    internal class UserCenter
    {
        public int CenterID { get; set; }
        public int UserID { get; set; }
    }
    public partial class ucUserManagement : System.Web.UI.UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Models.General.Login login = new Models.General.Login();
                List<Models.General.User> lst = login.GetUsers(1);
                foreach(Models.General.User u in lst)
                {
                    DevExpress.Web.TreeViewNode nd = new DevExpress.Web.TreeViewNode(u.usrName, u.usrPid.ToString());
                    this.ASPxTreeView1.Nodes.Add(nd);
                }
                CenterService center = new CenterService();
                List<CenterModel> centers = center.GetCenters(0);
                foreach(CenterModel m in centers)
                {
                    DevExpress.Web.TreeViewNode nd = new DevExpress.Web.TreeViewNode(m.Description, m.CenterID.ToString());
                    this.ASPxTreeView2.Nodes.Add(nd);
                }
            }
        }

        protected void ASPxCallbackPanel1_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            string Command = e.Parameter.Split("|".ToCharArray()[0])[0];
            if (Command == "G")
            {
                string value = e.Parameter.Split("|".ToCharArray()[0])[1];
                string UserID= e.Parameter.Split("|".ToCharArray()[0])[2];
                if (UserID == "0") return;
                DevExpress.Web.TreeViewNode nd = this.ASPxTreeView1.Nodes.FindByName(value);


               
                    DataSource s = new DataSource();
                    Services.Parameter p = new Services.Parameter();
                    p.sp = "uspinsMapUserGroup";
                    List<ParamValue> values = new List<ParamValue>();
                    values.Add(new ParamValue { Value = UserID.ToString() });
                    values.Add(new ParamValue { Value = value.ToString() });
                    values.Add(new ParamValue { Value = s.BoolToInt(nd.Checked).ToString() });
                    p.Keys = values;
                    var o = s.LoadDataAsync(p);
                  

                
            }
            if (Command == "C")
            {
                string value = e.Parameter.Split("|".ToCharArray()[0])[1];
                string UserID= e.Parameter.Split("|".ToCharArray()[0])[2];
                if (UserID == "0") return;
                DevExpress.Web.TreeViewNode nd = this.ASPxTreeView2.Nodes.FindByName(value);

              


                    DataSource s = new DataSource();
                    Services.Parameter p = new Services.Parameter();
                    p.sp = "uspinsUserCenter";
                    List<ParamValue> values = new List<ParamValue>();
                values.Add(new ParamValue { Value = value.ToString() });
                values.Add(new ParamValue { Value = UserID.ToString() });
                    
                    values.Add(new ParamValue { Value = s.BoolToInt(nd.Checked).ToString() });
                    p.Keys = values;
                    var o = s.LoadDataAsync(p);
                  

                
            }

            if (Command == "L")
            {
       
                string UserID = e.Parameter.Split("|".ToCharArray()[0])[1];

                DataSource s = new DataSource();
                Services.Parameter p = new Services.Parameter();
                p.sp = "uspGetUserGroupByUserID";
                List<ParamValue> values = new List<ParamValue>();
              
                values.Add(new ParamValue { Value = UserID.ToString() });

             
                p.Keys = values;
                var o = s.LoadDataAsync(p);
                var ar = Newtonsoft.Json.JsonConvert.DeserializeObject<List<UserGroup>>(o);
                foreach(DevExpress.Web.TreeViewNode n in this.ASPxTreeView1.Nodes)
                {
                    n.Checked = false;
                    UserGroup user = ar.Find(x => x.GroupId.ToString() == n.Name);
                    if (user != null) n.Checked = true;
                }

                 s = new DataSource();
                p = new Services.Parameter();
                p.sp = "uspGetUserCenterByUserID";
                values = new List<ParamValue>();

                values.Add(new ParamValue { Value = UserID.ToString() });


                p.Keys = values;
                 o = s.LoadDataAsync(p);
                 var ar1 = Newtonsoft.Json.JsonConvert.DeserializeObject<List<UserCenter>>(o);
                foreach (DevExpress.Web.TreeViewNode n in this.ASPxTreeView2.Nodes)
                {
                    n.Checked = false;
                    UserCenter user = ar1.Find(x => x.CenterID.ToString() == n.Name);
                    if (user != null) n.Checked = true;
                }


            }
        }
    }
}