using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication2.Logic;
using WebApplication2.Models;

namespace WebApplication2
{
    public partial class Usuarios : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Usuario"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                CargarUsuarios();
            }
        }

        private void CargarUsuarios()
        {
            try
            {
                gvUsuarios.DataSource = UsuarioBLL.Consultar();
                gvUsuarios.DataBind();
            }
            catch (Exception ex)
            {
                MostrarMensaje("Error al cargar usuarios: " + ex.Message, "danger");
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            try
            {
                Usuario usuario = new Usuario
                {
                    UsuarioID = Convert.ToInt32(hfUsuarioID.Value),
                    Nombre = txtNombre.Text.Trim(),
                    CorreoElectronico = txtCorreo.Text.Trim(),
                    Telefono = txtTelefono.Text.Trim(),
                    Password = txtPassword.Text.Trim()
                };

                if (usuario.UsuarioID == 0)
                {
                    UsuarioBLL.Crear(usuario);
                    MostrarMensaje("Usuario creado exitosamente", "success");
                }
                else
                {
                    UsuarioBLL.Modificar(usuario);
                    MostrarMensaje("Usuario modificado exitosamente", "success");
                }

                LimpiarFormulario();
                CargarUsuarios();
            }
            catch (Exception ex)
            {
                MostrarMensaje("Error: " + ex.Message, "danger");
            }
        }

        protected void gvUsuarios_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int usuarioID = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "Editar")
            {
                try
                {
                    Usuario usuario = UsuarioBLL.ConsultarPorID(usuarioID);
                    if (usuario != null)
                    {
                        hfUsuarioID.Value = usuario.UsuarioID.ToString();
                        txtNombre.Text = usuario.Nombre;
                        txtCorreo.Text = usuario.CorreoElectronico;
                        txtTelefono.Text = usuario.Telefono;
                        txtPassword.Text = usuario.Password;
                        lblTitulo.Text = "Editar Usuario";
                    }
                }
                catch (Exception ex)
                {
                    MostrarMensaje("Error al cargar usuario: " + ex.Message, "danger");
                }
            }
            else if (e.CommandName == "Eliminar")
            {
                try
                {
                    UsuarioBLL.Borrar(usuarioID);
                    MostrarMensaje("Usuario eliminado exitosamente", "success");
                    CargarUsuarios();
                }
                catch (Exception ex)
                {
                    MostrarMensaje("Error al eliminar: " + ex.Message, "danger");
                }
            }
        }

        protected void btnCancelar_Click(object sender, EventArgs e)
        {
            LimpiarFormulario();
        }

        protected void btnVolver_Click(object sender, EventArgs e)
        {
            Response.Redirect("MenuPrincipal.aspx");
        }

        private void LimpiarFormulario()
        {
            hfUsuarioID.Value = "0";
            txtNombre.Text = "";
            txtCorreo.Text = "";
            txtTelefono.Text = "";
            txtPassword.Text = "";
            lblTitulo.Text = "Nuevo Usuario";
        }

        private void MostrarMensaje(string mensaje, string tipo)
        {
            pnlMensaje.Visible = true;
            lblMensaje.Text = mensaje;
            pnlMensaje.CssClass = $"alert alert-{tipo}";
        }
    }
}
