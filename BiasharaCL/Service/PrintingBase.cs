using System;
using System.Collections.Generic;
using System.Data;

using System.Text;

namespace Biashara_Client_Printing.Service
{
    public abstract class PrintingBase
    {
        private DataTable _DataTable;
        private double _AmountPaid;
        private double _Cost;
        private double _Change;
        private double _Tax;
        private double _Discount;
        private string _CompanyName = "Demo Company";
        private string _TIN = "Demo TIN";
        private string _VRN;
        private bool _hasVRN;
        private string _Address = "Demo Address";
        private string _PhysicalAddres = "Demo location";
        private string _Title = "Demo Receit";
        private string _Footer;
        private string _PrintName;
        public const int Width = 250;
        private string _ReceiptNo;
        private System.Drawing.Font _Font;
        private int _ReceiptType = 1;
        private string _Phone;
        private string _Email;
        private string _Web;
        private string _City;
        private string _Country;
        private string CorrectString;
        private int CorrectHeight;
        private string _Currency;
        private bool _Financial;
        private bool _PrintComment;
        private int _PortNumber;
        private PaymentTypes _PaymentType = PaymentTypes.CASH;
        private int _EFDtype;
        private string _CustomerNo = "";
        private double _Balance;
        private bool _HasCopy = false;
        private string _SavedBy;
        private string _MemberInfor = "";
        // Public RchEcrGlobe As AxRCHGlobe.AxRchEcrGlobe
        private string _UserName;
        private bool _isReceipt = false;
        protected PrintingBase()
        {
            _DataTable = new DataTable();
            Font = new System.Drawing.Font("FontA11", 7);
        }
        public System.Drawing.Font Font
        {
            get
            {
                return _Font;
            }
            set
            {
                _Font = value;
            }
        }

        private void Extend(int size, int Max, string OriginaString)
        {
            if (OriginaString.Length <= Max)
            {
                CorrectString = CorrectString + OriginaString;
                CorrectHeight = CorrectHeight + size;
            }
            else
            {
                string tempString = "";
                string remainstring = "";
                int V_int = 0;
                foreach (char c in OriginaString)
                {
                    V_int += 1;
                    if (V_int == Max)
                    {
                        remainstring = OriginaString.Remove(0, Max - 1);
                        CorrectString = CorrectString + tempString;
                        CorrectHeight = CorrectHeight + size;
                        Extend(size, Max, remainstring);
                        break;
                    }
                    tempString = tempString + c;
                }
            }
        }
        protected string GetHeightText(int max, ref System.Windows.Forms.TextBox txtBox, string txt)
        {
            CorrectString = "";
            CorrectHeight = 0;
            string VString = txt;
            txtBox.Multiline = true;
            Extend(this.Font.Height, max, txt);
            txtBox.Height = CorrectHeight;

            return CorrectString;
        }



        public string CustomerNo
        {
            get
            {
                return _CustomerNo;
            }
            set
            {
                _CustomerNo = value;
            }
        }
        public bool isReceipt
        {
            get
            {
                return _isReceipt;
            }
            set
            {
                _isReceipt = value;
            }
        }
        public string MemberInfor
        {
            get
            {
                return _MemberInfor;
            }
            set
            {
                _MemberInfor = value;
            }
        }
        public double Balance
        {
            get
            {
                return _Balance;
            }
            set
            {
                _Balance = value;
            }
        }
        public bool HasCopy
        {
            get
            {
                return _HasCopy;
            }
            set
            {
                _HasCopy = value;
            }
        }
        public string UserName
        {
            get
            {
                return _UserName;
            }
            set
            {
                _UserName = value;
            }
        }
        public int EFDType
        {
            get
            {
                return _EFDtype;
            }
            set
            {
                _EFDtype = value;
            }
        }
        public PaymentTypes PaymentType
        {
            get
            {
                return _PaymentType;
            }
            set
            {
                _PaymentType = value;
            }
        }

