using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services.General
{


    public class SingleCustomerSupplier
    {


        public string Account_id { get; set; }
        public string Description { get; set; }
        public string ContactTitle { get; set; }
        public string FirstName { get; set; }
        public string LastName { get; set; }
        public int PaymentTerm { get; set; }
        public int Currency { get; set; }
        public float AmountLimit { get; set; }
        public bool Tax_exempted { get; set; }
        public bool blocked { get; set; }
        public bool IsSupplier { get; set; }
        public bool Iscustomer { get; set; }
        public float OpenBalance { get; set; }
        public int Group { get; set; }
        public int StockLocation { get; set; }
        public string InTransitLocation { get; set; }
        public string ReturnLocation { get; set; }
        public int PriceList { get; set; }
        public int CostCentreID { get; set; }
        public int ProjectCentreID { get; set; }
        public string CompanyName { get; set; }
        public int Company { get; set; }
        public string Address { get; set; }
        public string Phone { get; set; }
        public string Email { get; set; }
        public string Web { get; set; }
        public string City { get; set; }
        public string Country { get; set; }
        public string TIN { get; set; }
        public string VRN { get; set; }
    }

    public class CustomerSuplierModel
    {
        public string Account_id { get; set; }
        public string Description { get; set; }
        public int PaymentTerm { get; set; }
        public float AmountLimit { get; set; }
        public bool blocked { get; set; }
        public bool Iscustomer { get; set; }
        public float OpenBalance { get; set; }
        public int PriceList { get; set; }
        public int Company { get; set; }
        public bool Route { get; set; }
        public int FreelanceClass { get; set; }
        public object SourceLoc { get; set; }
        public bool isMember { get; set; }
        public int? PeopleID { get; set; }
    }

    public class CustomerSuplierService
    {
        public List<CustomerSuplierModel> GetCustomerSupliers(int isCustomer)
        {
            DataSource s = new DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = isCustomer.ToString() });

            p.Keys = values;


            p.sp = "uspGetCustomerSupplierByType";
            var o = s.LoadDataAsync(p);
            List<CustomerSuplierModel> ret = Newtonsoft.Json.JsonConvert.DeserializeObject<List<CustomerSuplierModel>>(o);
            return ret;
        }
        public void saveCustomerSupliier(string Account_id, string Description, int PaymentTerm, float AmountLimit, bool blocked
           , bool Iscustomer, int PriceList, int Company, int FreelanceClass, int isMember, int PeopleID)
        {

            DataSource s = new DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = Account_id.ToString() });
            values.Add(new ParamValue { Value = Description.ToString() });
            values.Add(new ParamValue { Value = PaymentTerm.ToString() });
            values.Add(new ParamValue { Value = AmountLimit.ToString() });
            values.Add(new ParamValue { Value = s.BoolToInt(blocked).ToString() });
            values.Add(new ParamValue { Value = s.BoolToInt(Iscustomer).ToString() });
            values.Add(new ParamValue { Value = PriceList.ToString() });
            values.Add(new ParamValue { Value = Company.ToString() });
            values.Add(new ParamValue { Value = FreelanceClass.ToString() });
            values.Add(new ParamValue { Value = isMember.ToString() });
            values.Add(new ParamValue { Value = PeopleID.ToString() });
            p.Keys = values;


            p.sp = "uspinsCustomerSupplierOnline";
            s.LoadDataAsync(p);


        }

        public List<SingleCustomerSupplier> GetCustomerSupplierByAccount(string Account)
        {
            DataSource s = new DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = Account });

            p.Keys = values;


            p.sp = "uspGetCustomerSupplierByID";
            var o = s.LoadDataAsync(p);
            var ret = Newtonsoft.Json.JsonConvert.DeserializeObject<List<SingleCustomerSupplier>>(o);

            return ret;
        }
    }
}