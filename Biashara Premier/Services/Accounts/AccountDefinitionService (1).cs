using Microsoft.Ajax.Utilities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services.Accounts
{
    public class AccountDefinitionService
    {



        public class AcoDefModel
        {
            public string AccountNo { get; set; }
            public int HeaderID { get; set; }
            public string AccountName { get; set; }
            public string Description { get; set; }
            public bool isDeleted { get; set; }
            public int CreatedBy { get; set; }
            public DateTime DateCreated { get; set; }
            public bool isOneSided { get; set; }
            public bool? isForeign { get; set; }
            public int CurrencyID { get; set; }
            public float OpenBalance { get; set; }
            public string Currency { get; set; }
            public bool StockAdjastment { get; set; }
            public bool? isHeader { get; set; }
            public int? HeaderLevel { get; set; }
            public string HeaderAccountNo { get; set; }
        }

     
        public class AnAccountHeaderModerl
        {
            public int HeaderID { get; set; }
            public int HeaderParentID { get; set; }
            public string HeaderName { get; set; }
            public int BalanceSheetID { get; set; }
            public int AssetID { get; set; }
            public int Normal { get; set; }
            public string ID { get; set; }
        }

        public List<AcoDefModel> GetAccounts()
        {
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();


            p.sp = "AspGetAccounts";
            var o = s.LoadDataAsync(p);
            var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<AcoDefModel>>(o);
           
            return C;
        }
        public List<AcoDefModel> GetAccountsByHeaderID(int Header)
        {
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();


            p.sp = "AspGetAccounts";
            var o = s.LoadDataAsync(p);
            var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<AcoDefModel>>(o);
            var Ret = C.FindAll(X => X.HeaderID == Header);
            return Ret;
        }
        public List<AnAccountHeaderModerl> GetAnAccountHeader(int mode)
        {
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();


            p.sp = "AspGetACHeader";
            var o = s.LoadDataAsync(p);
           var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<AnAccountHeaderModerl>>(o);
            var Ret = new List<AnAccountHeaderModerl>();
            switch (mode)
            {
                case 0:
                    Ret = C.FindAll(x => x.BalanceSheetID == 1 && x.AssetID > 1);
                    break;
                case 1:
                    Ret = C.FindAll(x => x.BalanceSheetID == 1 && x.AssetID == 1);
                    break;
                case 2:
                    Ret = C.FindAll(x => x.BalanceSheetID == 2 );
                    break;
                case 3:
                    Ret = C.FindAll(x => x.BalanceSheetID == 3);
                    break;
                case 4:
                    Ret = C.FindAll(x => x.BalanceSheetID == 0);
                    break;
            }
            return Ret;
        }
        public List<AcoDefModel> GetAccountHeaders(int ID)
        {
            List<AcoDefModel> AcH = new List<AcoDefModel>();

            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();


            p.sp = "uspGetAccountHeaders";
            var o = s.LoadDataAsync(p);
            var C = Newtonsoft.Json.JsonConvert.DeserializeObject<List<AcoDefModel>>(o);

            AcH = C.FindAll(X => X.HeaderID == ID);

            return AcH;
        }
        public void SaveAccount(AcoDefModel acc)       
        {
            var Ses = HttpContext.Current.Session;
            Services.DataSource s = new Services.DataSource();
            Services.Parameter p = new Services.Parameter();
            List<ParamValue> v = new List<ParamValue>();
            v.Add(new ParamValue { Value = acc.AccountNo });
            v.Add(new ParamValue { Value = Ses["header"].ToString()});
            v.Add(new ParamValue { Value = acc.AccountName });
            v.Add(new ParamValue { Value = Ses["UserID"].ToString() });
            v.Add(new ParamValue { Value = Ses["CurrentDate"].ToString() });
            v.Add(new ParamValue { Value = acc.Description });
            v.Add(new ParamValue { Value = Ses["IncomeStatement"].ToString() });
            v.Add(new ParamValue { Value = 0.ToString() });
            v.Add(new ParamValue { Value = acc.CurrencyID.ToString() });
            v.Add(new ParamValue { Value = Ses["UserID"].ToString() });
            v.Add(new ParamValue { Value = 0.ToString() });
            v.Add(new ParamValue { Value = (acc.StockAdjastment==true ? 1:0).ToString() });
            v.Add(new ParamValue { Value = (acc.isDeleted == true ? 1 : 0).ToString() });
            v.Add(new ParamValue { Value = 0.ToString() });
            v.Add(new ParamValue { Value = 0.ToString() });
            v.Add(new ParamValue { Value = acc.HeaderAccountNo==null ? "": acc.HeaderAccountNo.ToString() });
            // ALTER PROC[dbo].[uspInsAccount]
            // (@AccountNo nvarchar(15)
            //,@HeaderID int
            //, @AccountName nvarchar(50)
            //,@CreatedBy int
            //, @DateCreated datetime
            //,@Description nvarchar(50)
            //,@isOneSided bit
            //, @RefID nvarchar(20)

            //,@Currency int
            //, @UserID int

            // , @OpenBalance float, @StockAdjastment bit,@isDeleted bit, @isHeader bit, @HeaderLevel int, @HeaderAccountNo nvarchar(15))
            p.Keys = v;
            p.sp = "uspInsAccount";
            var o = s.LoadDataAsync(p);
        }
    }
}