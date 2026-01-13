using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Biashara.Premier.Models.General;
using Biashara.Premier.Utility;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;

namespace Biashara.Premier.Controllers
{
    public class GeneralSettingsController : Controller
    {
        // GET: GeneralSettingsController
        public ActionResult Index()
        {
            return View();
        }

        // GET: GeneralSettingsController/Details/5
        public ActionResult Details(int id)
        {
            return View();
        }

   
        [Route("/Currency")]
        public ActionResult Currency()
        {
            return View();
        }

        [Route("/Tax")]
        public ActionResult Tax()
        {
            return View();
        }

        [Route("/Article")]
        public ActionResult Article()
        {
            Service.DataSource s = new Service.DataSource();
            Service.Parameter p = new Service.Parameter();
            GeneralDataSource source = new GeneralDataSource();
           
            p.sp = "uspGetAllArticles";
          var o=  s.LoadDataAsync(p);
         var Articles = Newtonsoft.Json.JsonConvert.DeserializeObject<List<Article>>(o);

            
            ViewBag.DataSource = Articles;
            ViewBag.CategorySource = source.getAttributes(108);
            return View();
        }
        // POST: GeneralSettingsController/Create
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Create(IFormCollection collection)
        {
            try
            {
                return RedirectToAction(nameof(Index));
            }
            catch
            {
                return View();
            }
        }

        // GET: GeneralSettingsController/Edit/5
        public ActionResult Edit(int id)
        {
            return View();
        }

        // POST: GeneralSettingsController/Edit/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Edit(int id, IFormCollection collection)
        {
            try
            {
                return RedirectToAction(nameof(Index));
            }
            catch
            {
                return View();
            }
        }

        // GET: GeneralSettingsController/Delete/5
        public ActionResult Delete(int id)
        {
            return View();
        }

        // POST: GeneralSettingsController/Delete/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Delete(int id, IFormCollection collection)
        {
            try
            {
                return RedirectToAction(nameof(Index));
            }
            catch
            {
                return View();
            }
        }
    }
}
