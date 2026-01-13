using Biashara_Premier.Utility;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using Biashara_Premier.Services.General;
namespace Biashara_Premier.Services.Project
{
    public class ProjectService
    {
        #region Models
        public class ProjectModel
        {
            public int? ID { get; set; }
            public string ProjectName { get; set; }
            public string Description { get; set; }
            public DateTime StartDate { get; set; }
            public DateTime EndDate { get; set; }
            public int CenterID { get; set; }
            public int Status { get; set; }
            public int UserID { get; set; }
        }
        public class ProjectStatusModel
        {
            public int ID { get; set; }
            public string Description { get; set; }
            public ProjectStatusModel(int i, string d)
            {
                ID = i;
                Description = d;
            }
        }
        public class TaskProgressModel
        {
            public int Percentage { get; set; }
        }
        public class TaskDetails
        {
            public string TaskID { get; set; }
            public List<TaskDetails> SubTasks { get; set; }
            public string TaskName { get; set; }
            public string StartDate { get; set; }
            public string EndDate { get; set; }
            public int Duration { get; set; }
            public int Progress { get; set; }

        }
        public class TaskModel
        {
            public int? ID { get; set; }
            public int AttrID { get; set; }
            public string Subject { get; set; }
            public DateTime StartDate { get; set; }
            public DateTime EndDate { get; set; }
            public int Progress { get; set; }
            public int ProjectID { get; set; }
            public int Duration { get; set; }
        }
        public class TaskHumanResourceModel
        {
            public int? ID { get; set; }
            public int TaskID { get; set; }
            public int PeopleID { get; set; }
            public double CostPerDay { get; set; }
            public int? AttrID { get; set; }
        }

        public class TaskMachineryModel
        {
            public int? ID { get; set; }
            public int TaskID { get; set; }
            public int MachineryID { get; set; }
            public double CostPerday { get; set; }
        }


        public class TaskAnalysisModel
        {
            public string Group { get; set; }
            public int? ID { get; set; }
            public int? AttrID { get; set; }
            public string SubTask { get; set; }
            public DateTime? StartDate { get; set; }
            public DateTime? EndDate { get; set; }
            public int? Progress { get; set; }
            public int? ProjectID { get; set; }
            public int? Duration { get; set; }
            public string Description { get; set; }
            public string Title { get; set; }
            public float? CostPerDay { get; set; }
            public string Task { get; set; }
            public int? TaskID { get; set; }
            public float? TotalCost { get; set; }
        }

        #endregion

        public List<ProjectModel> GetProjects()
        {

            DataManager Man = new DataManager();
            var o = Man.GetSPDataTable("uspGetProject");
            var dt = Newtonsoft.Json.JsonConvert.DeserializeObject<List<ProjectModel>>(o);
            return dt;

        }
        public void SaveProject(ProjectModel m)
        {
            if (m.ID == null) m.ID = 0;


            DataManager Man = new DataManager();
            Man.GetSPDataTable("uspinsProject", m.ProjectName, m.Description, m.StartDate, m.EndDate,
                 HttpContext.Current.Session["BusinessCenter"], m.Status, HttpContext.Current.Session["UserID"], m.ID);
        }
        public List<ProjectStatusModel> GetProjectStatuses()
        {
            List<ProjectStatusModel> s = new List<ProjectStatusModel>();
            s.Add(new ProjectStatusModel(0, "PENDING"));
            s.Add(new ProjectStatusModel(1, "ON PROGRESS"));
            s.Add(new ProjectStatusModel(2, "COMPLETED"));
            s.Add(new ProjectStatusModel(3, "SUSPENDED"));
            return s;


        }
        public List<TaskModel> GetTaskByProject(int ID, int AttrID)
        {
            DataManager Man = new DataManager();
            var o = Man.GetSPDataTable("uspGetTaskByProjectID", ID);
            var dt = Newtonsoft.Json.JsonConvert.DeserializeObject<List<TaskModel>>(o);
            List<TaskModel> Ret = dt.FindAll(x => x.AttrID == AttrID);
            return Ret;

        }
        public void SaveTask(TaskModel m)
        {
            if (m.ID == null) m.ID = 0;
            if (m.StartDate > m.EndDate)
            {
                throw new Exception("End Date must be greater than start date");
            }
            DataManager Man = new DataManager();
            DateTime d = m.StartDate;
            int count = 0;
            while (d < m.EndDate)
            {

                d = d.AddDays(1);
                count++;
            }



            var o = Man.GetSPDataTable("uspinsTask", HttpContext.Current.Session["AttrID"], m.Subject, m.StartDate, m.EndDate, m.Progress, HttpContext.Current.Session["ProjectID"], count, m.ID);
            // CREATE PROC uspinsTask(@AttrID int
            //, @Subject nvarchar(50)

            //, @StartDate datetime
            //, @EndDate datetime
            //, @Progress int
            //, @ProjectID int
            //, @Duration int, @ID int)
        }

