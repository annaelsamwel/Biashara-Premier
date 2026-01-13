using Biashara_Premier.Services;
using Biashara_Premier.Services.General;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Models.General
{
    public class CompanyProfile
    {
        private List<DefaultModel> df;
        private List<CompanyModel> co;
        private DefaultsManager Man;
        public CompanyProfile()
        {
            DataSource s = new DataSource();
            Parameter p = new Parameter();


            p.sp = "uspGetDefaults";
            var o = s.LoadDataAsync(p);
            df = Newtonsoft.Json.JsonConvert.DeserializeObject<List<DefaultModel>>(o);


            p.sp = "uspGetCompany";
            var o1 = s.LoadDataAsync(p);
            co = Newtonsoft.Json.JsonConvert.DeserializeObject<List<CompanyModel>>(o1);
            Man = new DefaultsManager(df);

        }
      public int CompanyID
        {
        get
        {
            int ret = 0;
                try
                {
                    var m = Man.GetDefault(101);
                    if (m != null)
                    {
                        ret = m.DefInt;
                    }
                }
                catch { }
            return ret;
        }
         }
        public int CompanyLogoID
        {
            get
            {
                int ret = 0;
                try
                {
                    var m = Man.GetDefault(105);
                    if (m != null)
                    {
                        ret = m.DefInt;
                    }
                }
                catch { }
                return ret;
            }
        }
        public string CompanyName
        {
            get
            {
                string ret = "";
                CompanyModel model = co.Find(x => x.CompanyID == CompanyID);
                if(model != null)
                {
                    ret = model.CompanyName;
                }
                return ret;
            }
        }
        public string Addresss
        {
            get
            {
                string ret = "";
                CompanyModel model = co.Find(x => x.CompanyID == CompanyID);
                if (model != null)
                {
                    ret = model.Address;
                }
                return ret;
            }
        }
        public string Email
        {
            get
            {
                string ret = "";
                CompanyModel model = co.Find(x => x.CompanyID == CompanyID);
                if (model != null)
                {
                    ret = model.Email;
                }
                return ret;
            }
        }
        public string Web
        {
            get
            {
                string ret = "";
                CompanyModel model = co.Find(x => x.CompanyID == CompanyID);
                if (model != null)
                {
                    ret = model.Web;
                }
                return ret;
            }
        }
        public string PhysicalAddress
        {
            get
            {
                string ret = "";
                CompanyModel model = co.Find(x => x.CompanyID == CompanyID);
                if (model != null)
                {
                    ret = model.PhysicalLoacation;
                }
                return ret;
            }
        }
        public string City
        {
            get
            {
                string ret = "";
                CompanyModel model = co.Find(x => x.CompanyID == CompanyID);
                if (model != null)
                {
                    ret = model.City;
                }
                return ret;
            }
        }
        public string Country
        {
            get
            {
                string ret = "";
                CompanyModel model = co.Find(x => x.CompanyID == CompanyID);
                if (model != null)
                {
                    ret = model.Country;
                }
                return ret;
            }
        }
        public string Phone
        {
            get
            {
                string ret = "";
                CompanyModel model = co.Find(x => x.CompanyID == CompanyID);
                if (model != null)
                {
                    ret = model.Phone;
                }
                return ret;
            }
        }
        public string TIN
        {
            get
            {
                string ret = "";
                try
                {
                    var m = Man.GetDefault(114);
                    if (m != null)
                    {
                        ret = m.DefNvarchar;
                    }
                }
                catch { }
                return ret;
            }
        }
        public string VRN
        {
            get
            {
                string ret = "";
                try
                {
                    var m = Man.GetDefault(115);
                    if (m != null)
                    {
                        ret = m.DefNvarchar;
                    }
                }
                catch { }
                return ret;
            }
        }
        public bool HasVRN
        {
            get
            {
                bool ret = false;
                try
                {
                    var m = Man.GetDefault(116);
                    if (m != null)
                    {
                        ret = (bool)m.DefBit;
                    }
                }
                catch { }
                return ret;
            }
        }
        public string LocalCurrency
        {
            get
            {
                string ret = "";
                try
                {
                    CurrencyService s = new CurrencyService();
                    var V = s.GetCurrencys();
                    ret = V.Find(x => x.Rate == 1).Currency;

                }
                catch
                {

                }

                return ret;
            }

        }
    }
    
}