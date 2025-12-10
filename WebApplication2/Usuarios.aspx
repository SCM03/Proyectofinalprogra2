<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Usuarios.aspx.cs" Inherits="WebApplication2.Usuarios" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Gestión de Usuarios</title>
    <link href="Content/Styles.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <div class="header-content">
                <h1>Gestión de Usuarios</h1>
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
                    <h2><asp:Label ID="lblTitulo" runat="server" Text="Nuevo Usuario"></asp:Label></h2>
                </div>
                <div class="card-body">
                    <asp:HiddenField ID="hfUsuarioID" runat="server" Value="0" />
                    
                    <div class="form-group">
                        <label>Nombre *</label>
                        <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" placeholder="Nombre completo" />
                        <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="txtNombre" 
                            ErrorMessage="El nombre es requerido" ForeColor="Red" Display="Dynamic" ValidationGroup="Usuario" />
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label>Correo Electrónico *</label>
                            <asp:TextBox ID="txtCorreo" runat="server" CssClass="form-control" TextMode="Email" placeholder="correo@ejemplo.com" />
                            <asp:RequiredFieldValidator ID="rfvCorreo" runat="server" ControlToValidate="txtCorreo" 
                                ErrorMessage="El correo es requerido" ForeColor="Red" Display="Dynamic" ValidationGroup="Usuario" />
                        </div>

                        <div class="form-group">
                            <label>Teléfono *</label>
                            <asp:TextBox ID="txtTelefono" runat="server" CssClass="form-control" placeholder="555-1234" />
                            <asp:RequiredFieldValidator ID="rfvTelefono" runat="server" ControlToValidate="txtTelefono" 
                                ErrorMessage="El teléfono es requerido" ForeColor="Red" Display="Dynamic" ValidationGroup="Usuario" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Contraseña *</label>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Contraseña" />
                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" 
                            ErrorMessage="La contraseña es requerida" ForeColor="Red" Display="Dynamic" ValidationGroup="Usuario" />
                    </div>

                    <div class="form-actions">
                        <asp:Button ID="btnGuardar" runat="server" Text="Guardar" CssClass="btn btn-primary" OnClick="btnGuardar_Click" ValidationGroup="Usuario" />
                        <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" CssClass="btn btn-secondary" OnClick="btnCancelar_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>

            <div class="card">
                <div class="card-header">
                    <h2>Lista de Usuarios</h2>
                </div>
                <div class="card-body">
                    <asp:GridView ID="gvUsuarios" runat="server" CssClass="grid-view" AutoGenerateColumns="False" 
                        OnRowCommand="gvUsuarios_RowCommand" DataKeyNames="UsuarioID">
                        <Columns>
                            <asp:BoundField DataField="UsuarioID" HeaderText="ID" />
                            <asp:BoundField DataField="Nombre" HeaderText="Nombre" />
                            <asp:BoundField DataField="CorreoElectronico" HeaderText="Correo" />
                            <asp:BoundField DataField="Telefono" HeaderText="Teléfono" />
                            <asp:TemplateField HeaderText="Contraseña">
                                <ItemTemplate>
                                    ********
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Acciones">
                                <ItemTemplate>
                                    <asp:Button ID="btnEditar" runat="server" Text="Editar" CommandName="Editar" 
                                        CommandArgument='<%# Eval("UsuarioID") %>' CssClass="btn-grid btn-edit" CausesValidation="false" />
                                    <asp:Button ID="btnEliminar" runat="server" Text="Eliminar" CommandName="Eliminar" 
                                        CommandArgument='<%# Eval("UsuarioID") %>' CssClass="btn-grid btn-delete" 
                                        OnClientClick="return confirm('¿Está seguro de eliminar este usuario?');" CausesValidation="false" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataTemplate>
                            <div style="text-align: center; padding: 20px;">No hay usuarios registrados</div>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
