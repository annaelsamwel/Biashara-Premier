using Biashara_Premier.Models.General;
using DevExpress.DataAccess;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services.General
{
    public class AttributeService 
    {
        public List<AttrTypeModel> GetAttrTypes()
        {
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();


            p.sp = "uspGetAttrType";
            var o = s.LoadDataAsync(p);
            var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<AttrTypeModel>>(o);
            return C;

        }
        public List<Attribute> GetAttributes(int AttrTypeId)
        {

            DataSource s = new DataSource();
            Parameter p = new Parameter();
            p.sp = "uspGetAttribute";
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = AttrTypeId.ToString() });
            p.Keys = values;
            var o = s.LoadDataAsync(p);
            var Ar = Newtonsoft.Json.JsonConvert.DeserializeObject<List<Attribute>>(o);
            return Ar;
        }
        public void SaveAttribute(int AttrTypeId, string AttrDescription, bool AttrIsBlocked, bool AttrIsSystem, string AttrCode, int attrId)
        {

            try
            {
                if (HttpContext.Current.Session["AttributeType"] == null) return;


                DataSource s = new DataSource();
                Parameter p = new Parameter();
                List<ParamValue> values = new List<ParamValue>();
                values.Add(new ParamValue { Value = HttpContext.Current.Session["AttributeType"].ToString() });
                values.Add(new ParamValue { Value = AttrDescription.ToString() });
                values.Add(new ParamValue { Value = s.BoolToInt(AttrIsBlocked).ToString() });
                values.Add(new ParamValue { Value = s.BoolToInt(AttrIsSystem).ToString() });
                values.Add(new ParamValue { Value = (AttrCode==null? "": AttrCode.ToString()) });
                values.Add(new ParamValue { Value = attrId.ToString() });
                p.Keys = values;


                p.sp = "uspinsAttr";
                var o = s.LoadDataAsync(p);
            }
            catch { }

        }
       
    }
}