        public int PortNumber
        {
            get
            {
                return _PortNumber;
            }
            set
            {
                _PortNumber = value;
            }
        }
        public bool PrintComment
        {
            get
            {
                return _PrintComment;
            }
            set
            {
                _PrintComment = value;
            }
        }
        public bool Financial
        {
            get
            {
                return _Financial;
            }
            set
            {
                _Financial = value;
            }
        }
        public string Currency
        {
            get
            {
                return _Currency;
            }
            set
            {
                _Currency = value;
            }
        }
        public string City
        {
            get
            {
                return _City;
            }
            set
            {
                _City = value;
            }
        }
        public string Country
        {
            get
            {
                return _Country;
            }
            set
            {
                _Country = value;
            }
        }
        public string Email
        {
            get
            {
                return _Email;
            }
            set
            {
                _Email = value;
            }
        }
        public string Phone
        {
            get
            {
                return _Phone;
            }
            set
            {
                _Phone = value;
            }
        }
        public string Web
        {
            get
            {
                return _Web;
            }
            set
            {
                _Web = value;
            }
        }
        public string ReceiptNo
        {
            get
            {
                return _ReceiptNo;
            }
            set
            {
                _ReceiptNo = value;
            }
        }
        public double Tax
        {
            get
            {
                return _Tax;
            }
            set
            {
                _Tax = value;
            }
        }
        public double Discount
        {
            get
            {
                return _Discount;
            }
            set
            {
                _Discount = value;
            }
        }
        public int ReceiptType
        {
            get
            {
                return _ReceiptType;
            }
            set
            {
                _ReceiptType = value;
            }
        }
        public string PrinterName
        {
            get
            {
                return _PrintName;
            }
            set
            {
                _PrintName = value;
            }
        }
        public DataTable DataTable
        {
            get
            {
                return _DataTable;
            }
            set
            {
                _DataTable = value;
            }
        }
        public double AmountPaid
        {
            get
            {
                return _AmountPaid;
            }
            set
            {
                _AmountPaid = value;
            }
        }
        public double Cost
        {
            get
            {
                return _Cost;
            }
            set
            {
                _Cost = value;
            }
        }
        public double Change
        {
            get
            {
                return _Change;
            }
            set
            {
                _Change = value;
            }
        }
        public string CompanyName
        {
            get
            {
                return _CompanyName;
            }
            set
            {
                _CompanyName = value;
            }
        }
        public string TIN
        {
            get
            {
                return _TIN;
            }
            set
            {
                _TIN = value;
            }
        }
        public string VRN
        {
            get
            {
                return _VRN;
            }
            set
            {
                _VRN = value;
            }
        }
        public bool hasVRN
        {
            get
            {
                return _hasVRN;
            }
            set
            {
                _hasVRN = value;
            }
        }
        public string Address
        {
            get
            {
                return _Address;
            }
            set
            {
                _Address = value;
            }
        }
        public string PhysicalAddress
        {
            get
            {
                return _PhysicalAddres;
            }
            set
            {
                _PhysicalAddres = value;
            }
        }
        public string Title
        {
            get
            {
                return _Title;
            }
            set
            {
                _Title = value;
            }
        }
        public string Footer
        {
            get
            {
                return _Footer;
            }
            set
            {
                _Footer = value;
            }
        }
    }

    public enum PaymentTypes
    {
        CASH = 1,
        CHEQUE = 2,
        OTHER = 3
    }

    public enum TextType
    {
        Normal = 1,
        Footer = 2
    }

    public enum TAXES
    {
        TAX1 = 1,
        TAX2 = 2,
        TAX3 = 3,
        TAX4 = 4,
        TAX5 = 5,
        TAX6 = 6,
        TAX7 = 7,
        TAX8 = 8
    }

    public enum Discounts
    {
        PercentagePerItem = 1,
        PercentagePerSubTotal = 2,
        ValuePerItem = 3,
        ValuePerSubTotal = 4
    }
}
