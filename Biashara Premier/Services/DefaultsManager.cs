using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services
{
    public class DefaultsManager
    {
        private List<DefaultModel> defaults { get; set; }
        public DefaultsManager(List<DefaultModel> d)
        {
            defaults = d;
        }
        public DefaultModel GetDefault(int DefaultID)
        {
            DefaultModel ret = null;
            ret = defaults.Find(x => x.DefaultID == DefaultID);
            return ret;
        }

        public void SetDefaults(int DefaultID, string DefaultName, int DefInt, int DefBit, float DefFloat, DateTime DefDate, string DefNvarchar)
        {
          

            DataSource s = new DataSource();
            Services.Parameter p = new Services.Parameter();
            p.sp = "uspSetDefaults";
          
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = DefaultID.ToString() });
            values.Add(new ParamValue { Value = DefaultName.ToString() });
            values.Add(new ParamValue { Value = DefInt.ToString() });
            values.Add(new ParamValue { Value = DefBit.ToString() });
            values.Add(new ParamValue { Value = DefFloat.ToString() });
            values.Add(new ParamValue { Value = DefDate.ToString() });
            values.Add(new ParamValue { Value = DefNvarchar.ToString() });
            p.Keys = values;
            var o = s.LoadDataAsync(p);
        }
    }
}