<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Tecnicos.aspx.cs" Inherits="WebApplication2.Tecnicos" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Gestión de Técnicos</title>
    <link href="Content/Styles.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <div class="header-content">
                <h1>Gestión de Técnicos</h1>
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
                    <h2><asp:Label ID="lblTitulo" runat="server" Text="Nuevo Técnico"></asp:Label></h2>
                </div>
                <div class="card-body">
                    <asp:HiddenField ID="hfTecnicoID" runat="server" Value="0" />
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label>Nombre *</label>
                            <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" placeholder="Nombre del técnico" />
                            <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="txtNombre" 
                                ErrorMessage="El nombre es requerido" ForeColor="Red" Display="Dynamic" ValidationGroup="Tecnico" />
                        </div>

                        <div class="form-group">
                            <label>Especialidad *</label>
                            <asp:TextBox ID="txtEspecialidad" runat="server" CssClass="form-control" placeholder="Hardware, Software, Redes, etc." />
                            <asp:RequiredFieldValidator ID="rfvEspecialidad" runat="server" ControlToValidate="txtEspecialidad" 
                                ErrorMessage="La especialidad es requerida" ForeColor="Red" Display="Dynamic" ValidationGroup="Tecnico" />
                        </div>
                    </div>

                    <div class="form-actions">
                        <asp:Button ID="btnGuardar" runat="server" Text="Guardar" CssClass="btn btn-primary" OnClick="btnGuardar_Click" ValidationGroup="Tecnico" />
                        <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" CssClass="btn btn-secondary" OnClick="btnCancelar_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>

            <div class="card">
                <div class="card-header">
                    <h2>Lista de Técnicos</h2>
                </div>
                <div class="card-body">
                    <asp:GridView ID="gvTecnicos" runat="server" CssClass="grid-view" AutoGenerateColumns="False" 
                        OnRowCommand="gvTecnicos_RowCommand" DataKeyNames="TecnicoID">
                        <Columns>
                            <asp:BoundField DataField="TecnicoID" HeaderText="ID" />
                            <asp:BoundField DataField="Nombre" HeaderText="Nombre" />
                            <asp:BoundField DataField="Especialidad" HeaderText="Especialidad" />
                            <asp:TemplateField HeaderText="Acciones">
                                <ItemTemplate>
                                    <asp:Button ID="btnEditar" runat="server" Text="Editar" CommandName="Editar" 
                                        CommandArgument='<%# Eval("TecnicoID") %>' CssClass="btn-grid btn-edit" CausesValidation="false" />
                                    <asp:Button ID="btnEliminar" runat="server" Text="Eliminar" CommandName="Eliminar" 
                                        CommandArgument='<%# Eval("TecnicoID") %>' CssClass="btn-grid btn-delete" 
                                        OnClientClick="return confirm('¿Está seguro de eliminar este técnico?');" CausesValidation="false" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataTemplate>
                            <div style="text-align: center; padding: 20px;">No hay técnicos registrados</div>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
