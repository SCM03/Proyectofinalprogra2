using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication2.Logic;
using WebApplication2.Models;

namespace WebApplication2
{
    public partial class Reparaciones : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Usuario"] == null) Response.Redirect("Login.aspx");
            if (!IsPostBack)
            {
                CargarEquipos();
                CargarReparaciones();
                txtFechaSolicitud.Text = DateTime.Now.ToString("yyyy-MM-dd");
            }
        }

        private void CargarEquipos()
        {
            try
            {
                var equipos = EquipoBLL.Consultar();
                ddlEquipo.DataSource = equipos;
                ddlEquipo.DataTextField = "TipoEquipo";
                ddlEquipo.DataValueField = "EquipoID";
                ddlEquipo.DataBind();
                ddlEquipo.Items.Insert(0, new ListItem("-- Seleccione --", "0"));
            }
            catch (Exception ex) { MostrarMensaje("Error al cargar equipos: " + ex.Message, "danger"); }
        }

        private void CargarReparaciones()
        {
            try
            {
                gvReparaciones.DataSource = ReparacionBLL.Consultar();
                gvReparaciones.DataBind();
            }
            catch (Exception ex) { MostrarMensaje("Error al cargar reparaciones: " + ex.Message, "danger"); }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            try
            {
                Reparacion reparacion = new Reparacion
                {
                    ReparacionID = Convert.ToInt32(hfReparacionID.Value),
                    EquipoID = Convert.ToInt32(ddlEquipo.SelectedValue),
                    FechaSolicitud = Convert.ToDateTime(txtFechaSolicitud.Text),
                    Estado = ddlEstado.SelectedValue
                };

                if (reparacion.ReparacionID == 0)
                {
                    ReparacionBLL.Crear(reparacion);
                    MostrarMensaje("Reparación creada exitosamente", "success");
                }
                else
                {
                    ReparacionBLL.Modificar(reparacion);
                    MostrarMensaje("Reparación modificada exitosamente", "success");
                }
                LimpiarFormulario();
                CargarReparaciones();
            }
            catch (Exception ex) { MostrarMensaje("Error: " + ex.Message, "danger"); }
        }

        protected void gvReparaciones_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int reparacionID = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "Editar")
            {
                try
                {
                    Reparacion reparacion = ReparacionBLL.ConsultarPorID(reparacionID);
                    if (reparacion != null)
                    {
                        hfReparacionID.Value = reparacion.ReparacionID.ToString();
                        ddlEquipo.SelectedValue = reparacion.EquipoID.ToString();
                        txtFechaSolicitud.Text = reparacion.FechaSolicitud.ToString("yyyy-MM-dd");
                        ddlEstado.SelectedValue = reparacion.Estado;
                        lblTitulo.Text = "Editar Reparación";
                    }
                }
                catch (Exception ex) { MostrarMensaje("Error al cargar reparación: " + ex.Message, "danger"); }
            }
            else if (e.CommandName == "Eliminar")
            {
                try
                {
                    ReparacionBLL.Borrar(reparacionID);
                    MostrarMensaje("Reparación eliminada exitosamente", "success");
                    CargarReparaciones();
                }
                catch (Exception ex) { MostrarMensaje("Error al eliminar: " + ex.Message, "danger"); }
            }
        }

        protected void btnCancelar_Click(object sender, EventArgs e) { LimpiarFormulario(); }
        protected void btnVolver_Click(object sender, EventArgs e) { Response.Redirect("MenuPrincipal.aspx"); }

        private void LimpiarFormulario()
        {
            hfReparacionID.Value = "0";
            ddlEquipo.SelectedValue = "0";
            txtFechaSolicitud.Text = DateTime.Now.ToString("yyyy-MM-dd");
            ddlEstado.SelectedValue = "Pendiente";
            lblTitulo.Text = "Nueva Reparación";
        }

        private void MostrarMensaje(string mensaje, string tipo)
        {
            pnlMensaje.Visible = true;
            lblMensaje.Text = mensaje;
            pnlMensaje.CssClass = $"alert alert-{tipo}";
        }
    }
}