        public List<TaskDetails> GetTasks()
        {
            string ProjectID = HttpContext.Current.Session["ProjectID"].ToString();
            List<TaskDetails> ts = new List<TaskDetails>();
            AttributeService s = new AttributeService();
            var at = s.GetAttributes(133);
            var at2 = at.OrderBy(x => x.attrId);

            DataManager Man = new DataManager();
            var o = Man.GetSPDataTable("uspGetTaskByProjectID", ProjectID);
            var dt = Newtonsoft.Json.JsonConvert.DeserializeObject<List<TaskModel>>(o);
            foreach (Services.Attribute a in at2)
            {
                List<TaskModel> Ret = dt.FindAll(x => x.AttrID == a.attrId);
                var tsk = new TaskDetails { TaskID = a.attrId.ToString(), TaskName = a.AttrDescription };

                if (Ret.Count > 0)
                {
                    var Start = Ret.OrderBy(x => x.StartDate).ToList()[0].StartDate;
                    var End = Ret.OrderByDescending(x => x.StartDate).ToList()[0].EndDate;
                    var Duration = Ret.Max(x => x.Duration);
                    var Prograss = Ret.Sum(x => x.Progress) / Ret.Count;

                    DateTime d = Start;
                    int count = 0;
                    while (d < End)
                    {

                        d = d.AddDays(1);
                        count++;
                    }
                    tsk = new TaskDetails { TaskID = a.attrId.ToString(), StartDate = Start.ToString("dd MMMM yyyy"), EndDate = End.ToString("dd MMMM yyyy"), Duration = count, Progress = Prograss, TaskName = a.AttrDescription };

                }

                tsk.SubTasks = new List<TaskDetails>();

                foreach (TaskModel m in Ret)
                {
                    tsk.SubTasks.Add(new TaskDetails { TaskID = m.ID.ToString(), StartDate = m.StartDate.ToString("dd MMMM yyyy"), EndDate = m.EndDate.ToString("dd MMMM yyyy"), Duration = m.Duration, Progress = m.Progress, TaskName = m.Subject });
                }
                ts.Add(tsk);



            }
            return ts;

        }
        public List<TaskProgressModel> GetTaskProgresses()
        {
            List<TaskProgressModel> L = new List<TaskProgressModel>();
            for (int x = 0; x < 101; x++)
            {
                L.Add(new TaskProgressModel { Percentage = x });
            }
            return L;
        }
        public List<TaskHumanResourceModel> GetTaskHumanResources()
        {
            if (HttpContext.Current.Session["CurrentTaskID"] == null) HttpContext.Current.Session["CurrentTaskID"] = 0;
            DataManager Man = new DataManager();
            var o = Man.GetSPDataTable("uspGetTaskHumanResourceByTaskID", HttpContext.Current.Session["CurrentTaskID"]);
            var dt = Newtonsoft.Json.JsonConvert.DeserializeObject<List<TaskHumanResourceModel>>(o);
            return dt;
        }
        public void SaveTaskHumanResource(TaskHumanResourceModel m)
        {

            if (m.ID == null) m.ID = 0;

            DataManager Man = new DataManager();
            Man.GetSPDataTable("uspinsTaskHumanResource", HttpContext.Current.Session["CurrentTaskID"], m.PeopleID, m.CostPerDay, m.ID, m.AttrID);
        }
        public void DeleteTaskHumanResource(TaskHumanResourceModel m)
        {

            DataManager Man = new DataManager();
            Man.GetSPDataTable("uspDeleteTaskHumanResource", m.ID);
        }


        public List<TaskMachineryModel> GetTaskMachineries()
        {
            if (HttpContext.Current.Session["CurrentTaskID"] == null) HttpContext.Current.Session["CurrentTaskID"] = 0;
            DataManager Man = new DataManager();
            var o = Man.GetSPDataTable("uspGetTaskkMachineryByTaskID", HttpContext.Current.Session["CurrentTaskID"]);
            var dt = Newtonsoft.Json.JsonConvert.DeserializeObject<List<TaskMachineryModel>>(o);
            return dt;
        }
        public void SaveTaskMachinery(TaskMachineryModel m)
        {
            if (m.ID == null) m.ID = 0;
            if (HttpContext.Current.Session["CurrentTaskID"] == null) HttpContext.Current.Session["CurrentTaskID"] = 0;
            DataManager Man = new DataManager();
            Man.GetSPDataTable("uspinsTaskMachinery", HttpContext.Current.Session["CurrentTaskID"], m.MachineryID, m.CostPerday, m.ID);
        }
        public void DeleteTaskMachinery(TaskMachineryModel m)
        {

            DataManager Man = new DataManager();
            Man.GetSPDataTable("uspDeleteTaskMachinery", m.ID);
        }

        public List<TaskAnalysisModel> GetProjectTaskAnalysis(int projectID)
        {
            //
            DataManager Man = new DataManager();
            var o = Man.GetSPDataTable("uspGetTaskRPTCostAnalysisByProjectID", projectID);
            var dt = Newtonsoft.Json.JsonConvert.DeserializeObject<List<TaskAnalysisModel>>(o);
            return dt;
        }
    }
}
