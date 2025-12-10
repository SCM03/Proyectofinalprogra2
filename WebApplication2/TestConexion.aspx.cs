using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Text;

namespace WebApplication2
{
    public partial class TestConexion : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnTestAll_Click(object sender, EventArgs e)
        {
            StringBuilder sb = new StringBuilder();
            sb.Append("<h2>?? Pruebas de Conexión</h2>");

            // Cadenas de conexión a probar
            string[] connectionStrings = new string[]
            {
                "Data Source=EVERTZARELLANO\\SQLEXPRESS;Initial Catalog=ProyectoFinal2;Integrated Security=True;Timeout=5",
                "Data Source=.\\SQLEXPRESS;Initial Catalog=ProyectoFinal2;Integrated Security=True;Timeout=5",
                "Data Source=localhost\\SQLEXPRESS;Initial Catalog=ProyectoFinal2;Integrated Security=True;Timeout=5",
                "Data Source=(local)\\SQLEXPRESS;Initial Catalog=ProyectoFinal2;Integrated Security=True;Timeout=5",
                "Data Source=EVERTZARELLANO;Initial Catalog=ProyectoFinal2;Integrated Security=True;Timeout=5"
            };

            string[] nombres = new string[]
            {
                "EVERTZARELLANO\\SQLEXPRESS",
                ".\\SQLEXPRESS",
                "localhost\\SQLEXPRESS",
                "(local)\\SQLEXPRESS",
                "EVERTZARELLANO (sin instancia)"
            };

            for (int i = 0; i < connectionStrings.Length; i++)
            {
                ProbarConexion(sb, nombres[i], connectionStrings[i]);
            }

            // Probar SistemaReparaciones
            sb.Append("<hr/><h3>?? Probando con SistemaReparaciones:</h3>");
            string connReparaciones = "Data Source=EVERTZARELLANO\\SQLEXPRESS;Initial Catalog=SistemaReparaciones;Integrated Security=True;Timeout=5";
            ProbarConexion(sb, "SistemaReparaciones", connReparaciones);

            litResultados.Text = sb.ToString();
        }

        protected void btnTestWebConfig_Click(object sender, EventArgs e)
        {
            StringBuilder sb = new StringBuilder();
            sb.Append("<h2>?? Configuración de Web.config</h2>");

            try
            {
                // Probar conexión desde Web.config
                string connString = ConfigurationManager.ConnectionStrings["SistemaReparaciones"]?.ConnectionString;
                
                if (string.IsNullOrEmpty(connString))
                {
                    sb.Append("<div class='test-result error'>");
                    sb.Append("<strong>? ERROR:</strong> No se encontró la cadena de conexión 'SistemaReparaciones' en Web.config");
                    sb.Append("</div>");
                }
                else
                {
                    sb.Append("<div class='test-result info'>");
                    sb.Append("<strong>?? Cadena de conexión encontrada:</strong><br/>");
                    sb.Append($"<pre>{connString}</pre>");
                    sb.Append("</div>");

                    ProbarConexion(sb, "Web.config (SistemaReparaciones)", connString);
                }

                // Probar SistemaMantenimiento también
                string connMant = ConfigurationManager.ConnectionStrings["SistemaMantenimiento"]?.ConnectionString;
                if (!string.IsNullOrEmpty(connMant))
                {
                    sb.Append("<hr/>");
                    sb.Append("<div class='test-result info'>");
                    sb.Append("<strong>?? SistemaMantenimiento encontrada:</strong><br/>");
                    sb.Append($"<pre>{connMant}</pre>");
                    sb.Append("</div>");
                    
                    ProbarConexion(sb, "Web.config (SistemaMantenimiento)", connMant);
                }
            }
            catch (Exception ex)
            {
                sb.Append("<div class='test-result error'>");
                sb.Append($"<strong>? ERROR al leer Web.config:</strong><br/>{ex.Message}");
                sb.Append("</div>");
            }

            litResultados.Text = sb.ToString();
        }

        private void ProbarConexion(StringBuilder sb, string nombre, string connectionString)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    
                    // Obtener información del servidor
                    string serverVersion = conn.ServerVersion;
                    string database = conn.Database;
                    string dataSource = conn.DataSource;

                    sb.Append("<div class='test-result success'>");
                    sb.Append($"<strong>? ÉXITO: {nombre}</strong><br/>");
                    sb.Append($"??? Servidor: {dataSource}<br/>");
                    sb.Append($"?? Base de datos: {database}<br/>");
                    sb.Append($"?? Versión SQL: {serverVersion}<br/>");
                    
                    // Probar una consulta simple
                    using (SqlCommand cmd = new SqlCommand("SELECT @@VERSION AS Version, GETDATE() AS FechaHora", conn))
                    {
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                sb.Append($"? Fecha/Hora servidor: {reader["FechaHora"]}<br/>");
                            }
                        }
                    }
                    
                    sb.Append("</div>");
                }
            }
            catch (Exception ex)
            {
                sb.Append("<div class='test-result error'>");
                sb.Append($"<strong>? ERROR: {nombre}</strong><br/>");
                sb.Append($"Mensaje: {ex.Message}<br/>");
                
                if (ex.InnerException != null)
                {
                    sb.Append($"Detalle: {ex.InnerException.Message}<br/>");
                }
                
                sb.Append("</div>");
            }
        }
    }
}
