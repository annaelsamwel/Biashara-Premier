using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services.General
{


   
    public class DeliveryPeriodMOdel
    {
        public int PeriodID { get; set; }
        public string Description { get; set; }
        public int Days { get; set; }
        public bool Blocked { get; set; }
    }

    public  class DeliveryPeriodService
    {
        public List<DeliveryPeriodMOdel> GetDeliveryPeriods()
        {
            DataSource s = new DataSource();
            Services.Parameter p = new Services.Parameter();
            p.sp = "uspGetDeliveryPeriod";
            List<ParamValue> values = new List<ParamValue>();

            p.Keys = values;
            var o = s.LoadDataAsync(p);
            var ret = Newtonsoft.Json.JsonConvert.DeserializeObject<List<DeliveryPeriodMOdel>>(o);
            return ret;
        }
        public void SaveDeliveryPeriod(int Days, string Description, bool Blocked, int PeriodID)
        {
            DataSource s = new DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = Days.ToString() });
            values.Add(new ParamValue { Value = Description.ToString() });           
            values.Add(new ParamValue { Value = s.BoolToInt(Blocked).ToString() });        
            values.Add(new ParamValue { Value = PeriodID.ToString() });           
            p.Keys = values;


            p.sp = "uspInsDeliveryPeriod";
            s.LoadDataAsync(p);
        }
        
         
    }
}