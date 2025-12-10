<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reparaciones.aspx.cs" Inherits="WebApplication2.Reparaciones" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Gestión de Reparaciones</title>
    <link href="Content/Styles.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <div class="header-content">
                <h1>Gestión de Reparaciones</h1>
                <div class="user-info">
                    <asp:Button ID="btnVolver" runat="server" Text="← Volver" CssClass="btn btn-secondary" OnClick="btnVolver_Click" />
                </div>
            </div>
        </div>
        <div class="container">
            <asp:Panel ID="pnlMensaje" runat="server" Visible="false" CssClass="alert"><asp:Label ID="lblMensaje" runat="server"></asp:Label></asp:Panel>
            <div class="card">
                <div class="card-header"><h2><asp:Label ID="lblTitulo" runat="server" Text="Nueva Reparación"></asp:Label></h2></div>
                <div class="card-body">
                    <asp:HiddenField ID="hfReparacionID" runat="server" Value="0" />
                    <div class="form-group">
                        <label>Equipo *</label>
                        <asp:DropDownList ID="ddlEquipo" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label>Fecha Solicitud *</label>
                            <asp:TextBox ID="txtFechaSolicitud" runat="server" CssClass="form-control" TextMode="Date" />
                        </div>
                        <div class="form-group">
                            <label>Estado *</label>
                            <asp:DropDownList ID="ddlEstado" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Pendiente" Value="Pendiente" Selected="True" />
                                <asp:ListItem Text="En Proceso" Value="En Proceso" />
                                <asp:ListItem Text="Completada" Value="Completada" />
                                <asp:ListItem Text="Cancelada" Value="Cancelada" />
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="form-actions">
                        <asp:Button ID="btnGuardar" runat="server" Text="Guardar" CssClass="btn btn-primary" OnClick="btnGuardar_Click" />
                        <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" CssClass="btn btn-secondary" OnClick="btnCancelar_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>
            <div class="card">
                <div class="card-header"><h2>Lista de Reparaciones</h2></div>
                <div class="card-body">
                    <asp:GridView ID="gvReparaciones" runat="server" CssClass="grid-view" AutoGenerateColumns="False" 
                        OnRowCommand="gvReparaciones_RowCommand" DataKeyNames="ReparacionID">
                        <Columns>
                            <asp:BoundField DataField="ReparacionID" HeaderText="ID" />
                            <asp:BoundField DataField="TipoEquipo" HeaderText="Tipo Equipo" />
                            <asp:BoundField DataField="Modelo" HeaderText="Modelo" />
                            <asp:BoundField DataField="NombreUsuario" HeaderText="Cliente" />
                            <asp:BoundField DataField="FechaSolicitud" HeaderText="Fecha Solicitud" DataFormatString="{0:dd/MM/yyyy}" />
                            <asp:BoundField DataField="Estado" HeaderText="Estado" />
                            <asp:TemplateField HeaderText="Acciones">
                                <ItemTemplate>
                                    <asp:Button ID="btnEditar" runat="server" Text="Editar" CommandName="Editar" 
                                        CommandArgument='<%# Eval("ReparacionID") %>' CssClass="btn-grid btn-edit" CausesValidation="false" />
                                    <asp:Button ID="btnEliminar" runat="server" Text="Eliminar" CommandName="Eliminar" 
                                        CommandArgument='<%# Eval("ReparacionID") %>' CssClass="btn-grid btn-delete" 
                                        OnClientClick="return confirm('¿Está seguro de eliminar esta reparación?');" CausesValidation="false" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataTemplate><div style="text-align: center; padding: 20px;">No hay reparaciones registradas</div></EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
