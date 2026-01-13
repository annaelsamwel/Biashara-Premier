using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Models.General
{
    public class CurrencyModel
    {
   
        public int CurrencyID { get; set; }
        public string Currency { get; set; }
        public string Description { get; set; }
        public bool? Local { get; set; }
        public float Rate { get; set; }
    }

}