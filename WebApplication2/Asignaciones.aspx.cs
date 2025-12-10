using System;
using System.Web.UI.WebControls;
using WebApplication2.Logic;
using WebApplication2.Models;

namespace WebApplication2
{
    public partial class Asignaciones : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Usuario"] == null) Response.Redirect("Login.aspx");
            if (!IsPostBack)
            {
                CargarReparaciones();
                CargarTecnicos();
                CargarAsignaciones();
                txtFechaAsignacion.Text = DateTime.Now.ToString("yyyy-MM-dd");
            }
        }

        private void CargarReparaciones()
        {
            try
            {
                var reparaciones = ReparacionBLL.Consultar();
                ddlReparacion.DataSource = reparaciones;
                ddlReparacion.DataTextField = "TipoEquipo";
                ddlReparacion.DataValueField = "ReparacionID";
                ddlReparacion.DataBind();
                ddlReparacion.Items.Insert(0, new ListItem("-- Seleccione --", "0"));
            }
            catch (Exception ex) { MostrarMensaje("Error: " + ex.Message, "danger"); }
        }

        private void CargarTecnicos()
        {
            try
            {
                ddlTecnico.DataSource = TecnicoBLL.Consultar();
                ddlTecnico.DataTextField = "Nombre";
                ddlTecnico.DataValueField = "TecnicoID";
                ddlTecnico.DataBind();
                ddlTecnico.Items.Insert(0, new ListItem("-- Seleccione --", "0"));
            }
            catch (Exception ex) { MostrarMensaje("Error: " + ex.Message, "danger"); }
        }

        private void CargarAsignaciones()
        {
            try
            {
                gvAsignaciones.DataSource = AsignacionBLL.Consultar();
                gvAsignaciones.DataBind();
            }
            catch (Exception ex) { MostrarMensaje("Error: " + ex.Message, "danger"); }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            try
            {
                Asignacion asignacion = new Asignacion
                {
                    AsignacionID = Convert.ToInt32(hfAsignacionID.Value),
                    ReparacionID = Convert.ToInt32(ddlReparacion.SelectedValue),
                    TecnicoID = Convert.ToInt32(ddlTecnico.SelectedValue),
                    FechaAsignacion = Convert.ToDateTime(txtFechaAsignacion.Text)
                };

                if (asignacion.AsignacionID == 0)
                {
                    AsignacionBLL.Crear(asignacion);
                    MostrarMensaje("Asignación creada exitosamente", "success");
                }
                else
                {
                    AsignacionBLL.Modificar(asignacion);
                    MostrarMensaje("Asignación modificada exitosamente", "success");
                }
                LimpiarFormulario();
                CargarAsignaciones();
            }
            catch (Exception ex) { MostrarMensaje("Error: " + ex.Message, "danger"); }
        }

        protected void gvAsignaciones_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int asignacionID = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "Editar")
            {
                try
                {
                    Asignacion asignacion = AsignacionBLL.ConsultarPorID(asignacionID);
                    if (asignacion != null)
                    {
                        hfAsignacionID.Value = asignacion.AsignacionID.ToString();
                        ddlReparacion.SelectedValue = asignacion.ReparacionID.ToString();
                        ddlTecnico.SelectedValue = asignacion.TecnicoID.ToString();
                        txtFechaAsignacion.Text = asignacion.FechaAsignacion.ToString("yyyy-MM-dd");
                        lblTitulo.Text = "Editar Asignación";
                    }
                }
                catch (Exception ex) { MostrarMensaje("Error: " + ex.Message, "danger"); }
            }
            else if (e.CommandName == "Eliminar")
            {
                try
                {
                    AsignacionBLL.Borrar(asignacionID);
                    MostrarMensaje("Asignación eliminada exitosamente", "success");
                    CargarAsignaciones();
                }
                catch (Exception ex) { MostrarMensaje("Error: " + ex.Message, "danger"); }
            }
        }

        protected void btnCancelar_Click(object sender, EventArgs e) { LimpiarFormulario(); }
        protected void btnVolver_Click(object sender, EventArgs e) { Response.Redirect("MenuPrincipal.aspx"); }

        private void LimpiarFormulario()
        {
            hfAsignacionID.Value = "0";
            ddlReparacion.SelectedValue = "0";
            ddlTecnico.SelectedValue = "0";
            txtFechaAsignacion.Text = DateTime.Now.ToString("yyyy-MM-dd");
            lblTitulo.Text = "Nueva Asignación";
        }

        private void MostrarMensaje(string mensaje, string tipo)
        {
            pnlMensaje.Visible = true;
            lblMensaje.Text = mensaje;
            pnlMensaje.CssClass = $"alert alert-{tipo}";
        }
    }
}
