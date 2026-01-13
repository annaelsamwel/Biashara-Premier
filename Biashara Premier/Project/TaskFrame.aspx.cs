using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Biashara_Premier.Services.General;
namespace Biashara_Premier.Project
{
    public partial class TaskFrame : System.Web.UI.Page
    {
        [Serializable]
        public class TaskDetails
        {
            public int TaskID { get; set; }
            public string TaskName { get; set; }
            public string StartDate { get; set; }
            public string EndDate { get; set; }
            public int Duration { get; set; }
            public string Progress { get; set; }
            public List<TaskDetails> SubTasks { get; set; }
        }
        private List<TaskDetails> GetTasks()
        {
            List<TaskDetails> ts = new List<TaskDetails>();
            AttributeService s = new AttributeService();
            var at = s.GetAttributes(133);
            var at2 = at.OrderBy(x => x.attrId);
            foreach (Services.Attribute a in at2)
            {
                var nd = new DevExpress.Web.TreeViewNode();//a.AttrDescription, "ndx_" + a.attrId.ToString());
                var ct = new Control();
                var tsk = new TaskDetails { TaskID = a.attrId, Duration = 0, Progress = "0", TaskName = a.AttrDescription };
                tsk.SubTasks = new List<TaskDetails>();
                tsk.SubTasks.Add(new TaskDetails { TaskID = a.attrId + 10001, Duration = 0, Progress = "0", TaskName = a.AttrDescription });
                ts.Add(tsk);



            }
            return ts;

        }

        protected void grdSubTask_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            HttpContext.Current.Session["AttrID"] = e.Parameters;
            //grdSubTask.DataBind();
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            //TreeGrid.DataSource = GetTasks();
            //TreeGrid.DataBind();
        }
    }
}