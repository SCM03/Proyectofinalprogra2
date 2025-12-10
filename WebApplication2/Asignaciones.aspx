<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Asignaciones.aspx.cs" Inherits="WebApplication2.Asignaciones" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Gestión de Asignaciones</title>
    <link href="Content/Styles.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <div class="header-content">
                <h1>Gestión de Asignaciones</h1>
                <div class="user-info">
                    <asp:Button ID="btnVolver" runat="server" Text="← Volver" CssClass="btn btn-secondary" OnClick="btnVolver_Click" />
                </div>
            </div>
        </div>
        <div class="container">
            <asp:Panel ID="pnlMensaje" runat="server" Visible="false" CssClass="alert"><asp:Label ID="lblMensaje" runat="server"></asp:Label></asp:Panel>
            <div class="card">
                <div class="card-header"><h2><asp:Label ID="lblTitulo" runat="server" Text="Nueva Asignación"></asp:Label></h2></div>
                <div class="card-body">
                    <asp:HiddenField ID="hfAsignacionID" runat="server" Value="0" />
                    <div class="form-row">
                        <div class="form-group">
                            <label>Reparación *</label>
                            <asp:DropDownList ID="ddlReparacion" runat="server" CssClass="form-control"></asp:DropDownList>
                        </div>
                        <div class="form-group">
                            <label>Técnico *</label>
                            <asp:DropDownList ID="ddlTecnico" runat="server" CssClass="form-control"></asp:DropDownList>
                        </div>
                    </div>
                    <div class="form-group">
                        <label>Fecha Asignación *</label>
                        <asp:TextBox ID="txtFechaAsignacion" runat="server" CssClass="form-control" TextMode="Date" />
                    </div>
                    <div class="form-actions">
                        <asp:Button ID="btnGuardar" runat="server" Text="Guardar" CssClass="btn btn-primary" OnClick="btnGuardar_Click" />
                        <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" CssClass="btn btn-secondary" OnClick="btnCancelar_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>
            <div class="card">
                <div class="card-header"><h2>Lista de Asignaciones</h2></div>
                <div class="card-body">
                    <asp:GridView ID="gvAsignaciones" runat="server" CssClass="grid-view" AutoGenerateColumns="False" 
                        OnRowCommand="gvAsignaciones_RowCommand" DataKeyNames="AsignacionID">
                        <Columns>
                            <asp:BoundField DataField="AsignacionID" HeaderText="ID" />
                            <asp:BoundField DataField="TipoEquipo" HeaderText="Tipo Equipo" />
                            <asp:BoundField DataField="Modelo" HeaderText="Modelo" />
                            <asp:BoundField DataField="NombreTecnico" HeaderText="Técnico" />
                            <asp:BoundField DataField="Especialidad" HeaderText="Especialidad" />
                            <asp:BoundField DataField="FechaAsignacion" HeaderText="Fecha" DataFormatString="{0:dd/MM/yyyy}" />
                            <asp:BoundField DataField="EstadoReparacion" HeaderText="Estado" />
                            <asp:TemplateField HeaderText="Acciones">
                                <ItemTemplate>
                                    <asp:Button ID="btnEditar" runat="server" Text="Editar" CommandName="Editar" 
                                        CommandArgument='<%# Eval("AsignacionID") %>' CssClass="btn-grid btn-edit" CausesValidation="false" />
                                    <asp:Button ID="btnEliminar" runat="server" Text="Eliminar" CommandName="Eliminar" 
                                        CommandArgument='<%# Eval("AsignacionID") %>' CssClass="btn-grid btn-delete" 
                                        OnClientClick="return confirm('¿Está seguro?');" CausesValidation="false" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataTemplate><div style="text-align: center; padding: 20px;">No hay asignaciones registradas</div></EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
