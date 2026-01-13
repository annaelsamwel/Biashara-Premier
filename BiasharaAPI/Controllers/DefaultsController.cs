using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using BiasharaAPI.Model.General;

namespace BiasharaAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class DefaultsController : ControllerBase
    {
        [HttpGet]
        [Route("/bp/Defaults/List")]
        public string List()
        {

            Data.SQLSERVER s = new Data.SQLSERVER();
            var d = s.GetSPDataTable("uspGetDefaults",0);
            string ret = Newtonsoft.Json.JsonConvert.SerializeObject(d);
           
            return ret;
        }
    }
}
