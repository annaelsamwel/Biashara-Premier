using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;

namespace BiasharaAPINet.Controllers
{

    public class Table
    {
        public byte[] TableData { get; set; }
    }
    public class ParamValue
    {
        public string Value { get; set; }
    }
    public class Parameter
    {
        public List<ParamValue> Keys { get; set; }
        public string sp { get; set; }
        public int Extra { get; set; }
    }

    
    public class VTCoreController : ApiController
    {
        [HttpPost]
        [Route("bp/data")]
        public Table DataTable(Parameter parm)
        {


            try
            {
                List<object> list = new List<object>();
                if (parm.Keys != null)
                {
                    foreach (ParamValue v in parm.Keys)
                    {
                        list.Add(v.Value);
                    }
                }
                Table tb = new Table();
                Data.SQLSERVER s = new Data.SQLSERVER();
                var d = s.GetSPDataTable(parm.sp, parm.Extra, list.ToArray());
                string ret = JsonConvert.SerializeObject(d, Formatting.Indented);
                byte[] b = System.Text.ASCIIEncoding.ASCII.GetBytes(ret);
                tb.TableData = b;
                return tb;
            }
            catch(Exception ex)
            {
                throw ex;
            }
        }
    }
}
