<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Equipos.aspx.cs" Inherits="WebApplication2.Equipos" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Gestión de Equipos</title>
    <link href="Content/Styles.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <div class="header-content">
                <h1>Gestión de Equipos</h1>
                <div class="user-info">
                    <asp:Button ID="btnVolver" runat="server" Text="← Volver" CssClass="btn btn-secondary" OnClick="btnVolver_Click" />
                </div>
            </div>
        </div>

        <div class="container">
            <asp:Panel ID="pnlMensaje" runat="server" Visible="false" CssClass="alert">
                <asp:Label ID="lblMensaje" runat="server"></asp:Label>
            </asp:Panel>

            <div class="card">
                <div class="card-header">
                    <h2><asp:Label ID="lblTitulo" runat="server" Text="Nuevo Equipo"></asp:Label></h2>
                </div>
                <div class="card-body">
                    <asp:HiddenField ID="hfEquipoID" runat="server" Value="0" />
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label>Tipo de Equipo *</label>
                            <asp:TextBox ID="txtTipoEquipo" runat="server" CssClass="form-control" placeholder="Laptop, PC, Impresora, etc." />
                            <asp:RequiredFieldValidator ID="rfvTipoEquipo" runat="server" ControlToValidate="txtTipoEquipo" 
                                ErrorMessage="El tipo de equipo es requerido" ForeColor="Red" Display="Dynamic" ValidationGroup="Equipo" />
                        </div>

                        <div class="form-group">
                            <label>Modelo *</label>
                            <asp:TextBox ID="txtModelo" runat="server" CssClass="form-control" placeholder="Modelo del equipo" />
                            <asp:RequiredFieldValidator ID="rfvModelo" runat="server" ControlToValidate="txtModelo" 
                                ErrorMessage="El modelo es requerido" ForeColor="Red" Display="Dynamic" ValidationGroup="Equipo" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Usuario Propietario *</label>
                        <asp:DropDownList ID="ddlUsuario" runat="server" CssClass="form-control" DataTextField="Nombre" DataValueField="UsuarioID">
                        </asp:DropDownList>
                    </div>

                    <div class="form-actions">
                        <asp:Button ID="btnGuardar" runat="server" Text="Guardar" CssClass="btn btn-primary" OnClick="btnGuardar_Click" ValidationGroup="Equipo" />
                        <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" CssClass="btn btn-secondary" OnClick="btnCancelar_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>

            <div class="card">
                <div class="card-header">
                    <h2>Lista de Equipos</h2>
                </div>
                <div class="card-body">
                    <asp:GridView ID="gvEquipos" runat="server" CssClass="grid-view" AutoGenerateColumns="False" 
                        OnRowCommand="gvEquipos_RowCommand" DataKeyNames="EquipoID">
                        <Columns>
                            <asp:BoundField DataField="EquipoID" HeaderText="ID" />
                            <asp:BoundField DataField="TipoEquipo" HeaderText="Tipo" />
                            <asp:BoundField DataField="Modelo" HeaderText="Modelo" />
                            <asp:BoundField DataField="NombreUsuario" HeaderText="Propietario" />
                            <asp:TemplateField HeaderText="Acciones">
                                <ItemTemplate>
                                    <asp:Button ID="btnEditar" runat="server" Text="Editar" CommandName="Editar" 
                                        CommandArgument='<%# Eval("EquipoID") %>' CssClass="btn-grid btn-edit" CausesValidation="false" />
                                    <asp:Button ID="btnEliminar" runat="server" Text="Eliminar" CommandName="Eliminar" 
                                        CommandArgument='<%# Eval("EquipoID") %>' CssClass="btn-grid btn-delete" 
                                        OnClientClick="return confirm('¿Está seguro de eliminar este equipo?');" CausesValidation="false" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataTemplate>
                            <div style="text-align: center; padding: 20px;">No hay equipos registrados</div>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
