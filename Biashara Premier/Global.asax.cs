using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Optimization;
using System.Web.Routing;
using System.Web.Security;
using System.Web.SessionState;

namespace Biashara_Premier
{
    public class Global : HttpApplication
    {
        void Application_Start(object sender, EventArgs e)
        {
            Syncfusion.Licensing.SyncfusionLicenseProvider.RegisterLicense("NTEwMjI1QDMxMzkyZTMzMmUzMGIxTysvTklTQnYxRVF3OW1YREMwcGg1SE10UkVyM3RHdWdrQVZnTWdTbDQ9;NTEwMjI2QDMxMzkyZTMzMmUzMFFwZlZDd0hpRTJsQzRsZ3AzV3lQYkVSS2JDQThTZHA1YnFCUUV1d0NxWmM9");
            // Code that runs on application startup
            RouteConfig.RegisterRoutes(RouteTable.Routes);
            BundleConfig.RegisterBundles(BundleTable.Bundles);
        }
    }
}