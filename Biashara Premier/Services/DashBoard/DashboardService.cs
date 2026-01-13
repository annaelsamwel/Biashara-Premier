using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Services.DashBoard
{
    public class DashboardService
    {
        public class ChartSalesData
        {
            public string Month;
            public double Sales;
            public ChartSalesData(string month, double sales)
            {
                this.Month = month;
                this.Sales = sales;
            }
        }
        public class ToSalesData
        {
            public string Company;
            public double Sales;
            public ToSalesData(string month, double sales)
            {
                this.Company = month;
                this.Sales = sales;
            }
        }
        public class ToExpensData
        {
            public string Account;
            public double Sales;
            public ToExpensData(string month, double sales)
            {
                this.Account = month;
                this.Sales = sales;
            }
        }
        public List<ChartSalesData> GetChartSales()
        {
            List<ChartSalesData> data = new List<ChartSalesData>();
            data.Add(new ChartSalesData("Jan", 35000000));
            data.Add(new ChartSalesData("Feb", 28000000));
            data.Add(new ChartSalesData("Mar", 34000000));
            data.Add(new ChartSalesData("Apr", 32000000));
            data.Add(new ChartSalesData("May", 40000000));
            data.Add(new ChartSalesData("Jun", 32000000));
            data.Add(new ChartSalesData("Jul", 35000000));
            data.Add(new ChartSalesData("Aug", 55000000));
            data.Add(new ChartSalesData("Sep", 38000000));
            data.Add(new ChartSalesData("Oct", 30000000));
            data.Add(new ChartSalesData("Nov", 25000000));
            data.Add(new ChartSalesData("Dec", 32000000));

            return data;
        }
        public List<ToSalesData> GetTopSales()
        {
            List<ToSalesData> data = new List<ToSalesData>();
            data.Add(new ToSalesData("Dangote Cement", 35000000));
            data.Add(new ToSalesData("Mbeya Cement", 28000000));
            data.Add(new ToSalesData("Twiga Cement", 34000000));
            return data;
        }

        public List<ToExpensData> GetTopExpense()
        {
            List<ToExpensData> data = new List<ToExpensData>();
            data.Add(new ToExpensData("Electricity", 35000000));
            data.Add(new ToExpensData("Water", 28000000));
            data.Add(new ToExpensData("Allowance", 34000000));
            return data;
        }
    }
}