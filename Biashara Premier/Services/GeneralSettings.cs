using Biashara_Premier.Models.General;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services
{


   
    public class DefaultModel
    {
        public int DefaultID { get; set; }
        public string DefaultName { get; set; }
        public int DefInt { get; set; }
        public bool? DefBit { get; set; }
        public object DefFloat { get; set; }
        public DateTime? DefDate { get; set; }
        public string DefNvarchar { get; set; }
        public object DefImageID { get; set; }
    }

    public class Attribute
    {
        public int attrId { get; set; }
        public int AttrTypeId { get; set; }
        public string AttrDescription { get; set; }
        public bool? AttrIsBlocked { get; set; }
        public bool? AttrIsSystem { get; set; }
        public string AttrCode { get; set; }
    }
    public class GenderModel
    {
        public string Gender { get; set; }
    }
    public class CurrencyModel
    {
        public int CurrencyID { get; set; }
        public string Currency { get; set; }
        public string Description { get; set; }
        public bool? isLocal { get; set; }
        public float? Rate { get; set; }

    }
    public class AccountModel
    {
        public string AccountNo { get; set; }
        public string AccountName { get; set; }
        public int HeaderID { get; set; }


    }


    public class GeneralSettings
    {
        public List<GenderModel> GetGenders()
        {
            List<GenderModel> genders = new List<GenderModel>();
            genders.Add(new GenderModel { Gender = "Male" });
            genders.Add(new GenderModel { Gender = "Female" });

            return genders;
        }
        public List<Attribute> GetAttributes(int ID)
        {

            DataSource s = new DataSource();
            Parameter p = new Parameter();
            p.sp = "uspGetAttribute";
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = ID.ToString() });
            p.Keys = values;
            var o = s.LoadDataAsync(p);
            var Ar = Newtonsoft.Json.JsonConvert.DeserializeObject<List<Attribute>>(o);
            return Ar;
        }

        public List<DefaultModel> GetDefauls()
        {

            DataSource s = new DataSource();
            Parameter p = new Parameter();
            p.sp = "uspGetDefaults";
            List<ParamValue> values = new List<ParamValue>();

            p.Keys = values;
            var o = s.LoadDataAsync(p);
            var Ar = Newtonsoft.Json.JsonConvert.DeserializeObject<List<DefaultModel>>(o);
            return Ar;
        }
        public List<CurrencyModel> GetCurrency()
        {

            DataSource s = new DataSource();
            Parameter p = new Parameter();
            p.sp = "uspAllGetCurrency";
            List<ParamValue> values = new List<ParamValue>();

            p.Keys = values;
            var o = s.LoadDataAsync(p);
            var Ar = Newtonsoft.Json.JsonConvert.DeserializeObject<List<CurrencyModel>>(o);
            return Ar;
        }
        public List<AccountModel> GetAcountByHeader(int ID)
        {

            DataSource s = new DataSource();
            Parameter p = new Parameter();
            p.sp = "AspGetAccByHeader";
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = ID.ToString() });
            p.Keys = values;
            var o = s.LoadDataAsync(p);
            var Ar = Newtonsoft.Json.JsonConvert.DeserializeObject<List<AccountModel>>(o);
            return Ar;
        }
        public List<Article> GetArticles()
        {
            DataSource s = new DataSource();
            Parameter p = new Parameter();


            p.sp = "uspGetAllArticles";
            var o = s.LoadDataAsync(p);
            var Articles = Newtonsoft.Json.JsonConvert.DeserializeObject<List<Article>>(o);
            return Articles;

        }
    }
}