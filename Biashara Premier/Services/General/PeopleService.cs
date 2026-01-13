using Biashara_Premier.Models.General;
using Biashara_Premier.Utility;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services.General
{
    public class PeopleService
    {


        public class PeopleWithCompanyModel
        {
            public int PeopleID { get; set; }
            public string FullName { get; set; }
            public int Company { get; set; }
            public string Phone { get; set; }
            public string Address { get; set; }
            public string Gender { get; set; }
            public string Email { get; set; }
            public string CompanyName { get; set; }
            public bool isFieldSale { get; set; }
            public int CommisionClass { get; set; }
        }

        public List<PeopleModel> GetPeople()
        {

            DataSource s = new DataSource();
            Parameter p = new Parameter();
            p.sp = "uspGetPeople";
            List<ParamValue> values = new List<ParamValue>();

            p.Keys = values;
            var o = s.LoadDataAsync(p);
            var Ar = Newtonsoft.Json.JsonConvert.DeserializeObject<List<PeopleModel>>(o);
            return Ar;
        }
        public List<PeopleWithCompanyModel> GetPeopleCurrentCompany()
        {
            CompanyProfile profile = new CompanyProfile();
            return GetPeopleByCompanyID(profile.CompanyID);
        }

        public List<PeopleWithCompanyModel> GetPeopleByCompanyID(int CompanyID)
        {


            DataManager Man = new DataManager();
            var o = Man.GetSPDataTable("uspGetPeopleByCompany", CompanyID);
            
            var Ar = Newtonsoft.Json.JsonConvert.DeserializeObject<List<PeopleWithCompanyModel>>(o);
            return Ar;
        }

        public void SavePeople(int PeopleID, string Surname, string OtherNames, int Company, string Phone, string Address, string Gender, string Email, bool isFieldSale, int CommisionClass)
        {
            try
            {

                if (Email == null) Email = "";
                DataSource s = new DataSource();
                Parameter p = new Parameter();
                List<ParamValue> values = new List<ParamValue>();
                values.Add(new ParamValue { Value = Surname.ToString() });
                values.Add(new ParamValue { Value = OtherNames.ToString() });
                values.Add(new ParamValue { Value = Company.ToString() });
                values.Add(new ParamValue { Value = Phone.ToString() });
                values.Add(new ParamValue { Value = Address.ToString() });
                values.Add(new ParamValue { Value = Gender.ToString() });
                values.Add(new ParamValue { Value = Email.ToString() });
                values.Add(new ParamValue { Value = PeopleID.ToString() });
                values.Add(new ParamValue { Value = s.BoolToInt(isFieldSale).ToString() });
                values.Add(new ParamValue { Value = CommisionClass.ToString() });

                p.Keys = values;


                p.sp = "uspInsPeople";
                var o = s.LoadDataAsync(p);
            }
            catch { }
        }
    }
}