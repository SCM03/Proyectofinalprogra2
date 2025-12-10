using System;
using System.Web;
using System.Web.UI;

namespace WebApplication2
{
    public partial class MenuPrincipal : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Verificar que el usuario haya iniciado sesión
            if (Session["Usuario"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                lblNombreUsuario.Text = Session["Usuario"]?.ToString() ?? "Usuario";
            }
        }

        protected void btnUsuarios_Click(object sender, EventArgs e)
        {
            Response.Redirect("Usuarios.aspx");
        }

        protected void btnEquipos_Click(object sender, EventArgs e)
        {
            Response.Redirect("Equipos.aspx");
        }

        protected void btnTecnicos_Click(object sender, EventArgs e)
        {
            Response.Redirect("Tecnicos.aspx");
        }

        protected void btnReparaciones_Click(object sender, EventArgs e)
        {
            Response.Redirect("Reparaciones.aspx");
        }

        protected void btnAsignaciones_Click(object sender, EventArgs e)
        {
            Response.Redirect("Asignaciones.aspx");
        }

        protected void btnDetalles_Click(object sender, EventArgs e)
        {
            Response.Redirect("DetallesReparacion.aspx");
        }

        protected void btnCerrarSesion_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}
