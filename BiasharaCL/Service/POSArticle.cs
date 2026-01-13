using System;
using System.Collections.Generic;
using System.Text;

namespace BiasharaCL.Service
{
    public class POSArticle
    {
        public int ID { get; set; }
        public string Code { get; set; }
        public string Description { get; set; }
        public double Qty { get; set; }
        public double Price { get; set; }
        public double SalePrice { get; set; }
        public double Total { get; set; }
        public double TaxRate { get; set; }
        public int TaxCategory { get; set; }
        public int DiscountCategory { get; set; }
        public double Discount { get; set; }
        public Guid tnxTempID { get; set; }
        public Guid GuidValue { get; set; }
        public string Comment { get; set; }
        public double QtyOrdered { get; set; }
        public int EFD { get; set; }


    }

    public class ReceiptModel
    {
        public string ReceiptNo { get; set; }
        public string MemberInfor { get; set; }
        public string CompanyName { get; set; }
        public string TIN { get; set; }
        public string UserName { get; set; }
        public string VRN { get; set; }
        public string Address { get; set; }
        public string PhysicalAddress { get; set; }
        public string Phone { get; set; }
        public string Web { get; set; }
        public string Email { get; set; }
        public bool Financial { get; set; }
        public bool PrintComment { get; set; }
        public string Currency { get; set; }
        public string Title { get; set; }
        public bool hasVRN { get; set; }
        public string City { get; set; }
        public string Country { get; set; }
        public double Cost { get; set; }
        public string PrinterName { get; set; }
        public string Footer { get; set; }
        public bool isReceipt { get; set; }
        public List<POSArticle> DataTable { get; set; }




    }
}
