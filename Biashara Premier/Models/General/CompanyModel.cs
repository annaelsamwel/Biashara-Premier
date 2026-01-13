using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Models.General
{
    public class CompanyModel
    {
   
        public int CompanyID { get; set; }
        public string CompanyName { get; set; }
        public string Address { get; set; }
        public string PhysicalLoacation { get; set; }
        public string Phone { get; set; }
        public string Email { get; set; }
        public string Web { get; set; }
        public string City { get; set; }
        public string Country { get; set; }
        public string TIN { get; set; }
        public string VRN { get; set; }
    }
    public class CompanyInfoModel
    {

        public int CompanyID { get; set; }
        public string CompanyName { get; set; }
        public string Address { get; set; }
        public string PhysicalLoacation { get; set; }
        public string Phone { get; set; }
        public string Email { get; set; }
        public string Web { get; set; }
        public string City { get; set; }
        public string Country { get; set; }
        public string TIN { get; set; }
        public string VRN { get; set; }
        public byte[] Logo { get; set; }
    }
}