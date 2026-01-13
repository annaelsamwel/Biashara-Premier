using Biashara_Premier.Utility;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services.Mine
{
    public class MiningService
    {
        #region models
        public class MineProjectModel
        {
            public int? ID { get; set; }
            public string MineName { get; set; }
            public DateTime StartDate { get; set; }
            public string Description { get; set; }
            public int MineCategory { get; set; }
            public float MineralReserve { get; set; }
            public int MineralType { get; set; }
            public int UOM { get; set; }
            public string City { get; set; }
            public string Country { get; set; }
            public string Location { get; set; }
            public string Latitude { get; set; }
            public string Longitude { get; set; }
        }

        public class MinePitModel
        {
            public int? ID { get; set; }
            public string Name { get; set; }
            public string Description { get; set; }
            public DateTime DateCreated { get; set; }
            public int UserID { get; set; }
            public string Location1 { get; set; }
            public string Location2 { get; set; }
            public string Location3 { get; set; }
            public string Location4 { get; set; }
            public int MineProjectID { get; set; }
            public float TargetQuantity { get; set; }
            public int ProjectID { get; set; }
            public string Status { get; set; }
        }


        public class MinePitFeatureModel
        {
            public int? ID { get; set; }
            public int PitID { get; set; }
            public int FeatureID { get; set; }
            public float Length { get; set; }
            public float Width { get; set; }
            public float Depth { get; set; }
        }


        public class TaskModel
        {
            public int ID { get; set; }
            public int ParentID { get; set; }
            public string Subject { get; set; }
            public object Description { get; set; }
            public DateTime StartDate { get; set; }
            public DateTime EndDate { get; set; }
            public int PercentComplete { get; set; }
            public int Duration { get; set; }
            public int ProjectID { get; set; }
            public List<TaskModel> SubTasks { get; set; }
            // public List<TaskModel>
        }

        #endregion
        public List<MineProjectModel> GetMineProjects()
        {
            DataManager Man = new DataManager();
            var o = Man.GetSPDataTable("uspGetMineProject");
            var dt = Newtonsoft.Json.JsonConvert.DeserializeObject<List<MineProjectModel>>(o);
            return dt;
        }
        public void SaveMineProject(MineProjectModel m)
        {
            if (m.ID == null) m.ID = 0;
            DataManager Man = new DataManager();
            int CenterID = HttpContext.Current.Session["BusinessCenter"] == null ? 0 : (int)HttpContext.Current.Session["BusinessCenter"];
            Man.GetSPBoolean("uspinsMineProject", m.MineName, m.StartDate, m.Description, m.MineCategory, m.MineralReserve, m.MineralType
                                , m.UOM, m.City, m.Country, m.Location, m.Latitude, m.Longitude, m.ID, CenterID);
        }

        public List<MinePitModel> GetMinePit()
        {
            int ID = HttpContext.Current.Session["MineProjectID"] == null ? 0 : (int)HttpContext.Current.Session["MineProjectID"];
            DataManager Man = new DataManager();
            var o = Man.GetSPDataTable("uspGetMinePit", ID);
            var dt = Newtonsoft.Json.JsonConvert.DeserializeObject<List<MinePitModel>>(o);
            return dt;

        }
        public void SaveMinePit(MinePitModel m)
        {
            if (m.ID == null) m.ID = 0;
            if (HttpContext.Current.Session["MineProjectID"] == null) return;

            int ID = (int)HttpContext.Current.Session["MineProjectID"];
            int User = (int)HttpContext.Current.Session["UserID"];
            DataManager Man = new DataManager();
            var o = Man.GetSPDataTable("uspinsMinePit", m.Name, m.Description, User, m.Location1, m.Location2, m.Location3, m.Location4, ID, m.TargetQuantity, m.ID);
        }
        public List<MinePitFeatureModel> GetMinePitFeature()
        {

            int ID = HttpContext.Current.Session["MinePitID"] == null ? 0 : (int)HttpContext.Current.Session["MinePitID"];
            DataManager Man = new DataManager();
            var o = Man.GetSPDataTable("GetMinePitFeature", ID);
            var dt = Newtonsoft.Json.JsonConvert.DeserializeObject<List<MinePitFeatureModel>>(o);
            return dt;
        }

        public void SaveMinePitFeature(MinePitFeatureModel m)
        {
            // CREATE PROC uspinsMinePitFeature(@PitID int
            //, @FeatureID int
            //, @Length float
            //, @Width float
            //, @Depth float, @ID int)

            if (m.ID == null) m.ID = 0;
            if (HttpContext.Current.Session["MinePitID"] == null) return;

            int ID = (int)HttpContext.Current.Session["MinePitID"];

            DataManager Man = new DataManager();
            Man.GetSPBoolean("uspinsMinePitFeature", ID, m.FeatureID, m.Length, m.Width, m.Depth, m.ID);
        }
        public List<TaskModel> GetTask(int ID)
        {
            DataManager Man = new DataManager();
            var o = Man.GetSPDataTable("uspGetTaskByProjectID", ID);
            var dt = Newtonsoft.Json.JsonConvert.DeserializeObject<List<TaskModel>>(o);
            return  dt;
        }
    }
}