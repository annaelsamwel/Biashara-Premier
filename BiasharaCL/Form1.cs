using BiasharaCL.Service;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Net;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace BiasharaCL
{
    public partial class Form1 : Form
    {
        public Form1()
        {
            InitializeComponent();
        }
        private Thread thread = null;
        private void ThreadMethod()
        {
            HttpListener listener = new HttpListener();
            listener.Prefixes.Add("http://localhost:2891/");


            listener.Start();

            while (true)
            {
                HttpListenerContext context = listener.GetContext();
                HttpListenerRequest request = context.Request;
                ReguestListener reguestListener = new ReguestListener();
                reguestListener.ProcessRequest(context.Request);

                HttpListenerResponse response = context.Response;

                string responseString = "<HTML><BODY> Test </BODY></HTML>";
                byte[] buffer = Encoding.UTF8.GetBytes(responseString);

                response.ContentLength64 = buffer.Length;
                Stream output = response.OutputStream;
                output.Write(buffer, 0, buffer.Length);
                output.Close();

            }



            listener.Stop();
        }
        private void Form1_Load(object sender, EventArgs e)
        {
            thread = new Thread(ThreadMethod);
            thread.Start();
        }

        private void Form1_FormClosed(object sender, FormClosedEventArgs e)
        {
            try
            {
                Environment.Exit(0);
            }
            catch { }

          
        }
    }
}
