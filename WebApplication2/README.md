# Sistema de Mantenimiento - ASP.NET Web Forms

Sistema completo de gestión de mantenimiento con operaciones CRUD para Equipos, Usuarios y Técnicos, implementado con arquitectura en capas.

## ?? Características

- ? Sistema de Login con autenticación
- ? Gestión completa de Equipos (CRUD)
- ? Gestión completa de Usuarios (CRUD)
- ? Gestión completa de Técnicos (CRUD)
- ? Arquitectura en capas: Modelo, Vista, Lógica de Negocio y Datos
- ? Procedimientos almacenados para todas las operaciones
- ? Diseño responsivo con HTML y CSS

## ??? Arquitectura del Proyecto

```
WebApplication2/
?
??? Database/
?   ??? ScriptDB.sql                    # Script de base de datos completo
?
??? Models/                             # Capa de Modelo
?   ??? Usuario.cs
?   ??? Tecnico.cs
?   ??? Equipo.cs
?
??? Data/                               # Capa de Acceso a Datos (DAL)
?   ??? ConexionDB.cs
?   ??? UsuarioDAL.cs
?   ??? TecnicoDAL.cs
?   ??? EquipoDAL.cs
?
??? Logic/                              # Capa de Lógica de Negocio (BLL)
?   ??? UsuarioBLL.cs
?   ??? TecnicoBLL.cs
?   ??? EquipoBLL.cs
?
??? Content/                            # Estilos CSS
?   ??? Styles.css
?
??? Views/                              # Capa de Presentación (Views)
    ??? Login.aspx                      # Página de inicio de sesión
    ??? MenuPrincipal.aspx              # Menú principal
    ??? Equipos.aspx                    # CRUD de Equipos
    ??? Usuarios.aspx                   # CRUD de Usuarios
    ??? Tecnicos.aspx                   # CRUD de Técnicos
```

## ?? Instalación

### 1. Configurar la Base de Datos

1. Abrir SQL Server Management Studio
2. Ejecutar el script `Database/ScriptDB.sql`
3. Esto creará:
   - Base de datos: `SistemaMantenimiento`
   - Tablas: Usuarios, Tecnicos, Equipos
   - Procedimientos almacenados para CRUD
   - Usuario administrador por defecto

### 2. Configurar la Cadena de Conexión

En el archivo `Web.config`, actualizar la cadena de conexión según su configuración:

```xml
<connectionStrings>
  <add name="SistemaMantenimiento" 
       connectionString="Data Source=localhost;Initial Catalog=SistemaMantenimiento;Integrated Security=True" 
       providerName="System.Data.SqlClient" />
</connectionStrings>
```

**Opciones de configuración:**
- Para SQL Server local: `Data Source=localhost` o `Data Source=.`
- Para instancia específica: `Data Source=.\SQLEXPRESS`
- Con usuario y contraseña: `Data Source=localhost;Initial Catalog=SistemaMantenimiento;User ID=usuario;Password=contraseña`

### 3. Compilar y Ejecutar

1. Abrir el proyecto en Visual Studio
2. Compilar la solución (Ctrl + Shift + B)
3. Ejecutar el proyecto (F5)

## ?? Credenciales por Defecto

- **Usuario:** admin
- **Contraseña:** 123456

## ?? Base de Datos

### Tablas

#### Usuarios
- UsuarioID (PK)
- NombreUsuario
- Contrasena
- NombreCompleto
- Email
- Rol (Usuario/Admin)
- FechaCreacion
- Activo

#### Tecnicos
- TecnicoID (PK)
- Nombre
- Apellido
- Especialidad
- Telefono
- Email
- FechaContratacion
- Activo

#### Equipos
- EquipoID (PK)
- Nombre
- Descripcion
- Marca
- Modelo
- NumeroSerie
- FechaAdquisicion
- TecnicoAsignadoID (FK)
- Estado (Operativo/Mantenimiento/Fuera de servicio)
- Activo

### Procedimientos Almacenados

Para cada tabla se implementaron los siguientes SP:
- `sp_Crear[Entidad]` - Crear nuevo registro
- `sp_Consultar[Entidad]` - Listar todos los registros activos
- `sp_Consultar[Entidad]PorID` - Consultar por ID
- `sp_Modificar[Entidad]` - Actualizar registro
- `sp_Borrar[Entidad]` - Eliminación lógica (soft delete)

Adicional:
- `sp_ValidarLogin` - Validar credenciales de usuario

## ?? Funcionalidades

### 1. Login
- Validación de credenciales
- Gestión de sesiones
- Redirección automática al menú principal

### 2. Menú Principal
- Dashboard con acceso rápido a módulos
- Información del usuario logueado
- Opción de cerrar sesión

### 3. Gestión de Equipos
- Crear equipos con información completa
- Asignar técnicos a equipos
- Modificar información de equipos
- Cambiar estado (Operativo/Mantenimiento/Fuera de servicio)
- Eliminar equipos (soft delete)
- Listado con información del técnico asignado

### 4. Gestión de Usuarios
- Crear usuarios con roles
- Modificar información de usuarios
- Eliminar usuarios (soft delete)
- Validación de campos requeridos

### 5. Gestión de Técnicos
- Crear técnicos con datos de contacto
- Modificar información de técnicos
- Eliminar técnicos (soft delete)
- Listado con fecha de contratación

## ?? Seguridad

- Validación de sesión en todas las páginas
- Eliminación lógica (soft delete) para mantener integridad referencial
- Validación de campos en cliente y servidor
- Protección contra inyección SQL usando procedimientos almacenados
- Manejo de errores con try-catch

## ?? Diseño Responsivo

El sistema incluye estilos CSS responsivos que se adaptan a:
- Escritorio (> 768px)
- Tablet (768px)
- Móvil (< 768px)

## ??? Tecnologías Utilizadas

- **Framework:** ASP.NET Web Forms 4.7.2
- **Lenguaje:** C# 7.3
- **Base de Datos:** SQL Server
- **Frontend:** HTML5, CSS3
- **Arquitectura:** 3 capas (Presentación, Lógica de Negocio, Datos)

## ?? Notas Importantes

1. El sistema usa eliminación lógica (campo `Activo`) para mantener integridad referencial
2. Las contraseñas se almacenan en texto plano (en producción se debe usar hash)
3. La fecha de adquisición de equipos es opcional
4. Los técnicos pueden ser asignados opcionalmente a equipos

## ?? Flujo de Trabajo

1. Usuario ingresa con credenciales
2. Sistema valida en base de datos
3. Si es válido, crea sesión y redirige al menú principal
4. Usuario selecciona módulo (Equipos/Usuarios/Técnicos)
5. Puede realizar operaciones CRUD según necesite
6. Todas las operaciones usan procedimientos almacenados
7. Usuario cierra sesión cuando termina

## ?? Soporte

Para problemas o consultas sobre el sistema, contactar al administrador del sistema.

---

**Desarrollado con:** ASP.NET Web Forms | SQL Server | Arquitectura en Capas
