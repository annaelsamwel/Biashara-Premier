using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services.General
{
    public class CurrencyService
    {
        public List<CurrencyModel> GetCurrencys()
        {
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();


            p.sp = "uspAllGetCurrency";
            var o = s.LoadDataAsync(p);
            var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<CurrencyModel>>(o);
            return C;

        }
       
        public void SaveCurrency(int CurrencyID, string Currency, string Description, bool? Local, float Rate)
        {
            try
            {

               
                DataSource s = new DataSource();
                Parameter p = new Parameter();
                List<ParamValue> values = new List<ParamValue>();
                values.Add(new ParamValue { Value = Currency.ToString() });
                values.Add(new ParamValue { Value = Description.ToString() });

                values.Add(new ParamValue { Value = s.BoolToInt(Local).ToString() });
                values.Add(new ParamValue { Value = Rate.ToString() });
                values.Add(new ParamValue { Value = CurrencyID.ToString() });
                
                p.Keys = values;


                p.sp = "uspSaveCurrency";
                var o = s.LoadDataAsync(p);
            }
            catch { }
        }
    }
}