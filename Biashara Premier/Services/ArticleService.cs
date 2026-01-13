using Biashara_Premier.Models.General;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services
{





    public class ArticleService
    {

       
        public List<Article> GetArticles()
        {
            DataSource s = new DataSource();
            Parameter p = new Parameter();


            p.sp = "uspGetAllArticles";
            var o = s.LoadDataAsync(p);
            var Articles = Newtonsoft.Json.JsonConvert.DeserializeObject<List<Article>>(o);
            return Articles;

        }
        public List<Article> GetArticlesByBOM(int BOM)
        {
            DataSource s = new DataSource();
            Parameter p = new Parameter();
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = BOM.ToString() });


            p.Keys = values;
            p.sp = "uspGetArticleByBOM";
            var o = s.LoadDataAsync(p);
            var Articles = Newtonsoft.Json.JsonConvert.DeserializeObject<List<Article>>(o);
            return Articles;

        }
        public List<AlternativeCodeModel> GetAlternativeCodes()
        {
            DataSource s = new DataSource();
            Parameter p = new Parameter();


            p.sp = "uspGetAlternativeCode";
            var o = s.LoadDataAsync(p);
            var Articles = Newtonsoft.Json.JsonConvert.DeserializeObject<List<AlternativeCodeModel>>(o);
            return Articles;
        }
        public void SaveAltenativeCode(int ParentID, int ChildID, float Quantity)
        {
          
            try
            {


                DataSource s = new DataSource();
                Parameter p = new Parameter();
                List<ParamValue> values = new List<ParamValue>();
                values.Add(new ParamValue { Value = ParentID.ToString() });
                values.Add(new ParamValue { Value = ChildID.ToString() });
                values.Add(new ParamValue { Value = Quantity.ToString() });
                
                p.Keys = values;


                p.sp = "uspinsAlternativecode";
                var o = s.LoadDataAsync(p);
            }
            catch
            {

            }
        }
        public void saveArticle(string Code, string Description, double Cost, double Price, int TaxCategory, int ArticleGroup, int CurrencyID, bool Disabled, int UOMID, int CategoryID, int BOMID,  bool CheckStock, int AddigStock, int IssueingStock, double MinQuantity, string SaleAC, string CostAC, string StockAC, int ID)
        {
            try
            {
                

                DataSource s = new DataSource();
                Parameter p = new Parameter();
                List<ParamValue> values = new List<ParamValue>();
                values.Add(new ParamValue { Value = Code.ToString() });
                values.Add(new ParamValue { Value = Description.ToString() });
                values.Add(new ParamValue { Value = Cost.ToString() });
                values.Add(new ParamValue { Value = Price.ToString() });
                values.Add(new ParamValue { Value = TaxCategory.ToString() });
                values.Add(new ParamValue { Value = ArticleGroup.ToString() });
                values.Add(new ParamValue { Value = s.BoolToInt(Disabled).ToString() });
                values.Add(new ParamValue { Value = ID.ToString() });
                values.Add(new ParamValue { Value = CurrencyID.ToString() });
                values.Add(new ParamValue { Value = s.BoolToInt(CheckStock).ToString() });
                values.Add(new ParamValue { Value = AddigStock.ToString() });
                values.Add(new ParamValue { Value = IssueingStock.ToString() });
                values.Add(new ParamValue { Value = UOMID.ToString() });
                values.Add(new ParamValue { Value = BOMID.ToString() });
                values.Add(new ParamValue { Value = CategoryID.ToString() });
                values.Add(new ParamValue { Value = MinQuantity.ToString() });
                values.Add(new ParamValue { Value = SaleAC.ToString() });
                values.Add(new ParamValue { Value = CostAC.ToString() });
                values.Add(new ParamValue { Value = StockAC.ToString() });
                values.Add(new ParamValue { Value = 0.ToString() });
                values.Add(new ParamValue { Value = 0.ToString() });
                p.Keys = values;


                p.sp = "uspSaveArticle";
                var o = s.LoadDataAsync(p);
            }
            catch
            {

            }
        }
    }
}