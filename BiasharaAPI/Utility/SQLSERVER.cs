using System;
using System.Security;
using System.Data;
using System.Data.SqlClient;
using Microsoft.Extensions.Configuration;
// Imports Microsoft.SqlServer.Management.Common
/// <summary>

/// ''' The Data namespace.

/// ''' </summary>
namespace Data
{
    /// <summary>
    ///     ''' Calss for managing SQLs for Database(SQL Server).
    ///     ''' Created by Annael Samwel
    ///     ''' </summary>
    public sealed class SQLSERVER : object
    {
        /// <summary>
        ///         ''' Initializes a new instance of the <see cref="SQLSERVER"/> class.
        ///         ''' </summary>
        ///         ''' <exception cref="Exception">Devpp DLL not registered</exception>
        public SQLSERVER()
        {
        }
        
      
        /// <summary>
        ///         ''' The parameter command
        ///         ''' </summary>
        private const string ParamCmd = "SELECT parm.name AS Parameter, " + "typ.name AS [Type]  " + "FROM sys.procedures sp " + "JOIN sys.parameters parm ON sp.object_id = parm.object_id " + "JOIN sys.types typ ON parm.system_type_id = typ.system_type_id  " + " WHERE typ.name <> 'sysname' and sp.name = @spName order by parm.parameter_id";
     

        /// <summary>
        ///         ''' The sq LCMD
        ///         ''' </summary>
       
        /// <summary>
        ///         ''' The _ SQL connection
        ///         ''' </summary>
        private static SqlConnection _SQLConn = new SqlConnection();
        /// <summary>
        ///         ''' The _ SQL connection ii
        ///         ''' </summary>
        private static SqlConnection _SQLConnII = new SqlConnection();
        /// <summary>
        ///         ''' The command
        ///         ''' </summary>
        private SqlCommand cmd = new SqlCommand();
        

        /// <summary>
        ///         ''' Gets or sets the FRM utility.
        ///         ''' </summary>
        ///         ''' <value>The FRM utility.</value>


      
        /// <summary>
        ///         ''' This is the get property returns number of rows for execution of stored procedure.
        ///         ''' </summary>
        ///         ''' <value>The return rows.</value>



 
       
        /// <summary>
        ///         ''' This is the Set and Get Property for connection string.
        ///         ''' </summary>
        ///         ''' <value>The connection string.</value>
        ///         ''' <exception cref="Exception">Devpp DLL not registered</exception>
        public string ConnectionString
        {
            get
            {


               return  BiasharaAppI.Utility.UserSettings.MyConfiguration.GetValue<string>("UserSettings:DbConnection");
            }
        }
        
       
       
        /// <summary>
        ///         ''' This is the Set and Get Property for SQL Connection
        ///         ''' </summary>
        ///         ''' <value>The SQL connection.</value>
        public static SqlConnection SQLConn
        {
            get
            {
                return _SQLConn;
            }
            set
            {
                _SQLConn = value;
            }
        }



        /// <summary>
        ///         ''' Function for chacking connectivity.
        ///         ''' </summary>
        ///         ''' <returns>True or False</returns>
       
      
      
       
        /// <summary>
        ///         ''' Gets the type of the database.
        ///         ''' </summary>
        ///         ''' <param name="value">The value.</param>
        ///         ''' <returns>System.Int32.</returns>
        internal static int GetDbType(string value)
        {
            int @int = 21;

            switch (value.ToString())
            {
                case "bigint":
                    {
                        return 0;
                    }

                case "binary":
                    {
                        return 1;
                    }

                case "bit":
                    {
                        return 2;
                    }

                case "char":
                    {
                        return 3;
                    }

                case "datetime":
                    {
                        return 4;
                    }

                case "decimal":
                    {
                        return 5;
                    }

                case "float":
                    {
                        return 6;
                    }

                case "image":
                    {
                        return 7;
                    }

                case "int":
                    {
                        return 8;
                    }

                case "money":
                    {
                        return 9;
                    }

                case "nchar":
                    {
                        return 10;
                    }

                case "ntext":
                    {
                        return 11;
                    }

                case "nvarchar":
                    {
                        return 12;
                    }

                case "real":
                    {
                        return 13;
                    }

                case "smalldatetime":
                    {
                        return 15;
                    }

                case "smallint":
                    {
                        return 16;
                    }

                case "smallmoney":
                    {
                        return 17;
                    }

                case "text":
                    {
                        return 18;
                    }

                case "timestamp":
                    {
                        return 19;
                    }

                case "varchar":
                    {
                        return 21;
                    }

                case "varbinary":
                    {
                        return 22;
                    }

                case "date":
                    {
                        return 31;
                    }

                case "time":
                    {
                        return 32;
                    }

                case "uniqueidentifier":
                    {
                        return 14;
                    }
            }
            return @int;
        }
        
