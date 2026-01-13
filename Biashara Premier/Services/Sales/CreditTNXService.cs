using Biashara_Premier.Models.Sales;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services.Sales
{
    public class CreditTNXService
    {
        public List<QuotationModel> GetQuotation(string Type, int CenterID )
        {
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = Type });
            values.Add(new ParamValue { Value = CenterID.ToString() });
            p.Keys = values;
            p.sp = "uspGetQuotation";
            var o = s.LoadDataAsync(p);
            var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<QuotationModel>>(o);

            return C;
        }
        public List<OrderModel> GetOrder(string Type, int CenterID)
        {
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = Type });
            values.Add(new ParamValue { Value = CenterID.ToString() });
            p.Keys = values;
            p.sp = "uspGetCrediOrder";
            var o = s.LoadDataAsync(p);
            var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<OrderModel>>(o);

            return C;
        }
        public List<QuotationModel> GetQuotationByID(int ID)
        {
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = ID.ToString() });
            p.Keys = values;
            p.sp = "uspGetQuotationByID";
            var o = s.LoadDataAsync(p);
            var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<QuotationModel>>(o);

            return C;
        }

        public List<QuotationDetailsModel> GetQuotationDetailsByID(int ID)
        {
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = ID.ToString() });
            p.Keys = values;
            p.sp = "uspGetQuotationDetailsByID";
            var o = s.LoadDataAsync(p);
            var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<QuotationDetailsModel>>(o);

            return C;
        }
        public List<SingleOrderDetailsModel> GetOrderDetailsByID(int ID)
        {

            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = ID.ToString() });
            p.Keys = values;
            p.sp = "uspGetCreditOrderDetailByOrderID";
            var o = s.LoadDataAsync(p);
            var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<SingleOrderDetailsModel>>(o);
            return C;
        }
        public List<InvoiceUserCenterModel> GetInvoiceUserCenter(int isCustomer)
        {
            if (HttpContext.Current.Session["UserID"]==null) return new List<InvoiceUserCenterModel>();
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = HttpContext.Current.Session["UserID"].ToString() });
            values.Add(new ParamValue { Value = isCustomer.ToString() });
            p.Keys = values;
            p.sp = "uspGetInvoiceUserCenter";
            var o = s.LoadDataAsync(p);
            var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<InvoiceUserCenterModel>>(o);
           
            return C;
        }
        public List<InvoiceUserCenterModel> GetInvoiceByID(int ID)
        {
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = ID.ToString() });
            p.Keys = values;
            p.sp = "uspGetSingleInvoice";
            var o = s.LoadDataAsync(p);
            var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<InvoiceUserCenterModel>>(o);
            return C;
        }

        public List<QuotationDetailsModel> GetInvoiceDetailsByID(int ID)
        {
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = ID.ToString() });
            p.Keys = values;
            p.sp = "uspGetInvoiceDetailsByID";
            var o = s.LoadDataAsync(p);
            var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<QuotationDetailsModel>>(o);
            return C;
        }
    }
}