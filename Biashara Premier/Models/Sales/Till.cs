using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Models.Sales
{
    public class Till
    {
        public int ID {get; set;}
      public int UserID { get; set; }
     public DateTime StartDateTime { get; set; }
      public DateTime? EndDateTime { get; set; }
      public int? Closed { get; set; }
    }
}