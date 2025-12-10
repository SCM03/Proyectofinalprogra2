using System;
using System.Web;
using System.Web.UI;
using WebApplication2.Logic;
using WebApplication2.Models;

namespace WebApplication2
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Si ya hay sesión activa, redirigir al menú principal
                if (Session["Usuario"] != null)
                {
                    Response.Redirect("MenuPrincipal.aspx");
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                string nombre = txtUsuario.Text.Trim();
                string password = txtContrasena.Text.Trim();

                Usuario usuario = UsuarioBLL.ValidarLogin(nombre, password);

                if (usuario != null)
                {
                    // Guardar información del usuario en la sesión
                    Session["Usuario"] = usuario.Nombre;
                    Session["UsuarioID"] = usuario.UsuarioID;
                    Session["Correo"] = usuario.CorreoElectronico;

                    // Redirigir al menú principal
                    Response.Redirect("MenuPrincipal.aspx");
                }
                else
                {
                    MostrarMensaje("Usuario o contraseña incorrectos", "danger");
                }
            }
            catch (Exception ex)
            {
                MostrarMensaje("Error: " + ex.Message, "danger");
            }
        }

        private void MostrarMensaje(string mensaje, string tipo)
        {
            pnlMensaje.Visible = true;
            lblMensaje.Text = mensaje;
            pnlMensaje.CssClass = $"alert alert-{tipo}";
        }
    }
}
