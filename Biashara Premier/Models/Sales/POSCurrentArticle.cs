using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Models.Sales
{
    public class POSCurrentArticle
    {
        public int ID {get; set;}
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
}