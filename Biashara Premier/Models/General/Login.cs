using Biashara_Premier.Services;
using DevExpress.Web.Internal;
using Microsoft.VisualBasic;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Biashara_Premier.Models.General
{
    public class Person
    {
        public int usrPid { get; set; }
        public string usrName { get; set; }
        public int? PepId { get; set; }
        public int? usrFlag { get; set; }
    }
    public class GroupRight
    {
        public int UserID { get; set; }
        public int UserSecNr { get; set; }
    }
    public class User
    {
        public int usrPid { get; set; }
        public string usrName { get; set; }
        public int? PepId { get; set; }
         public bool usrIsGroup { get; set; }
        public int? Center { get; set; }
      public bool usrIsBlocked { get; set; }
    }
    public class Right
    {
        public int ID { get; set; }
        public  int ParentID { get; set; }
        public string Description { get; set; }
    }
    public class Login
    {
        internal static long PasswordToKeyCode(string Password)
        {
            int i;
            long hold =0;
            for (i = 1; i <= Strings.Len(Password); i++)
            {
                switch ((Strings.Asc(Strings.Left(Password, 1)) * i) % 4)
                {
                    case object _ when (Strings.Asc(Strings.Left(Password, 1)) * i) % 4 == 0:
                        {
                            hold = hold + (Strings.Asc(Strings.Mid(Password, i, 1)) * i);
                            break;
                        }

                    case object _ when (Strings.Asc(Strings.Left(Password, 1)) * i) % 4 == 1:
                        {
                            hold = hold - (Strings.Asc(Strings.Mid(Password, i, 1)) * i);
                            break;
                        }

                    case object _ when (Strings.Asc(Strings.Left(Password, 1)) * i) % 4 == 2:
                        {
                            hold = hold + (Strings.Asc(Strings.Mid(Password, i, 1)) * (i - Strings.Asc(Strings.Mid(Password, i, 1))));
                            break;
                        }

                    case object _ when (Strings.Asc(Strings.Left(Password, 1)) * i) % 4 == 3:
                        {
                            hold = hold - (Strings.Asc(Strings.Mid(Password, i, 1)) * (i + Strings.Len(Password)));
                            break;
                        }
                }
            }
            return hold;
        }

        public Person UserLogin(string UserName, string Password)
        {
            Person person = null;
            DataSource s = new DataSource();
            Parameter p = new Parameter();
            p.sp = "uspDevppGetLogin";
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = 1.ToString() });
            values.Add(new ParamValue { Value = UserName.ToString() });
            values.Add(new ParamValue { Value = PasswordToKeyCode(Password).ToString() });
            p.Keys = values;
            var o = s.LoadDataAsync(p);
             var ar = Newtonsoft.Json.JsonConvert.DeserializeObject<List<Person>>(o);
            if (ar.Count > 0)
            {
                person = ar[0];
            }

            return person;
        }
        public List<User> GetUsers(int usrIsGroup)
        {
          
            DataSource s = new DataSource();
            Parameter p = new Parameter();
            p.sp = "uspGetUserList";
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = usrIsGroup.ToString() });
            
            p.Keys = values;
            var o = s.LoadDataAsync(p);
            var ar = Newtonsoft.Json.JsonConvert.DeserializeObject<List<User>>(o);
           

            return ar;
        }
        public void SaveUser(User user)
        {
            if (user.PepId == null) user.PepId = 0;
            DataSource s = new DataSource();
            Parameter p = new Parameter();
            p.sp = "uspinsDevppUser";
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = user.usrName.ToString() });
            values.Add(new ParamValue { Value = PasswordToKeyCode("ABCabc123").ToString() });
            values.Add(new ParamValue { Value = user.PepId.ToString() });
            values.Add(new ParamValue { Value = s.BoolToInt(user.usrIsGroup).ToString() });
            values.Add(new ParamValue { Value = s.BoolToInt(user.usrIsBlocked).ToString() });
            values.Add(new ParamValue { Value = user.usrPid.ToString() });
            values.Add(new ParamValue { Value = user.Center.ToString() });
            p.Keys = values;
            var o = s.LoadDataAsync(p);
           
        }
        public List<Right> GetRights()
        {
            DataSource s = new DataSource();
            Parameter p = new Parameter();
            p.sp = "uspGetRights";
            List<ParamValue> values = new List<ParamValue>();          
            p.Keys = values;
            var o = s.LoadDataAsync(p);
            var ar = Newtonsoft.Json.JsonConvert.DeserializeObject<List<Right>>(o);


            return ar;
        }
        public List<GroupRight> GetRightByGroup(string GroupID)
        {
            DataSource s = new DataSource();
            Parameter p = new Parameter();
            p.sp = "uspGetRightByGroup";
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = GroupID.ToString() });
            
            p.Keys = values;
            var o = s.LoadDataAsync(p);
            var ar = Newtonsoft.Json.JsonConvert.DeserializeObject<List<GroupRight>>(o);


            return ar;
        }
        public void SaveGroupRight(string GroupID, string RightID, bool mode)
        {
            DataSource s = new DataSource();
            Parameter p = new Parameter();
            p.sp = "uspinsGroupRignt";
            List<ParamValue> values = new List<ParamValue>();
            values.Add(new ParamValue { Value = GroupID.ToString() });
            values.Add(new ParamValue { Value = RightID.ToString() });
            values.Add(new ParamValue { Value = s.BoolToInt(mode).ToString() });
            p.Keys = values;
            var o = s.LoadDataAsync(p);
        }
    }
}