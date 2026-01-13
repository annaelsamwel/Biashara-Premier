using System;
using System.Collections.Generic;
using System.Data;
using System.Text;

namespace Biashara_Client_Printing.Service
{
  public  class SlipPaymentPrinter : PrintingBase
    {
        private static bool Copy;
        private List<System.Windows.Forms.TextBox> Boxes;
        private int Top = 0;

        private System.Drawing.Printing.PrintDocument doc;
        private System.Windows.Forms.PrintPreviewDialog PDialog;
        private System.Threading.Thread PrintThread;


        public SlipPaymentPrinter() : base()
        {
            Boxes = new List<System.Windows.Forms.TextBox>();
            doc = new System.Drawing.Printing.PrintDocument();
            doc.PrintPage += doc_PrintPage;
            PDialog = new System.Windows.Forms.PrintPreviewDialog();
            this.Font = new System.Drawing.Font("Arial", 8);
        }

        private void CreateHeader()
        {
            
            System.Windows.Forms.TextBox txtTitle = new System.Windows.Forms.TextBox();
            txtTitle.Width = PrintingBase.Width;
            txtTitle.Text = this.GetHeightText(50, ref txtTitle, Title);
            txtTitle.Location = new System.Drawing.Point(0, Top);
           
            txtTitle.Font = new System.Drawing.Font(this.Font.Name, 12, System.Drawing.FontStyle.Bold);
            txtTitle.TextAlign = System.Windows.Forms.HorizontalAlignment.Center;
            Top += txtTitle.Height-5;
            this.Boxes.Add(txtTitle);

            txtTitle = new System.Windows.Forms.TextBox();
            txtTitle.Width = PrintingBase.Width;
            txtTitle.Text = this.GetHeightText(50, ref txtTitle, this.CompanyName);
            txtTitle.Location = new System.Drawing.Point(0, Top);
            Top += txtTitle.Height;
            txtTitle.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
            txtTitle.TextAlign = System.Windows.Forms.HorizontalAlignment.Center;
            this.Boxes.Add(txtTitle);


            System.Windows.Forms.TextBox txt = new System.Windows.Forms.TextBox();

            if (this.Phone != "" | this.Address != "")
            {
                txt = new System.Windows.Forms.TextBox();
                txt.Width = PrintingBase.Width;
                txt.Text = this.GetHeightText(50, ref txt, (Address != ""?  "P. O. Box " + Address: "") + " " + (this.Phone == ""? "": this.Phone));
                txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
                txt.Location = new System.Drawing.Point(0, Top);
                Top += txt.Height;
                txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Center;
                this.Boxes.Add(txt);
            }
            if (this.Email != "" | this.Web != "")
            {
                txt = new System.Windows.Forms.TextBox();
                txt.Width = PrintingBase.Width;
                txt.Location = new System.Drawing.Point(0, Top);
                txt.Text = this.GetHeightText(50, ref txt, this.Email + (this.Web != ""? ", " + Web: Web));
                Top += txt.Height;
                txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
                txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Center;
                this.Boxes.Add(txt);
            }



            if (this.PhysicalAddress != "" | this.City != "" | this.Country != "")
            {
                txt = new System.Windows.Forms.TextBox();
                txt.Width = PrintingBase.Width;
                txt.Location = new System.Drawing.Point(0, Top);
                txt.Text = this.GetHeightText(50, ref txt, (this.PhysicalAddress != ""? PhysicalAddress : PhysicalAddress) + ", " + (this.City != ""? City: City) + ", " + (this.Country != ""? Country: City));
                Top += txt.Height;
                txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
                txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Center;
                this.Boxes.Add(txt);
            }
            Top += 10;
            if (Financial)
            {
                if (hasVRN)
                {
                    txt = new System.Windows.Forms.TextBox();
                    txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
                    txt.Width = PrintingBase.Width;
                    txt.Location = new System.Drawing.Point(0, Top);
                    txt.Text = this.GetHeightText(50, ref txt, "TIN " + TIN + ", VRN " + VRN);
                    txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Left;
                    this.Boxes.Add(txt);
                    Top += txt.Height;
                }
                else
                {
                    txt = new System.Windows.Forms.TextBox();
                    txt.Width = (int)(PrintingBase.Width / (double)2);
                    txt.Location = new System.Drawing.Point(0, Top);

                    txt.Text = this.GetHeightText(50, ref txt, "TIN " + TIN);
                    txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
                    txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Left;
                    this.Boxes.Add(txt);

                    Top += txt.Height;
                }
            }

            txt = new System.Windows.Forms.TextBox();
            txt.Width = PrintingBase.Width;
            txt.Location = new System.Drawing.Point(0, Top);
            txt.Text = this.GetHeightText(50, ref txt, "Date: " + String.Format(DateTime.Now.ToString(), "dd MMM yyyy HH:mm"));
            Top += txt.Height;
            txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size,  System.Drawing.FontStyle.Regular);
            txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Left;
            this.Boxes.Add(txt);