        /// <summary>
        ///         ''' Reads the storedprocedure.
        ///         ''' </summary>
        ///         ''' <param name="spName">Name of the sp.</param>
        ///         ''' <param name="spValue">The sp value.</param>
        ///         ''' <exception cref="Exception">
        ///         ''' Devpp DLL not registered
        ///         ''' or
        ///         ''' or
        ///         ''' </exception>
        private void ReadStoredprocedure(string spName, int EXTRADB, params object[] spValue)
        {
            try
            {
                GC.Collect();
                SqlConnection con = new SqlConnection(ConnectionString);
                if(EXTRADB> 0)
                {
                    string edb = con.Database + "_EXTRA";
                    con.Open();
                    con.ChangeDatabase(edb);
                }
                SqlCommand uspParamCmd = new SqlCommand(ParamCmd, con);
                uspParamCmd.Parameters.Add("@spName", SqlDbType.NVarChar);
                uspParamCmd.Parameters["@spName"].Value = spName;
                DataTable uspTable = new DataTable();
                SqlDataAdapter adp = new SqlDataAdapter(uspParamCmd);
                adp.Fill(uspTable);
                
                if (uspTable.Rows.Count > 0)
                {
                    if (spValue.Length != uspTable.Rows.Count)
                    {
                        uspTable = null;
                        throw new Exception(spName + " has " + System.Convert.ToString(uspTable.Rows.Count) + ", Only " + System.Convert.ToString(spValue.Length) + "have been passed");
                    }
                }
                int x = 0;
                cmd = new SqlCommand();
                cmd.CommandTimeout = 30;
                cmd.CommandText = spName;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Connection = con;
                foreach (DataRow rw in uspTable.Rows)
                {
                    if (rw[1].ToString () != "sysname")
                    {
                        cmd.Parameters.Add(rw[0].ToString(), (SqlDbType)GetDbType(rw[1].ToString ()));
                        if (spValue[x].GetType() == typeof(string) )
                            if((SqlDbType)GetDbType(rw[1].ToString())== SqlDbType.Bit)
                            {
                                cmd.Parameters[rw[0].ToString()].Value = Convert.ToInt32( spValue[x]);
                            }
                            else if ((SqlDbType)GetDbType(rw[1].ToString()) == SqlDbType.UniqueIdentifier)
                            {
                                cmd.Parameters[rw[0].ToString()].Value = Guid.Parse(spValue[x].ToString());
                            }
                            else if ((SqlDbType)GetDbType(rw[1].ToString()) == SqlDbType.Image)
                            {
                                cmd.Parameters[rw[0].ToString()].Value =Convert.FromBase64String(spValue[x].ToString());
                            }
                            else
                            {
                                cmd.Parameters[rw[0].ToString()].Value = SecurityElement.Escape(spValue[x].ToString());
                            }
                           
                        else
                            cmd.Parameters[rw[0].ToString()].Value = spValue[x];
                    }
                   

                     x += 1;
                }
                uspTable = null;
            }
            catch (Exception ex)
            {
                throw new Exception(ex.Message);
            }
        }
        /// <summary>
        ///         ''' Execunting stored procedure and return Datatable.
        ///         ''' </summary>
        ///         ''' <param name="spName">Stored procedure name.</param>
        ///         ''' <param name="spValue">Parameters for stored propcedure.</param>
        ///         ''' <returns>Datatable</returns>
        ///         ''' <exception cref="Exception"></exception>
        public DataTable GetSPDataTable(string spName, int EXTRADB, params object[] spValue)
        {
            DataTable dtTable = new DataTable(spName);
            try
            {
                ReadStoredprocedure(spName,  EXTRADB, spValue);

                if (cmd == null)
                    return dtTable;
                SqlDataAdapter sqlAdp = new SqlDataAdapter(cmd);
                sqlAdp.Fill(dtTable);
                sqlAdp.Dispose();
                sqlAdp = null;
                cmd.Dispose();
                cmd = null;
            }
            catch (Exception ex)
            {
                dtTable = null;
                // cmd.Dispose()
                // cmd = Nothing
                throw new Exception(ex.Message);
            }
            finally
            {
            }
            return dtTable;
        }
        /// <summary>
        ///         ''' Gets the sp data table.
        ///         ''' </summary>
        ///         ''' <param name="spName">Name of the sp.</param>
        ///         ''' <param name="colNameList">The col name list.</param>
        ///         ''' <param name="ColType">Type of the col.</param>
        ///         ''' <param name="addAtEnd">if set to <c>true</c> [add at end].</param>
        ///         ''' <param name="spValue">The sp value.</param>
        ///         ''' <returns>DataTable.</returns>
        ///         ''' <exception cref="Exception">
        ///         ''' Number of items in colName must be equal to coltype
        ///         ''' or
        ///         ''' Number of items in colName must be equal to coltype
        ///         ''' or
        ///         ''' </exception>
        public DataTable GetSPDataTable2(string spName, int EXTRADB, string[] colNameList, bool addAtEnd, params object[] spValue)
        {
            ReadStoredprocedure(spName,  EXTRADB, spValue);
            DataTable dtTable = new DataTable(spName);
            SqlDataAdapter sqlAdp = new SqlDataAdapter(cmd);
            sqlAdp.Fill(dtTable);
            try
            {
                if (addAtEnd == false)
                {
                }


                if (addAtEnd == true)
                {
                }
            }
            catch (Exception ex)
            {
                throw new Exception(ex.Message);
            }
            return dtTable;
        }
        /// <summary>
        ///         ''' Execute stored procedure and returns SQL Command
        ///         ''' </summary>
        ///         ''' <param name="spName">Stored procedure name</param>
        ///         ''' <param name="spValue">Stored procedure parameter values</param>
        ///         ''' <returns>SQL Command</returns>
        ///         ''' <exception cref="Exception"></exception>
        public SqlCommand GetSPSQLCom(string spName, int EXTRADB, params object[] spValue)
        {
            ReadStoredprocedure(spName, EXTRADB, spValue);

            try
            {
                return cmd;
            }
            catch (Exception ex)
            {
                throw new Exception(ex.Message);
            }
        }
        /// <summary>
        ///         ''' Execute stored procedure and returns true or false
        ///         ''' </summary>
        ///         ''' <param name="spName">Stored procedure name</param>
        ///         ''' <param name="spValue">Stored procedure parameter values</param>
        ///         ''' <returns>True or False</returns>
        ///         ''' <exception cref="Exception"></exception>
        public bool GetSPBoolean(string spName, int EXTRADB, params object[] spValue)
        {
            ReadStoredprocedure(spName,  EXTRADB, spValue);
            DataTable dtTable = new DataTable();
            try
            {
                SqlDataAdapter sqlAdp = new SqlDataAdapter(cmd);
                sqlAdp.Fill(dtTable);
                dtTable.Dispose();
                dtTable = null;
                sqlAdp.Dispose();
                sqlAdp = null;
                cmd.Dispose();
                cmd = null;
            }
            catch (Exception ex)
            {
                throw new Exception(ex.Message);
            }
            return true;
        }
       


        
      
       
    }
}
