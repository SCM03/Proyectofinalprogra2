using System;
using System.Web.UI.WebControls;
using WebApplication2.Logic;
using WebApplication2.Models;

namespace WebApplication2
{
    public partial class DetallesReparacion : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Usuario"] == null) Response.Redirect("Login.aspx");
            if (!IsPostBack)
            {
                CargarReparaciones();
                CargarDetalles();
                txtFechaInicio.Text = DateTime.Now.ToString("yyyy-MM-dd");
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
            catch (Exception ex) { MostrarMensaje("Error al cargar reparaciones: " + ex.Message, "danger"); }
        }

        private void CargarDetalles()
        {
            try
            {
                gvDetalles.DataSource = DetalleReparacionBLL.Consultar();
                gvDetalles.DataBind();
            }
            catch (Exception ex) { MostrarMensaje("Error al cargar detalles: " + ex.Message, "danger"); }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            try
            {
                DetalleReparacion detalle = new DetalleReparacion
                {
                    DetalleID = Convert.ToInt32(hfDetalleID.Value),
                    ReparacionID = Convert.ToInt32(ddlReparacion.SelectedValue),
                    Descripcion = txtDescripcion.Text.Trim(),
                    FechaInicio = Convert.ToDateTime(txtFechaInicio.Text),
                    FechaFin = string.IsNullOrEmpty(txtFechaFin.Text) ? (DateTime?)null : Convert.ToDateTime(txtFechaFin.Text)
                };

                if (detalle.DetalleID == 0)
                {
                    DetalleReparacionBLL.Crear(detalle);
                    MostrarMensaje("Detalle creado exitosamente", "success");
                }
                else
                {
                    DetalleReparacionBLL.Modificar(detalle);
                    MostrarMensaje("Detalle modificado exitosamente", "success");
                }
                LimpiarFormulario();
                CargarDetalles();
            }
            catch (Exception ex) { MostrarMensaje("Error: " + ex.Message, "danger"); }
        }

        protected void gvDetalles_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int detalleID = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "Editar")
            {
                try
                {
                    DetalleReparacion detalle = DetalleReparacionBLL.ConsultarPorID(detalleID);
                    if (detalle != null)
                    {
                        hfDetalleID.Value = detalle.DetalleID.ToString();
                        ddlReparacion.SelectedValue = detalle.ReparacionID.ToString();
                        txtDescripcion.Text = detalle.Descripcion;
                        txtFechaInicio.Text = detalle.FechaInicio.ToString("yyyy-MM-dd");
                        txtFechaFin.Text = detalle.FechaFin?.ToString("yyyy-MM-dd") ?? "";
                        lblTitulo.Text = "Editar Detalle";
                    }
                }
                catch (Exception ex) { MostrarMensaje("Error al cargar detalle: " + ex.Message, "danger"); }
            }
            else if (e.CommandName == "Eliminar")
            {
                try
                {
                    DetalleReparacionBLL.Borrar(detalleID);
                    MostrarMensaje("Detalle eliminado exitosamente", "success");
                    CargarDetalles();
                }
                catch (Exception ex) { MostrarMensaje("Error al eliminar: " + ex.Message, "danger"); }
            }
        }

        protected void btnCancelar_Click(object sender, EventArgs e) { LimpiarFormulario(); }
        protected void btnVolver_Click(object sender, EventArgs e) { Response.Redirect("MenuPrincipal.aspx"); }

        private void LimpiarFormulario()
        {
            hfDetalleID.Value = "0";
            ddlReparacion.SelectedValue = "0";
            txtDescripcion.Text = "";
            txtFechaInicio.Text = DateTime.Now.ToString("yyyy-MM-dd");
            txtFechaFin.Text = "";
            lblTitulo.Text = "Nuevo Detalle";
        }

        private void MostrarMensaje(string mensaje, string tipo)
        {
            pnlMensaje.Visible = true;
            lblMensaje.Text = mensaje;
            pnlMensaje.CssClass = $"alert alert-{tipo}";
        }
    }
}
