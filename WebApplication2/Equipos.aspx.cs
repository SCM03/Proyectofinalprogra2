using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication2.Logic;
using WebApplication2.Models;

namespace WebApplication2
{
    public partial class Equipos : System.Web.UI.Page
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
                CargarEquipos();
            }
        }

        private void CargarUsuarios()
        {
            try
            {
                ddlUsuario.DataSource = UsuarioBLL.Consultar();
                ddlUsuario.DataBind();
                ddlUsuario.Items.Insert(0, new ListItem("-- Seleccione --", "0"));
            }
            catch (Exception ex)
            {
                MostrarMensaje("Error al cargar usuarios: " + ex.Message, "danger");
            }
        }

        private void CargarEquipos()
        {
            try
            {
                gvEquipos.DataSource = EquipoBLL.Consultar();
                gvEquipos.DataBind();
            }
            catch (Exception ex)
            {
                MostrarMensaje("Error al cargar equipos: " + ex.Message, "danger");
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            try
            {
                Equipo equipo = new Equipo
                {
                    EquipoID = Convert.ToInt32(hfEquipoID.Value),
                    TipoEquipo = txtTipoEquipo.Text.Trim(),
                    Modelo = txtModelo.Text.Trim(),
                    UsuarioID = Convert.ToInt32(ddlUsuario.SelectedValue)
                };

                if (equipo.EquipoID == 0)
                {
                    EquipoBLL.Crear(equipo);
                    MostrarMensaje("Equipo creado exitosamente", "success");
                }
                else
                {
                    EquipoBLL.Modificar(equipo);
                    MostrarMensaje("Equipo modificado exitosamente", "success");
                }

                LimpiarFormulario();
                CargarEquipos();
            }
            catch (Exception ex)
            {
                MostrarMensaje("Error: " + ex.Message, "danger");
            }
        }

        protected void gvEquipos_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int equipoID = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "Editar")
            {
                try
                {
                    Equipo equipo = EquipoBLL.ConsultarPorID(equipoID);
                    if (equipo != null)
                    {
                        hfEquipoID.Value = equipo.EquipoID.ToString();
                        txtTipoEquipo.Text = equipo.TipoEquipo;
                        txtModelo.Text = equipo.Modelo;
                        ddlUsuario.SelectedValue = equipo.UsuarioID.ToString();
                        lblTitulo.Text = "Editar Equipo";
                    }
                }
                catch (Exception ex)
                {
                    MostrarMensaje("Error al cargar equipo: " + ex.Message, "danger");
                }
            }
            else if (e.CommandName == "Eliminar")
            {
                try
                {
                    EquipoBLL.Borrar(equipoID);
                    MostrarMensaje("Equipo eliminado exitosamente", "success");
                    CargarEquipos();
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
            hfEquipoID.Value = "0";
            txtTipoEquipo.Text = "";
            txtModelo.Text = "";
            ddlUsuario.SelectedValue = "0";
            lblTitulo.Text = "Nuevo Equipo";
        }

        private void MostrarMensaje(string mensaje, string tipo)
        {
            pnlMensaje.Visible = true;
            lblMensaje.Text = mensaje;
            pnlMensaje.CssClass = $"alert alert-{tipo}";
        }
    }
}
