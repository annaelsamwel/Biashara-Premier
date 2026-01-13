using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Models.General
{
    public class PeopleModel
    {
   
        public int PeopleID { get; set; }
        public string Surname { get; set; }
        public string OtherNames { get; set; }
        public int Company { get; set; }
        public string Phone { get; set; }
        public string Address { get; set; }
        public string Gender { get; set; }
        public string Email { get; set; }
        public string CompanyName { get; set; }
        public bool? isFieldSale { get; set; }
        public int CommisionClass { get; set; }
        public object Commision { get; set; }
    }

}