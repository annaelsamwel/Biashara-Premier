using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services
{
    public class ImageModel
    {
        public long ImageID { get; set; }
        public byte[] ImageValue { get; set; }
    }
    public class ImageManagerService
    {
        public List<ImageModel> GetImageByID(long ID)
        {
            DataSource s = new DataSource();
            Parameter p = new Parameter();
            p.sp = "uspGetimageByID";
            p.Extra = 1;
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = ID.ToString() });
            p.Keys = values;
            var o = s.LoadDataAsync(p);
            var Ar = Newtonsoft.Json.JsonConvert.DeserializeObject<List<ImageModel>>(o);
            return Ar;
        }
    }
}