using System;
using System.Collections.Generic;
using System.Net;
using System.Text;
using System.Windows.Forms;
using System.Data;
using Newtonsoft.Json;
using Microsoft.VisualBasic;
namespace BiasharaCL.Service
{
   public class ReguestListener
    {
        public void ProcessRequest(HttpListenerRequest request)
        {
            
               string command =request.Url.PathAndQuery.Replace("/", "");
            if(command.ToLower() == "orderprinting")
            {
                using (System.IO.Stream body = request.InputStream) // here we have data
                {
                    using (System.IO.StreamReader reader = new System.IO.StreamReader(body, request.ContentEncoding))
                    {
                        string data = reader.ReadToEnd();
                        var co = JsonConvert.DeserializeObject<ReceiptModel>(data);
                        string json = JsonConvert.SerializeObject(co.DataTable);
                        DataTable dt = (DataTable)JsonConvert.DeserializeObject(json, (typeof(DataTable)));
                        ReceiptX.SlipPaymentPrinter receipt = new ReceiptX.SlipPaymentPrinter();
                        receipt.ReceiptNo = co.ReceiptNo;
                        receipt.DataTable = dt;
                        receipt.Cost = co.Cost;
                        receipt.Address = co.Address;
                        receipt.City = co.City;
                        receipt.CompanyName = co.CompanyName;
                        receipt.Country = co.Country;
                        receipt.Email = co.Email;
                        receipt.Financial = true;
                        receipt.hasVRN = co.hasVRN;
                        receipt.Phone = co.Phone;
                        receipt.PhysicalAddress = co.PhysicalAddress;
                        receipt.TIN = co.TIN;
                        receipt.VRN = co.VRN;
                        receipt.Web = co.Web;
                        receipt.UserName = co.UserName;
                        receipt.Footer = co.Footer;
                        receipt.Title = co.Title;
                        receipt.isReceipt = co.isReceipt;
                        receipt.Currency = co.Currency;
                        receipt.Print();

                    }
                }
              
            }
            
        }
    }
}
