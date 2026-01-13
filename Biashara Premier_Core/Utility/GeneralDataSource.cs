using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Biashara_Premier.Models.General;
namespace Biashara.Premier.Utility
{

    public class Attribute
    {
        public int attrId { get; set; }
        public int AttrTypeId { get; set; }
        public string AttrDescription { get; set; }
        public bool AttrIsBlocked { get; set; }
        public bool AttrIsSystem { get; set; }
        public object AttrCode { get; set; }
    }

    public class GeneralDataSource
    {
        public List<Attribute> getAttributes(int ID)
        {

            Service.DataSource s = new Service.DataSource();
            Service.Parameter p = new Service.Parameter();
            p.sp = "uspGetAttribute";
            List<Service.ParamValue> values = new List<Service.ParamValue>();
            values.Add(new Service.ParamValue { Value = ID.ToString() });
            p.Keys = values;
            var o = s.LoadDataAsync(p);
             var Ar = Newtonsoft.Json.JsonConvert.DeserializeObject<List<Attribute>>(o);
            return Ar;
        }
        public List<Article> GetArticles()
        {
            Service.DataSource s = new Service.DataSource();
            Service.Parameter p = new Service.Parameter();
            GeneralDataSource source = new GeneralDataSource();

            p.sp = "uspGetAllArticles";
            var o = s.LoadDataAsync(p);
            var Articles = Newtonsoft.Json.JsonConvert.DeserializeObject<List<Article>>(o);
            return Articles;

        }
    }
}
