using Biashara_Premier.Models.General;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services.General
{
    public class TaxService
    {
        public List<TaxModel> GetTaxes()
        {
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();


            p.sp = "uspGetAllTax";
            var o = s.LoadDataAsync(p);
            var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<TaxModel>>(o);
            return C;

        }


       
        public void SaveTax(int TaxID, string Tax, float Rate, string Description, int EFDCategory)
        {
            try
            {

               

                DataSource s = new DataSource();
                Parameter p = new Parameter();
                List<ParamValue> values = new List<ParamValue>();
                values.Add(new ParamValue { Value = Tax.ToString() });           
                values.Add(new ParamValue { Value = Rate.ToString() });
                values.Add(new ParamValue { Value = Description.ToString() });
                values.Add(new ParamValue { Value = EFDCategory.ToString() });
                values.Add(new ParamValue { Value = TaxID.ToString() });
                p.Keys = values;


                p.sp = "uspSaveTax";
                var o = s.LoadDataAsync(p);
            }
            catch { }
        }
    }
}