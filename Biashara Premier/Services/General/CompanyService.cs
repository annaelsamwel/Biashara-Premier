using Biashara_Premier.Models.General;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services.General
{
    public class CompanyService
    {
        public List<CompanyInfoModel> GetCompanyInfo()
        {
          
            DataSource s = new DataSource();
            Parameter p = new Parameter();
            p.sp = "uspGetCompanyInfo";
            List<ParamValue> values = new List<ParamValue>();

            p.Keys = values;
            var o = s.LoadDataAsync(p);
            var Ar = Newtonsoft.Json.JsonConvert.DeserializeObject<List<CompanyInfoModel>>(o);
            if (Ar.Count > 0)
            {
               
                ImageManagerService image = new ImageManagerService();
                CompanyProfile profile = new CompanyProfile();
                var l = image.GetImageByID(profile.CompanyLogoID);
                if (l.Count > 0)
                {
                    if (l[0].ImageValue != null)
                    {

                        Ar[0].Logo = l[0].ImageValue;
                    }


                }
            }
            return Ar;
        }
        public List<CompanyModel> GetCompanies()
        {

            DataSource s = new DataSource();
            Parameter p = new Parameter();
            p.sp = "uspGetCompany";
            List<ParamValue> values = new List<ParamValue>();

            p.Keys = values;
            var o = s.LoadDataAsync(p);
            var Ar = Newtonsoft.Json.JsonConvert.DeserializeObject<List<CompanyModel>>(o);
            return Ar;
        }

        
        public void SaveCompany(int CompanyID, string CompanyName, string Address, string PhysicalLoacation, string Phone, string Email, string Web
            , string City, string Country, string TIN, string VRN)
        {
           



             try
            {
                if (Email == null) Email = "";
                if (Web == null) Web = "";

                DataSource s = new DataSource();
                Parameter p = new Parameter();
                List<ParamValue> values = new List<ParamValue>();
                values.Add(new ParamValue { Value = CompanyName.ToString() });
                values.Add(new ParamValue { Value = Address.ToString() });
                values.Add(new ParamValue { Value = PhysicalLoacation.ToString() });
                values.Add(new ParamValue { Value = Phone.ToString() });
                values.Add(new ParamValue { Value = Email.ToString() });
                values.Add(new ParamValue { Value = Web.ToString() });
                values.Add(new ParamValue { Value = City.ToString() });
                values.Add(new ParamValue { Value = Country.ToString() });
                values.Add(new ParamValue { Value = CompanyID.ToString() });
                values.Add(new ParamValue { Value = (TIN == null ? "" : TIN).ToString() });
                values.Add(new ParamValue { Value = (VRN ==null? "" : VRN).ToString() });
                p.Keys = values;


                p.sp = "uspInsCompany";
                var o = s.LoadDataAsync(p);
            }
            catch { }
        }
    }
}