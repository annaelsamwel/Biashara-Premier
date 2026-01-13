using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Biashara_Premier.UserControls.General.Tools
{
    public partial class ucGroupRights : System.Web.UI.UserControl
    {
        private List<Models.General.Right> lst;
        private List<Models.General.GroupRight> GroupRights;
        private string CurrentRightGroup = "0";
        private void AddChild(DevExpress.Web.TreeViewNode nd, int ParentID)
        {
            var N = lst.FindAll(x => x.ParentID == ParentID);
            foreach (var c in N)
            {
                DevExpress.Web.TreeViewNode d = new DevExpress.Web.TreeViewNode(c.Description, c.ID.ToString());
                nd.Nodes.Add(d);
                AddChild(d, c.ID);
            }
        }
        protected void Page_Load(object sender, EventArgs e)
        {
         
            if (!IsPostBack)
            {
                Models.General.Login login = new Models.General.Login();
                 lst = login.GetRights();
                var N = lst.FindAll(x => x.ParentID == 0);
                foreach(var c in N){
                    DevExpress.Web.TreeViewNode nd = new DevExpress.Web.TreeViewNode(c.Description, c.ID.ToString());
                    this.ASPxTreeView1.Nodes.Add(nd);
                    AddChild(nd, c.ID);
                }
                this.ASPxTreeView1.ExpandAll();

            }
        }

        DevExpress.Web.TreeViewNode FindTreenodeByName(DevExpress.Web.TreeViewNode nd, string Name)
        {
            if(nd.Name == Name)
            {
                return nd;
            }
            foreach(DevExpress.Web.TreeViewNode n in nd.Nodes)
            {
                DevExpress.Web.TreeViewNode nn =  FindTreenodeByName(n, Name);
                if(nn != null)
                {
                   
                    return nn;
                }
            }
            return null;
        }
        private void CheckAllNode(DevExpress.Web.TreeViewNode nd)
        {
            if(CurrentRightGroup != "0")
            {
              Models.General.Login login = new Models.General.Login();
                login.SaveGroupRight(CurrentRightGroup, nd.Name, nd.Checked);
            }
        

            foreach (DevExpress.Web.TreeViewNode n in nd.Nodes)
            {
                n.Checked = nd.Checked;
                CheckAllNode(n);
            }
        }
        private void MakeCheckedByRight(DevExpress.Web.TreeViewNode nd)
        {
            nd.Checked = false;
            var data = GroupRights.Find(x => x.UserSecNr.ToString() == nd.Name);
            if(data != null)
            {
                nd.Checked = true;
            }
            foreach (DevExpress.Web.TreeViewNode n in nd.Nodes)
            {

                MakeCheckedByRight(n);
            }
        }
        protected void ASPxCallbackPanel1_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            string Command = e.Parameter.Split("|".ToCharArray()[0])[0];
            if (Command == "C")
            {
                string value = e.Parameter.Split("|".ToCharArray()[0])[1];
                CurrentRightGroup = e.Parameter.Split("|".ToCharArray()[0])[2];
                foreach (DevExpress.Web.TreeViewNode n in ASPxTreeView1.Nodes)
                {
                    DevExpress.Web.TreeViewNode node = FindTreenodeByName(n, value);
                    if (node != null)
                    {
                        CheckAllNode(node);
                        break;
                    }
                }
            }
            else if(Command == "L")
            {
                string value = e.Parameter.Split("|".ToCharArray()[0])[1];
                Models.General.Login login = new Models.General.Login();
                GroupRights = login.GetRightByGroup(value);
                foreach (DevExpress.Web.TreeViewNode n in ASPxTreeView1.Nodes)
                {
                    MakeCheckedByRight(n);
                }
            }
          
        }

        protected void ASPxGridView1_InitNewRow(object sender, DevExpress.Web.Data.ASPxDataInitNewRowEventArgs e)
        {
            e.NewValues["usrIsGroup"] = 1;
          
            
        }

      

        protected void ASPxGridView1_CellEditorInitialize(object sender, DevExpress.Web.ASPxGridViewEditorEventArgs e)
        {
           
        }

        protected void ASPxGridView1_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            
        }

        protected void ASPxGridView1_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues["usrIsGroup"] = true;
            e.NewValues["PepId"] = 0;
        }
    }
}