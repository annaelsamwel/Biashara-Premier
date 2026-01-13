using Biashara_Premier.Models.Sales;
using Biashara_Premier.Sales;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services.Sales
{
    public class POSService
    {
        public List<AttrMap> GetButtonMapping()
        {
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = 1.ToString() });
            p.Keys = values;
            p.sp = "uspGetAttrMapping";
            var o = s.LoadDataAsync(p);
            var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<AttrMap>>(o);

            return C;
        }
        public void SaveButtonMappping(int attrId, string Description)
        {

            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = attrId.ToString() });
            values.Add(new ParamValue { Value = 0.ToString() });
            values.Add(new ParamValue { Value = 1.ToString() });
            values.Add(new ParamValue { Value = Description.ToString() });
            values.Add(new ParamValue { Value = 0.ToString() });
            p.Keys = values;
            p.sp = "uspSaveMapping";
            var o = s.LoadDataAsync(p);
            
        }
        public List<POSCurrentArticle> GetPOSArticle()
        {
            List<POSCurrentArticle> lst; 
            if ( HttpContext.Current.Session["POSArticles"]== null)
            {
                lst = new List<POSCurrentArticle>();
                HttpContext.Current.Session["POSArticles"] = lst;

            }
            else
            {
                lst = (List<POSCurrentArticle>)HttpContext.Current.Session["POSArticles"];
            }
            return lst;
        }
        public List<Till> GetOpenTills()
        {
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = HttpContext.Current.Session["UserID"].ToString() });
            p.Keys = values;
            p.sp = "uspGetOpenTillByUser";
            var o = s.LoadDataAsync(p);
            var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<Till>>(o);

            return C;
        }

    }
}