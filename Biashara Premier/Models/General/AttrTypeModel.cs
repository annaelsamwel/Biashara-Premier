using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Models.General
{
    public class AttrTypeModel
    {
   
        public int AttrTypeId { get; set; }
        public string AttrTypeDescription { get; set; }
        public bool? AttrTypeHasCode { get; set; }
        public bool isBlocked { get; set; }
        public bool isSystem { get; set; }
    }

}