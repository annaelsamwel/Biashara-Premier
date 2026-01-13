using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Remoting.Contexts;
using System.Web;

namespace Biashara_Premier.Services.General
{

   
    public class CenterModel
    {
        public int CenterID { get; set; }
        public string Description { get; set; }
        public bool isProject { get; set; }
        public bool Blocked { get; set; }
        public int CreatedBy { get; set; }
        public object CreatedDate { get; set; }
        public int? IssuingStock { get; set; }
        public int? AddingStock { get; set; }
    }

    public class CenterService
    {
        public List<CenterModel> GetCenters(int isProject)
        {
            DataSource s = new DataSource();
            Services.Parameter p = new Services.Parameter();
            p.sp = "uspGetCenterOnline";
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = isProject.ToString() });
            p.Keys = values;
            var o = s.LoadDataAsync(p);
            var ret = Newtonsoft.Json.JsonConvert.DeserializeObject<List<CenterModel>>(o);
            return ret;
        }
        public void SaveCenter(string Description, int isProject, bool Blocked, int CenterID, int IssuingStock, int AddingStock)
        {
            


                 DataSource s = new DataSource();
            Services.Parameter p = new Services.Parameter();
            p.sp = "uspInsCenterOnline";
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = Description.ToString() });
            values.Add(new ParamValue { Value = isProject.ToString() });
            values.Add(new ParamValue { Value = s.BoolToInt(Blocked).ToString() });
            values.Add(new ParamValue { Value = HttpContext.Current.Session["UserID"].ToString() });
            values.Add(new ParamValue { Value = CenterID.ToString() });
            values.Add(new ParamValue { Value =IssuingStock.ToString() });
            values.Add(new ParamValue { Value = AddingStock.ToString() });
            p.Keys = values;
            var o = s.LoadDataAsync(p);

           
        }
    }
}