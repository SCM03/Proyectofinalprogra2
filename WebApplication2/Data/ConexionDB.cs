using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace WebApplication2.Data
{
    public class ConexionDB
    {
        private static string connectionString = ConfigurationManager.ConnectionStrings["SistemaMantenimiento"].ConnectionString;

        public static SqlConnection GetConnection()
        {
            return new SqlConnection(connectionString);
        }

        public static DataTable ExecuteQuery(string sqlOrProcedure, SqlParameter[] parameters = null, bool isStoredProcedure = true)
        {
            DataTable dt = new DataTable();

            try
            {
                using (SqlConnection conn = GetConnection())
                {
                    using (SqlCommand cmd = new SqlCommand(sqlOrProcedure, conn))
                    {
                        cmd.CommandType = isStoredProcedure ? CommandType.StoredProcedure : CommandType.Text;

                        if (parameters != null)
                        {
                            cmd.Parameters.AddRange(parameters);
                        }

                        conn.Open();
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            da.Fill(dt);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                throw new Exception("Error al ejecutar consulta: " + ex.Message);
            }

            return dt;
        }

        public static int ExecuteNonQuery(string sqlOrProcedure, SqlParameter[] parameters = null, bool isStoredProcedure = true)
        {
            int result = 0;

            try
            {
                using (SqlConnection conn = GetConnection())
                {
                    using (SqlCommand cmd = new SqlCommand(sqlOrProcedure, conn))
                    {
                        cmd.CommandType = isStoredProcedure ? CommandType.StoredProcedure : CommandType.Text;

                        if (parameters != null)
                        {
                            cmd.Parameters.AddRange(parameters);
                        }

                        conn.Open();
                        result = cmd.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                throw new Exception("Error al ejecutar operación: " + ex.Message);
            }

            return result;
        }

        public static object ExecuteScalar(string sqlOrProcedure, SqlParameter[] parameters = null, bool isStoredProcedure = true)
        {
            object result = null;

            try
            {
                using (SqlConnection conn = GetConnection())
                {
                    using (SqlCommand cmd = new SqlCommand(sqlOrProcedure, conn))
                    {
                        cmd.CommandType = isStoredProcedure ? CommandType.StoredProcedure : CommandType.Text;

                        if (parameters != null)
                        {
                            cmd.Parameters.AddRange(parameters);
                        }

                        conn.Open();
                        result = cmd.ExecuteScalar();
                    }
                }
            }
            catch (Exception ex)
            {
                throw new Exception("Error al ejecutar operación: " + ex.Message);
            }

            return result;
        }
    }
}
