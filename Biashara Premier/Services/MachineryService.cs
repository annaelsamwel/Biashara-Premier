using Biashara_Premier.Utility;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services
{
    public class MachineryService
    {


        public class MachineryModel
        {
            public int? ID { get; set; }
            public string Description { get; set; }
            public string Number { get; set; }
            public int MachineryType { get; set; }
            public int EnergyType { get; set; }
            public int EnergyConsuptionUnitType { get; set; }
            public float Unit { get; set; }
            public int EnergyUOM { get; set; }
        }

        public List<MachineryModel> GetMachineries()
        {
            DataManager Man = new DataManager();
            var o = Man.GetSPDataTable("uspGetMachinery");
            var dt = Newtonsoft.Json.JsonConvert.DeserializeObject<List<MachineryModel>>(o);
            return dt;
        }
        public void SaveMachinery(MachineryModel m)
        {
            if (m.ID == null) m.ID = 0;
            //            CREATE PROC uspinsMachinery
            //(@Description nvarchar(50)
            //           , @Number nvarchar(50)
            //           , @MachineryType int
            //           , @EnergyType int
            //           , @EnergyConsuptionUnitType int
            //           , @Unit float
            //           , @EnergyUOM int, @ID int)

            DataManager Man = new DataManager();
           Man.GetSPDataTable("uspinsMachinery",m.Description,m.Number,m.MachineryType,m.EnergyType,m.EnergyConsuptionUnitType,m.Unit,m.EnergyUOM,m.ID);
        }
    }
}