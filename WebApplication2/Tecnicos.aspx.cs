using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication2.Logic;
using WebApplication2.Models;

namespace WebApplication2
{
    public partial class Tecnicos : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Usuario"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                CargarTecnicos();
            }
        }

        private void CargarTecnicos()
        {
            try
            {
                gvTecnicos.DataSource = TecnicoBLL.Consultar();
                gvTecnicos.DataBind();
            }
            catch (Exception ex)
            {
                MostrarMensaje("Error al cargar técnicos: " + ex.Message, "danger");
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            try
            {
                Tecnico tecnico = new Tecnico
                {
                    TecnicoID = Convert.ToInt32(hfTecnicoID.Value),
                    Nombre = txtNombre.Text.Trim(),
                    Especialidad = txtEspecialidad.Text.Trim()
                };

                if (tecnico.TecnicoID == 0)
                {
                    TecnicoBLL.Crear(tecnico);
                    MostrarMensaje("Técnico creado exitosamente", "success");
                }
                else
                {
                    TecnicoBLL.Modificar(tecnico);
                    MostrarMensaje("Técnico modificado exitosamente", "success");
                }

                LimpiarFormulario();
                CargarTecnicos();
            }
            catch (Exception ex)
            {
                MostrarMensaje("Error: " + ex.Message, "danger");
            }
        }

        protected void gvTecnicos_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int tecnicoID = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "Editar")
            {
                try
                {
                    Tecnico tecnico = TecnicoBLL.ConsultarPorID(tecnicoID);
                    if (tecnico != null)
                    {
                        hfTecnicoID.Value = tecnico.TecnicoID.ToString();
                        txtNombre.Text = tecnico.Nombre;
                        txtEspecialidad.Text = tecnico.Especialidad;
                        lblTitulo.Text = "Editar Técnico";
                    }
                }
                catch (Exception ex)
                {
                    MostrarMensaje("Error al cargar técnico: " + ex.Message, "danger");
                }
            }
            else if (e.CommandName == "Eliminar")
            {
                try
                {
                    TecnicoBLL.Borrar(tecnicoID);
                    MostrarMensaje("Técnico eliminado exitosamente", "success");
                    CargarTecnicos();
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
            hfTecnicoID.Value = "0";
            txtNombre.Text = "";
            txtEspecialidad.Text = "";
            lblTitulo.Text = "Nuevo Técnico";
        }

        private void MostrarMensaje(string mensaje, string tipo)
        {
            pnlMensaje.Visible = true;
            lblMensaje.Text = mensaje;
            pnlMensaje.CssClass = $"alert alert-{tipo}";
        }
    }
}
