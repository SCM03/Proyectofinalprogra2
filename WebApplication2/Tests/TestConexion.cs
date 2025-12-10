using System;
using System.Data.SqlClient;

namespace WebApplication2.Tests
{
    public class TestConexion
    {
        public static void ProbarConexion()
        {
            // Prueba 1: Con doble barra
            string conn1 = "Data Source=EVERTZARELLANO\\\\SQLEXPRESS;Initial Catalog=ProyectoFinal2;Integrated Security=True";
            
            // Prueba 2: Con punto
            string conn2 = "Data Source=.\\\\SQLEXPRESS;Initial Catalog=ProyectoFinal2;Integrated Security=True";
            
            // Prueba 3: Con localhost
            string conn3 = "Data Source=localhost\\\\SQLEXPRESS;Initial Catalog=ProyectoFinal2;Integrated Security=True";

            ProbarCadena("EVERTZARELLANO\\\\SQLEXPRESS", conn1);
            ProbarCadena(".\\\\SQLEXPRESS", conn2);
            ProbarCadena("localhost\\\\SQLEXPRESS", conn3);
        }

        private static void ProbarCadena(string nombre, string connectionString)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    Console.WriteLine($"? ÉXITO - Conexión con {nombre}");
                    Console.WriteLine($"   Versión SQL: {conn.ServerVersion}");
                    conn.Close();
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine($"? ERROR - Conexión con {nombre}");
                Console.WriteLine($"   {ex.Message}");
            }
        }
    }
}
