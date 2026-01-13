using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Models.Inventory
{
    public class InventoryLevelModel
    {
   
  
        public string Code { get; set; }
        public string Group { get; set; }
        public string Description { get; set; }
        public float Quantity { get; set; }
        public string UOM { get; set; }
        public string StockLocation { get; set; }
        public string Loc { get; set; }
    }

}