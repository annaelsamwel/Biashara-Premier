using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;

namespace BiasharaAPINet.Controllers
{
 
    public class DefaultsController : ApiController
    {
        [HttpGet]
        [Route("bp/Defaults/List")]
        public string List()
        {

            Data.SQLSERVER s = new Data.SQLSERVER();
            var d = s.GetSPDataTable("uspGetDefaults", 0);
            string ret = Newtonsoft.Json.JsonConvert.SerializeObject(d);

            return ret;
        }
    }
}
