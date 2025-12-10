<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MenuPrincipal.aspx.cs" Inherits="WebApplication2.MenuPrincipal" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Menú Principal - Sistema de Reparaciones</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f5f5;
        }

        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .header-content {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h1 {
            font-size: 24px;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .welcome-section {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }

        .welcome-section h2 {
            color: #333;
            margin-bottom: 10px;
        }

        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 20px;
        }

        .menu-card {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            text-align: center;
            transition: transform 0.3s, box-shadow 0.3s;
            cursor: pointer;
        }

        .menu-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        .menu-card h3 {
            color: #667eea;
            margin-bottom: 15px;
            font-size: 22px;
        }

        .menu-card p {
            color: #666;
            margin-bottom: 20px;
        }

        .btn {
            display: inline-block;
            padding: 12px 30px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-decoration: none;
            border-radius: 5px;
            border: none;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s;
        }

        .btn:hover {
            transform: translateY(-2px);
        }

        .btn-logout {
            background: #dc3545;
            padding: 10px 20px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <div class="header-content">
                <h1>Sistema de Reparaciones</h1>
                <div class="user-info">
                    <span>Bienvenido, <asp:Label ID="lblNombreUsuario" runat="server"></asp:Label></span>
                    <asp:Button ID="btnCerrarSesion" runat="server" Text="Cerrar Sesión" CssClass="btn btn-logout" OnClick="btnCerrarSesion_Click" />
                </div>
            </div>
        </div>

        <div class="container">
            <div class="welcome-section">
                <h2>Panel de Administración</h2>
                <p>Seleccione una opción del menú para comenzar</p>
            </div>

            <div class="menu-grid">
                <div class="menu-card">
                    <h3>👥 Usuarios</h3>
                    <p>Gestionar usuarios del sistema</p>
                    <asp:Button ID="btnUsuarios" runat="server" Text="Administrar" CssClass="btn" OnClick="btnUsuarios_Click" />
                </div>

                <div class="menu-card">
                    <h3>📦 Equipos</h3>
                    <p>Gestionar equipos</p>
                    <asp:Button ID="btnEquipos" runat="server" Text="Administrar" CssClass="btn" OnClick="btnEquipos_Click" />
                </div>

                <div class="menu-card">
                    <h3>🔧 Técnicos</h3>
                    <p>Gestionar técnicos</p>
                    <asp:Button ID="btnTecnicos" runat="server" Text="Administrar" CssClass="btn" OnClick="btnTecnicos_Click" />
                </div>

                <div class="menu-card">
                    <h3>🔨 Reparaciones</h3>
                    <p>Gestionar solicitudes de reparación</p>
                    <asp:Button ID="btnReparaciones" runat="server" Text="Administrar" CssClass="btn" OnClick="btnReparaciones_Click" />
                </div>

                <div class="menu-card">
                    <h3>📋 Asignaciones</h3>
                    <p>Asignar técnicos a reparaciones</p>
                    <asp:Button ID="btnAsignaciones" runat="server" Text="Administrar" CssClass="btn" OnClick="btnAsignaciones_Click" />
                </div>

                <div class="menu-card">
                    <h3>📝 Detalles de Reparación</h3>
                    <p>Gestionar detalles y seguimiento</p>
                    <asp:Button ID="btnDetalles" runat="server" Text="Administrar" CssClass="btn" OnClick="btnDetalles_Click" />
                </div>
            </div>
        </div>
    </form>
</body>
</html>
