using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;

namespace BiasharaAPI.Controllers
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
    [Route("api/[controller]")]
    [ApiController]
    public class VTCoreController : ControllerBase
    {
        [HttpPost]
        [Route("/bp/data")]
        public Table DataTable(Parameter parm)
        {

          
            List<object> list = new List<object>();
           if(parm.Keys != null)
            {
                foreach (ParamValue v in parm.Keys)
                {
                    list.Add(v.Value);
                }
            }
            Table tb = new Table();
            Data.SQLSERVER s = new Data.SQLSERVER();
            var d = s.GetSPDataTable(parm.sp,parm.Extra, list.ToArray());
            string ret = JsonConvert.SerializeObject(d, Formatting.Indented);
            byte[] b = System.Text.ASCIIEncoding.ASCII.GetBytes(ret);
            tb.TableData = b;
            return tb;
        }
    }
}
