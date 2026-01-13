using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Models.General
{
    public class TaxModel
    {
   
        public int TaxID { get; set; }
        public string Tax { get; set; }
        public float Rate { get; set; }
        public string Description { get; set; }
        public int EFDCategory { get; set; }
    }

}