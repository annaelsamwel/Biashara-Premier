using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Models.Sales
{
    public class CreditTNX
    {
    }

    public class QuotationModel
    {
        public int ID { get; set; }
        public string Account_id { get; set; }
        public bool isCustomer { get; set; }
        public DateTime Date { get; set; }
        public DateTime? ValidityTo { get; set; }
        public int QuoteNo { get; set; }
        public string Description { get; set; }
        public string Status { get; set; }
    }
    public class OrderModel
    {
        public int ID { get; set; }
        public string Account_id { get; set; }
        public bool isCustomer { get; set; }
        public DateTime Date { get; set; }

        public int OrderNo { get; set; }
        public string Description { get; set; }
        public string Status { get; set; }
        public int? QuotationNo { get; set; }
    }
    public class QuotationDetailsModel
    {
        public string ID { get; set; }
        public int QuotationID { get; set; }
        public int ArticleID { get; set; }
        public float Quantity { get; set; }
        public float Cost { get; set; }
        public float Discount { get; set; }
        public string Code { get; set; }
        public string Description { get; set; }
        public float VAT { get; set; }
        public string UOM { get; set; }
    }

    public class SingleOrderDetailsModel
    {
        public string ID { get; set; }
        public int OrderID { get; set; }
        public int ArticleID { get; set; }
        public float Quantity { get; set; }
        public float Cost { get; set; }
        public float VAT { get; set; }
        public float Discount { get; set; }
        public string Code { get; set; }
        public string Description { get; set; }
    }


    public class InvoiceUserCenterModel
    {
        public int ID { get; set; }
        public string Account_id { get; set; }
        public DateTime Date { get; set; }
        public int InvoiceNo { get; set; }
        public int UserID { get; set; }
        public string Status { get; set; }
        public int OrderNo { get; set; }
        public string Comment { get; set; }
        public int CenterID { get; set; }
        public int MainiID { get; set; }
        public string Signature { get; set; }
        public float Cost { get; set; }
        public string Customer { get; set; }
    }


}