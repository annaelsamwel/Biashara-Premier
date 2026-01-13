using RestSharp;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services
{
    public class Table
    {
        public byte[] TableData { get; set; }
    }
    public class ParamValue
    {
        public string Value { get; set; }
    }
    public class Parameter
    {
        public List<ParamValue> Keys { get; set; }
        public string sp { get; set; }
        public int? Extra { get; set; }
    }
    
    public class DataSource
    {

        public int BoolToInt(bool? value)
        {
            if (value == true) return 1;

            return 0;
        }
        public string LoadDataAsync(Parameter data)
        {
            string url = ConfigurationManager.AppSettings["API"];
            try
            {
                if (data.Extra == null)
                {
                    data.Extra = 0;
                }
                if (data.Keys == null)
                {
                    data.Keys = new List<ParamValue>();
                }


                var setR = "";
                if (data != null)
                {
                    setR = Newtonsoft.Json.JsonConvert.SerializeObject(data);
                }

                var client = new RestClient(url + "/bp/data");
                var request = new RestRequest(Method.POST);

                request.AddHeader("postman-token", "ade03a37-7724-143f-899e-e538ef4e7f7d");
                request.AddHeader("cache-control", "no-cache");
                request.AddParameter("application/json", setR, ParameterType.RequestBody);
                IRestResponse response = client.Execute(request);
                if (response.StatusCode == System.Net.HttpStatusCode.OK)
                {
                    //response.Content;
                    var ou = Newtonsoft.Json.JsonConvert.DeserializeObject<Table>(response.Content);
                    string cont = System.Text.ASCIIEncoding.ASCII.GetString(ou.TableData);

                    return cont;
                }
                else
                {
                    throw new Exception("Not responding");
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }


        }
    }
}