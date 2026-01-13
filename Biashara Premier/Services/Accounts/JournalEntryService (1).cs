using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services.Accounts
{
    
    public class JournalEntryService
    {
        public class JournalEntryModelD
        {
            public string AccounNo { get; set; }
            public string AccountNo { get; set; }
            public double Amount { get; set; }
        }
        public void DeleteTemp(JournalEntryModelD D)
        {
            var lst = GetDestAccount();
            var L = lst.FindLast(x => x.AccounNo == D.AccounNo);
            lst.Remove(L);
            HttpContext.Current.Session["JournalEntryD"] = lst;
        }
        public void SaveTemp(JournalEntryModelD D)
        {
           var lst = GetDestAccount();
            D.AccountNo = D.AccounNo;
            var L = lst.FindLast(x => x.AccounNo == D.AccounNo);
            if (L == null)
            {
                lst.Add(D);
            }
            else
            {
                L.Amount = D.Amount;
            }

            HttpContext.Current.Session["JournalEntryD"] = lst;
        }
        public List<JournalEntryModelD> GetDestAccount()
        {
            List<JournalEntryModelD> lst = new List<JournalEntryModelD>();
            if(HttpContext.Current.Session["JournalEntryD"]== null)
            {
                HttpContext.Current.Session["JournalEntryD"] = lst;
            }
            else
            {
                lst = (List<JournalEntryModelD>)HttpContext.Current.Session["JournalEntryD"];
            }

            return lst;
        }
    }
}