            txt = new System.Windows.Forms.TextBox();
            txt.Width = PrintingBase.Width;
            txt.Location = new System.Drawing.Point(0, Top);
            txt.Text = this.GetHeightText(50, ref txt, (isReceipt? "Receipt No: ": "Order No: ") + this.ReceiptNo);
            Top += txt.Height;
            txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size,  System.Drawing.FontStyle.Regular);
            txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Left;
            this.Boxes.Add(txt);
            if (CustomerNo != "")
            {
                txt = new System.Windows.Forms.TextBox();
                txt.Width = PrintingBase.Width;
                txt.Location = new System.Drawing.Point(0, Top);
                txt.Text = this.GetHeightText(50, ref txt, "Member ID: " + CustomerNo);
                Top += txt.Height;
                txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size,  System.Drawing.FontStyle.Regular);
                txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Left;
                this.Boxes.Add(txt);
            }
            if (MemberInfor.Trim() != "")
            {
                txt = new System.Windows.Forms.TextBox();
                txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size,  System.Drawing.FontStyle.Regular);
                txt.Width = PrintingBase.Width;
                txt.Location = new System.Drawing.Point(0, Top);
                Top += txt.Height;
                txt.Text = "Member: " + MemberInfor;
                txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Left;
                this.Boxes.Add(txt);
            }
            txt = new System.Windows.Forms.TextBox();
            txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size,  System.Drawing.FontStyle.Regular);
            txt.Width = PrintingBase.Width;
            txt.Location = new System.Drawing.Point(0, Top);
            Top += txt.Height;
            txt.Text = "...............................................................";
            txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Center;
            this.Boxes.Add(txt);
        }
        private void PrintThrreadMethod()
        {
            try
            {
                if (this.PrinterName != "")
                    this.doc.PrinterSettings.PrinterName = this.PrinterName;
                this.CreateHeader();
                this.CreateDetails();
                Copy = false;
                doc.Print();
                if (HasCopy)
                {
                    Copy = true;
                    doc.Print();
                }
            }
            catch (Exception ex)
            {
               
            }

            this.PrintThread = null;
        }
        private void CreateDetails()
        {
            
      


            double Tax = 0;
            double discount = 0;

            System.Windows.Forms.TextBox txt = new System.Windows.Forms.TextBox();
            txt.Width = 30;
            txt.Location = new System.Drawing.Point(0, Top);
            txt.Text = this.GetHeightText(5, ref txt, "Qty");
            txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
            txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Left;
            this.Boxes.Add(txt);

            txt = new System.Windows.Forms.TextBox();
            txt.Width = 170;
            txt.Location = new System.Drawing.Point(30, Top);
            txt.Text = this.GetHeightText(20, ref txt, "Description");
            txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
            txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Left;
            this.Boxes.Add(txt);
            if (Financial)
            {
                txt = new System.Windows.Forms.TextBox();
                txt.Width = 80;
                txt.Location = new System.Drawing.Point(50 + 140, Top);
                txt.Text = this.GetHeightText(42, ref txt, "Cost" + (this.Currency == ""? "": " (" + Currency + ")"));

                txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
                txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Right;
                this.Boxes.Add(txt);
            }
            Top += txt.Height;


            // txt = New System.Windows.Forms.TextBox
            // txt.Width = PrintingBase.Width
            // txt.Location = New System.Drawing.Point(0, Top)
            // Top += txt.Height
            // ' txt.Text = "-------------------------------------------------------------------------"
            // txt.TextAlign = Windows.Forms.HorizontalAlignment.Left
            // Me.Boxes.Add(txt)
            this.Cost = 0;
            foreach (DataRow dr in this.DataTable.Rows)
            {
                int h = 0;
                txt = new System.Windows.Forms.TextBox();
                txt.Width = 140;
                txt.Location = new System.Drawing.Point(30, Top);
                string ThComment = "";
                ThComment = (dr["Comment"] == DBNull.Value? "" :dr["Comment"].ToString());
                if (ThComment != "")
                    ThComment += "(" + ThComment + ")";
                txt.Text = this.GetHeightText(20, ref txt, dr["Description"].ToString() + ThComment);
                h = txt.Height;
                txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
                txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Left;
                this.Boxes.Add(txt);


                txt = new System.Windows.Forms.TextBox();
                txt.Width = 30;
                txt.Location = new System.Drawing.Point(0, Top);
                txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
                txt.Text = this.GetHeightText(5, ref txt, dr["Qty"].ToString());
                if (txt.Height < h)
                    txt.Height = h;
                txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Left;
                this.Boxes.Add(txt);




                if (this.Financial)
                {
                    txt = new System.Windows.Forms.TextBox();
                    txt.Width = 80;
                    txt.Location = new System.Drawing.Point(50 + 140, Top);
                    double dd = Convert.ToDouble(dr["Total"]);
                    txt.Text = this.GetHeightText(12, ref txt, dd.ToString("N2"));
                    this.Cost += (double)dr["Total"];
                    if (txt.Height < h)
                        txt.Height = h;

                    txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
                    txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Right;
                    this.Boxes.Add(txt);
                }
                if (txt.Lines.Length > 0)
                    Top += txt.Height + 2;
                else
                    Top += txt.Height;
            }
            if (Financial)
            {
                txt = new System.Windows.Forms.TextBox();
                txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
                txt.Width = PrintingBase.Width;
                txt.Location = new System.Drawing.Point(0, Top);
                Top += txt.Height;
                txt.Text = "...............................................................";
                txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Center;
                this.Boxes.Add(txt);

                Top += Font.Height + 2;

                txt = new System.Windows.Forms.TextBox();
                txt.Width = 100;
                txt.Location = new System.Drawing.Point(50, Top);
                txt.Text = this.GetHeightText(10, ref txt, "Payable: ");
                txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);


                txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Right;
                this.Boxes.Add(txt);

                txt = new System.Windows.Forms.TextBox();
                txt.Width = 100;
                txt.Location = new System.Drawing.Point(100 + 50, Top);
                txt.Text = this.GetHeightText(12, ref txt, this.Cost.ToString("N2"));
                txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
                Top += txt.Height;

                txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Right;
                this.Boxes.Add(txt);

                if (AmountPaid != 0)
                {
                    txt = new System.Windows.Forms.TextBox();
                    txt.Width = 100;
                    txt.Location = new System.Drawing.Point(50, Top);
                    txt.Text = this.GetHeightText(10, ref txt, "Paid: ");
                    txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);


                    txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Right;
                    this.Boxes.Add(txt);

                    txt = new System.Windows.Forms.TextBox();
                    txt.Width = 100;
                    txt.Location = new System.Drawing.Point(100 + 50, Top);
                    txt.Text = this.GetHeightText(12, ref txt, this.AmountPaid.ToString("N2"));
                    txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
                    Top += txt.Height;
                }


                txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Right;
                this.Boxes.Add(txt);
                if (Change != 0)
                {
                    if (this.AmountPaid != this.Cost)
                    {
                        txt = new System.Windows.Forms.TextBox();
                        txt.Width = 100;
                        txt.Location = new System.Drawing.Point(50, Top);
                        txt.Text = this.GetHeightText(10, ref txt, "Change: ");
                        txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);


                        txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Right;
                        this.Boxes.Add(txt);

                        txt = new System.Windows.Forms.TextBox();
                        txt.Width = 100;
                        txt.Location = new System.Drawing.Point(100 + 50, Top);
                        txt.Text = this.GetHeightText(12, ref txt, this.Change.ToString("N2"));
                        txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
                        Top += txt.Height;

                        txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Right;
                        this.Boxes.Add(txt);
                    }
                }



                if (this.Tax != 0)
                {
                    txt = new System.Windows.Forms.TextBox();
                    txt.Width = 100;
                    txt.Location = new System.Drawing.Point(50, Top);
                    txt.Text = this.GetHeightText(10, ref txt, "Tax: ");
                    txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);


                    txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Right;
                    this.Boxes.Add(txt);

                    txt = new System.Windows.Forms.TextBox();
                    txt.Width = 100;
                    txt.Location = new System.Drawing.Point(100 + 50, Top);
                    txt.Text = this.GetHeightText(12, ref txt, (this.Tax.ToString("N2")));
                    txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
                    Top += txt.Height;

                    txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Right;
                    this.Boxes.Add(txt);
                }



                if (this.Discount != 0)
                {
                    txt = new System.Windows.Forms.TextBox();
                    txt.Width = 100;
                    txt.Location = new System.Drawing.Point(50, Top);
                    txt.Text = this.GetHeightText(10, ref txt, "Discount: ");
                    txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);


                    txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Right;
                    this.Boxes.Add(txt);

                    txt = new System.Windows.Forms.TextBox();
                    txt.Width = 100;
                    txt.Location = new System.Drawing.Point(100 + 50, Top);
                    txt.Text = this.GetHeightText(12, ref txt, this.Discount.ToString("N2"));
                    txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
                    Top += txt.Height;

                    txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Right;
                    this.Boxes.Add(txt);
                }
            }
            if (CustomerNo.Trim() != "")
            {
                txt = new System.Windows.Forms.TextBox();
                txt.Width = PrintingBase.Width;
                txt.Location = new System.Drawing.Point(0, Top);
                // txt.TextAlign = 
                txt.Text = this.GetHeightText(50, ref txt, "Balance: " + Balance.ToString("N2"));
                Top += txt.Height * 2;
                txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
                txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Right;
                this.Boxes.Add(txt);



                txt = new System.Windows.Forms.TextBox();
                txt.Width = PrintingBase.Width;
                txt.Name = "txtCopy";
                txt.Location = new System.Drawing.Point(0, Top);
                txt.Text = this.GetHeightText(50, ref txt, "Signature -----------------------------------");
                Top += txt.Height;
                txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
                txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Left;
                this.Boxes.Add(txt);
            }

            Top += 10;
            txt = new System.Windows.Forms.TextBox();
            txt.Width = Width;
            txt.Location = new System.Drawing.Point(0, Top);
            txt.Text = this.GetHeightText(100, ref txt, UserName);
            txt.Font = new System.Drawing.Font(this.Font.Name, this.Font.Size, System.Drawing.FontStyle.Regular);
            Top += txt.Height;

            txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Center;
            this.Boxes.Add(txt);

            if (isReceipt)
            {
                Top += 10;
                txt = new System.Windows.Forms.TextBox();
                txt.Width = Width;
                txt.Location = new System.Drawing.Point(0, Top);
                txt.Text = this.GetHeightText(100, ref txt, "Please collect EFD receipt before leaving.");
                txt.Font = new System.Drawing.Font(this.Font.Name, 8, System.Drawing.FontStyle.Italic);
                Top += txt.Height;

                txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Center;
                this.Boxes.Add(txt);
            }
            Top += 10;
            if (Footer != "")
            {
                txt = new System.Windows.Forms.TextBox();
                txt.Width = Width;
                txt.Location = new System.Drawing.Point(0, Top);
                txt.Text = this.GetHeightText(100, ref txt, Footer);
                txt.Font = new System.Drawing.Font(this.Font.Name, 7, System.Drawing.FontStyle.Italic);
                Top += txt.Height;

                txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Center;
                this.Boxes.Add(txt);
            }
        }

        public void Print()
        {
            this.PrintThread = new System.Threading.Thread(PrintThrreadMethod);
            DataTable dt = this.DataTable.Clone();
            dt.Merge(this.DataTable);
            this.DataTable = dt;
            this.PrintThread.Start();
        }
        private void doc_PrintPage(object sender, System.Drawing.Printing.PrintPageEventArgs e)
        {
            foreach (System.Windows.Forms.TextBox bx in Boxes)
            {
                if (bx.Name == "txtCopy" & !Copy)
                    continue;
                System.Drawing.Rectangle rect = new System.Drawing.Rectangle(bx.Left, bx.Top, bx.Width, bx.Height);
                System.Drawing.StringFormat strform = new System.Drawing.StringFormat();
                switch (bx.TextAlign)
                {
                    case  System.Windows.Forms.HorizontalAlignment.Center:
                        {
                            strform.Alignment = System.Drawing.StringAlignment.Center;
                            break;
                        }

                    case System.Windows.Forms.HorizontalAlignment.Left:
                        {
                            strform.Alignment = System.Drawing.StringAlignment.Near;
                            break;
                        }

                    case System.Windows.Forms.HorizontalAlignment.Right:
                        {
                            strform.Alignment = System.Drawing.StringAlignment.Far;
                            break;
                        }
                }

                e.Graphics.DrawString(bx.Text, bx.Font, System.Drawing.Brushes.Black, rect, strform);
            }
        }

    }
}
