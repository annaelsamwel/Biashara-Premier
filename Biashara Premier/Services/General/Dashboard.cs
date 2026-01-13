using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services.General
{


   
    public class AccountTNxModel
    {
        public string AccountNO { get; set; }
        public float? DR { get; set; }
        public float? CR { get; set; }
        public string AccountName { get; set; }
    }

    public class MonthlySaleModel
    {
        public string Month { get; set; }
        public double Amount { get; set; }
    }
    public class Dashboard
    {
        public List<AccountTNxModel> GetAccountTNXSelectedtMoth(DateTime date, int userID)
        {
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = date.ToString() });
            values.Add(new ParamValue { Value = userID.ToString() });
            p.Keys = values;
            p.sp = "uspGetAccountTNXSelectedtMoth";
            var o = s.LoadDataAsync(p);
            var r = Newtonsoft.Json.JsonConvert.DeserializeObject<List<AccountTNxModel>>(o);
            return r;
        }
        public List<MonthlySaleModel> GetMonthlySales()
        {
            List<MonthlySaleModel> ret = new List<MonthlySaleModel>();
            ret.Add(new MonthlySaleModel { Amount = 1000000, Month = "July" });
            ret.Add(new MonthlySaleModel { Amount = 6000000, Month = "Augost" });
            ret.Add(new MonthlySaleModel { Amount = 600000, Month = "September" });
            ret.Add(new MonthlySaleModel { Amount = 1600000, Month = "October" });
            ret.Add(new MonthlySaleModel { Amount = 10900000, Month = "November" });
            ret.Add(new MonthlySaleModel { Amount = 30000000, Month = "December" });
            ret.Add(new MonthlySaleModel { Amount = 600000, Month = "January" });
            ret.Add(new MonthlySaleModel { Amount = 190000, Month = "February" });
            ret.Add(new MonthlySaleModel { Amount = 120000, Month = "March" });
            ret.Add(new MonthlySaleModel { Amount = 130000, Month = "April" });
            ret.Add(new MonthlySaleModel { Amount = 1000000, Month = "May" });
            ret.Add(new MonthlySaleModel { Amount = 700000, Month = "June" });
            return ret;
        }
    }
}