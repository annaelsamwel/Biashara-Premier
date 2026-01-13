using Biashara_Premier.Services;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Utility
{
    public class DataManager
    {
        public bool GetSPBoolean(string sp, params object[] spValue)
        {
           
            try
            {
                Services.DataSource s = new Services.DataSource();
                Services.Parameter p = new Services.Parameter();
                List<ParamValue> values = new List<ParamValue>();
                foreach(object obj in spValue)
                {
                    values.Add(new ParamValue { Value = obj.ToString() });
                }
                          
                p.Keys = values;
                p.sp = sp;
                s.LoadDataAsync(p);
            }
            catch
            {
                return false;
            }

            return true;
        }
        public string GetSPDataTable(string sp, params object[] spValue)
        {

            try
            {
                Services.DataSource s = new Services.DataSource();
                Services.Parameter p = new Services.Parameter();
                List<ParamValue> values = new List<ParamValue>();
                foreach (object obj in spValue)
                {
                    values.Add(new ParamValue { Value = obj.ToString() });
                }

                p.Keys = values;
                p.sp = sp;
               var sr = s.LoadDataAsync(p);
                return sr;
            }
            catch
            {
                return "";
            }

          
        }
    }
}