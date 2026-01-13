using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Models.Inventory
{
    public class StockArticleModel
    {

    
        public string Code { get; set; }
        public int ID { get; set; }
        public string Description { get; set; }
        public double Available { get; set; }
        public double Quantity { get; set; }
        public double Cost { get; set; }
        public double Price { get; set; }
        public double Discount { get; set; }
        public double TaxRate { get; set; }
        public DateTime ExpiryDate { get; set; }
        public double Total { get; set; }
        public string BatchNumber { get; set; }


    }
}