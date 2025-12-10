<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DetallesReparacion.aspx.cs" Inherits="WebApplication2.DetallesReparacion" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Gestión de Detalles de Reparación</title>
    <link href="Content/Styles.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <div class="header-content">
                <h1>Detalles de Reparación</h1>
                <div class="user-info">
                    <asp:Button ID="btnVolver" runat="server" Text="← Volver" CssClass="btn btn-secondary" OnClick="btnVolver_Click" />
                </div>
            </div>
        </div>
        <div class="container">
            <asp:Panel ID="pnlMensaje" runat="server" Visible="false" CssClass="alert"><asp:Label ID="lblMensaje" runat="server"></asp:Label></asp:Panel>
            <div class="card">
                <div class="card-header"><h2><asp:Label ID="lblTitulo" runat="server" Text="Nuevo Detalle"></asp:Label></h2></div>
                <div class="card-body">
                    <asp:HiddenField ID="hfDetalleID" runat="server" Value="0" />
                    <div class="form-group">
                        <label>Reparación *</label>
                        <asp:DropDownList ID="ddlReparacion" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label>Descripción *</label>
                        <asp:TextBox ID="txtDescripcion" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Descripción del trabajo realizado" />
                        <asp:RequiredFieldValidator ID="rfvDescripcion" runat="server" ControlToValidate="txtDescripcion" 
                            ErrorMessage="La descripción es requerida" ForeColor="Red" Display="Dynamic" ValidationGroup="Detalle" />
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label>Fecha Inicio *</label>
                            <asp:TextBox ID="txtFechaInicio" runat="server" CssClass="form-control" TextMode="Date" />
                            <asp:RequiredFieldValidator ID="rfvFechaInicio" runat="server" ControlToValidate="txtFechaInicio" 
                                ErrorMessage="La fecha de inicio es requerida" ForeColor="Red" Display="Dynamic" ValidationGroup="Detalle" />
                        </div>
                        <div class="form-group">
                            <label>Fecha Fin</label>
                            <asp:TextBox ID="txtFechaFin" runat="server" CssClass="form-control" TextMode="Date" />
                        </div>
                    </div>
                    <div class="form-actions">
                        <asp:Button ID="btnGuardar" runat="server" Text="Guardar" CssClass="btn btn-primary" OnClick="btnGuardar_Click" ValidationGroup="Detalle" />
                        <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" CssClass="btn btn-secondary" OnClick="btnCancelar_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>
            <div class="card">
                <div class="card-header"><h2>Lista de Detalles de Reparación</h2></div>
                <div class="card-body">
                    <asp:GridView ID="gvDetalles" runat="server" CssClass="grid-view" AutoGenerateColumns="False" 
                        OnRowCommand="gvDetalles_RowCommand" DataKeyNames="DetalleID">
                        <Columns>
                            <asp:BoundField DataField="DetalleID" HeaderText="ID" />
                            <asp:BoundField DataField="TipoEquipo" HeaderText="Tipo Equipo" />
                            <asp:BoundField DataField="Modelo" HeaderText="Modelo" />
                            <asp:BoundField DataField="Descripcion" HeaderText="Descripción" />
                            <asp:BoundField DataField="FechaInicio" HeaderText="Fecha Inicio" DataFormatString="{0:dd/MM/yyyy}" />
                            <asp:BoundField DataField="FechaFin" HeaderText="Fecha Fin" DataFormatString="{0:dd/MM/yyyy}" NullDisplayText="En proceso" />
                            <asp:BoundField DataField="EstadoReparacion" HeaderText="Estado" />
                            <asp:TemplateField HeaderText="Acciones">
                                <ItemTemplate>
                                    <asp:Button ID="btnEditar" runat="server" Text="Editar" CommandName="Editar" 
                                        CommandArgument='<%# Eval("DetalleID") %>' CssClass="btn-grid btn-edit" CausesValidation="false" />
                                    <asp:Button ID="btnEliminar" runat="server" Text="Eliminar" CommandName="Eliminar" 
                                        CommandArgument='<%# Eval("DetalleID") %>' CssClass="btn-grid btn-delete" 
                                        OnClientClick="return confirm('¿Está seguro?');" CausesValidation="false" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataTemplate><div style="text-align: center; padding: 20px;">No hay detalles registrados</div></EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
