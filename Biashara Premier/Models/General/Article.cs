using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Models.General
{
    public class Article
    {

        public int ID { get; set; }
        public string Code { get; set; }
        public string Category { get; set; }
        public string Description { get; set; }
        public float? Cost { get; set; }
        public float? Price { get; set; }
        public float? SalePrice { get; set; }
        public string UOM { get; set; }
        public string BOM { get; set; }
        public string Tax { get; set; }
        public string Group { get; set; }
        public int? TaxCategory { get; set; }
        public int? ArticleGroup { get; set; }
        public int? CurrencyID { get; set; }
        public string Currency { get; set; }
        public bool? Disabled { get; set; }
        public int? UOMID { get; set; }
        public int? CategoryID { get; set; }
        public int? BOMID { get; set; }
        public bool? CheckStock { get; set; }
        public int? AddigStock { get; set; }
        public int? IssueingStock { get; set; }
        public float? MinQuantity { get; set; }
        public string SaleAccount { get; set; }
        public string CostAccount { get; set; }
        public string StockAccount { get; set; }
        public string SaleAC { get; set; }
        public string CostAC { get; set; }
        public string StockAC { get; set; }
        public bool? HasEmpty { get; set; }
        public int? SubCategory { get; set; }
    }
    public class AlternativeCodeModel
    {
        public int ParentID { get; set; }
        public int ChildID { get; set; }
        public float Quantity { get; set; }
 
    }
}