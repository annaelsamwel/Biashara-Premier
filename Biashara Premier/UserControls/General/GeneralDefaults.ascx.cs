using Biashara_Premier.Models.General;
using Biashara_Premier.Services;
using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Biashara_Premier.UserControls.General
{
    public class BImageData
    {
        public int ImageID { get; set; }
    }

    public partial class GeneralDefaults : System.Web.UI.UserControl
    {
        private CompanyProfile profile;
        private DefaultsManager manager;
        public void BindData()
        {
           
              
        }
        protected override void OnPreRender(EventArgs e)
        {
            base.OnPreRender(e);
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            ImageManagerService image = new ImageManagerService();
            profile = new CompanyProfile();
            // image.GetImageByID(4);
            if (!IsPostBack)
            {
                try
                {
                    GeneralSettings s = new GeneralSettings();
                    List<DefaultModel> data = s.GetDefauls();
                    manager = new DefaultsManager(data);
                    this.dtReporting.Date = (DateTime)manager.GetDefault(104).DefDate;
                    this.dtFinancialYear.Date = (DateTime)manager.GetDefault(6027).DefDate;
                    var l = image.GetImageByID(profile.CompanyLogoID);
                    if (l.Count > 0)
                    {
                        if (l[0].ImageValue != null)
                        {
                            HidenImageData.Value = Convert.ToBase64String(l[0].ImageValue);
                            this.ASPxBinaryImage1.ContentBytes = l[0].ImageValue;
                        }


                    }
                }
                catch
                {

                }

              
                //HidenImageData.Value = 

            }
        }

        protected void cmbCompanyName_DataBound(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

                this.cmbCompanyName.SelectedIndex = cmbCompanyName.Items.First(x => Convert.ToInt32(x.Value) == manager.GetDefault(101).DefInt).Index;



            }
        }

        protected void ASPxUploadControl1_FileUploadComplete(object sender, FileUploadCompleteEventArgs e)
        {
        

            e.CallbackData =  Convert.ToBase64String(e.UploadedFile.FileBytes);
          
          
        }

        protected void Logo_CustomCallback(object sender, CallbackEventArgsBase e)
        {
            //Logo.ContentBytes = (byte[])Session["LogoContentBytes"];
        }

        protected void ASPxCallbackPanel1_Callback(object sender, CallbackEventArgsBase e)
        {
            if (HidenImageData.Value == "") {
                
            } 
            else
            {
                this.ASPxBinaryImage1.ContentBytes = Convert.FromBase64String(HidenImageData.Value);
              
                DataSource s = new DataSource();
                Services.Parameter p = new Services.Parameter();
                p.sp = "uspinsImage";
                p.Extra = 1;
                List<ParamValue> values = new List<ParamValue>();
                values.Add(new ParamValue { Value = HidenImageData.Value });
                values.Add(new ParamValue { Value = profile.CompanyLogoID.ToString() });
              
                p.Keys = values;
                var o = s.LoadDataAsync(p);
                var Ar = Newtonsoft.Json.JsonConvert.DeserializeObject<List<BImageData>>(o);


                DefaultsManager defaults = new DefaultsManager(null);
                defaults.SetDefaults(105, "Company Logo", Ar[0].ImageID, 0, 0, DateTime.Now, "");
                defaults.SetDefaults(101, "Company Name", Convert.ToInt32(cmbCompanyName.Value), 0, 0, DateTime.Now, "");
                defaults.SetDefaults(104, "Reporting date offset", 0, 0, 0, dtReporting.Date , "");
                defaults.SetDefaults(6027, "Financial Year", 0, 0, 0, dtFinancialYear.Date, "");
            }

        }
    }
}