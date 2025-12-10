-- =============================================
-- Script de Base de Datos: Sistema de Reparaciones
-- Tablas: Usuarios, Equipos, Tecnicos, Reparaciones, Asignaciones, DetallesReparacion
-- =============================================

-- Crear base de datos
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'SistemaReparaciones')
BEGIN
    CREATE DATABASE SistemaReparaciones;
END
GO

USE SistemaReparaciones;
GO

-- =============================================
-- TABLAS
-- =============================================

-- Tabla: Usuarios
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Usuarios' AND xtype='U')
BEGIN
    CREATE TABLE Usuarios (
        UsuarioID INT IDENTITY(1,1) PRIMARY KEY,
        Nombre NVARCHAR(100) NOT NULL,
        CorreoElectronico NVARCHAR(100) NOT NULL,
        Telefono NVARCHAR(20) NOT NULL,
        Activo BIT DEFAULT 1
    );
END
GO

-- Tabla: Equipos
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Equipos' AND xtype='U')
BEGIN
    CREATE TABLE Equipos (
        EquipoID INT IDENTITY(1,1) PRIMARY KEY,
        TipoEquipo NVARCHAR(50) NOT NULL,
        Modelo NVARCHAR(50) NOT NULL,
        UsuarioID INT NOT NULL,
        Activo BIT DEFAULT 1,
        FOREIGN KEY (UsuarioID) REFERENCES Usuarios(UsuarioID)
    );
END
GO

-- Tabla: Tecnicos
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Tecnicos' AND xtype='U')
BEGIN
    CREATE TABLE Tecnicos (
        TecnicoID INT IDENTITY(1,1) PRIMARY KEY,
        Nombre NVARCHAR(100) NOT NULL,
        Especialidad NVARCHAR(100) NOT NULL,
        Activo BIT DEFAULT 1
    );
END
GO

-- Tabla: Reparaciones
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Reparaciones' AND xtype='U')
BEGIN
    CREATE TABLE Reparaciones (
        ReparacionID INT IDENTITY(1,1) PRIMARY KEY,
        EquipoID INT NOT NULL,
        FechaSolicitud DATE NOT NULL,
        Estado NVARCHAR(50) NOT NULL,
        Activo BIT DEFAULT 1,
        FOREIGN KEY (EquipoID) REFERENCES Equipos(EquipoID)
    );
END
GO

-- Tabla: Asignaciones
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Asignaciones' AND xtype='U')
BEGIN
    CREATE TABLE Asignaciones (
        AsignacionID INT IDENTITY(1,1) PRIMARY KEY,
        ReparacionID INT NOT NULL,
        TecnicoID INT NOT NULL,
        FechaAsignacion DATE NOT NULL,
        Activo BIT DEFAULT 1,
        FOREIGN KEY (ReparacionID) REFERENCES Reparaciones(ReparacionID),
        FOREIGN KEY (TecnicoID) REFERENCES Tecnicos(TecnicoID)
    );
END
GO

-- Tabla: DetallesReparacion
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='DetallesReparacion' AND xtype='U')
BEGIN
    CREATE TABLE DetallesReparacion (
        DetalleID INT IDENTITY(1,1) PRIMARY KEY,
        ReparacionID INT NOT NULL,
        Descripcion NVARCHAR(255) NOT NULL,
        FechaInicio DATE NOT NULL,
        FechaFin DATE NULL,
        Activo BIT DEFAULT 1,
        FOREIGN KEY (ReparacionID) REFERENCES Reparaciones(ReparacionID)
    );
END
GO

-- Tabla: UsuariosLogin (para autenticación)
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='UsuariosLogin' AND xtype='U')
BEGIN
    CREATE TABLE UsuariosLogin (
        LoginID INT IDENTITY(1,1) PRIMARY KEY,
        NombreUsuario NVARCHAR(50) NOT NULL UNIQUE,
        Contrasena NVARCHAR(255) NOT NULL,
        NombreCompleto NVARCHAR(100) NOT NULL,
        Rol NVARCHAR(20) NOT NULL DEFAULT 'Usuario',
        FechaCreacion DATETIME DEFAULT GETDATE(),
        Activo BIT DEFAULT 1
    );
END
GO

-- =============================================
-- PROCEDIMIENTOS ALMACENADOS: USUARIOS
-- =============================================

-- SP: Crear Usuario
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_CrearUsuario')
    DROP PROCEDURE sp_CrearUsuario;
GO

CREATE PROCEDURE sp_CrearUsuario
    @Nombre NVARCHAR(100),
    @CorreoElectronico NVARCHAR(100),
    @Telefono NVARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO Usuarios (Nombre, CorreoElectronico, Telefono)
    VALUES (@Nombre, @CorreoElectronico, @Telefono);
    SELECT SCOPE_IDENTITY() AS UsuarioID;
END
GO

-- SP: Consultar Usuarios
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ConsultarUsuarios')
    DROP PROCEDURE sp_ConsultarUsuarios;
GO

CREATE PROCEDURE sp_ConsultarUsuarios
AS
BEGIN
    SET NOCOUNT ON;
    SELECT UsuarioID, Nombre, CorreoElectronico, Telefono
    FROM Usuarios
    WHERE Activo = 1;
END
GO

-- SP: Consultar Usuario por ID
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ConsultarUsuarioPorID')
    DROP PROCEDURE sp_ConsultarUsuarioPorID;
GO

CREATE PROCEDURE sp_ConsultarUsuarioPorID
    @UsuarioID INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT UsuarioID, Nombre, CorreoElectronico, Telefono
    FROM Usuarios
    WHERE UsuarioID = @UsuarioID;
END
GO

-- SP: Modificar Usuario
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ModificarUsuario')
    DROP PROCEDURE sp_ModificarUsuario;
GO

CREATE PROCEDURE sp_ModificarUsuario
    @UsuarioID INT,
    @Nombre NVARCHAR(100),
    @CorreoElectronico NVARCHAR(100),
    @Telefono NVARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE Usuarios
    SET Nombre = @Nombre,
        CorreoElectronico = @CorreoElectronico,
        Telefono = @Telefono
    WHERE UsuarioID = @UsuarioID;
END
GO

-- SP: Borrar Usuario
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_BorrarUsuario')
    DROP PROCEDURE sp_BorrarUsuario;
GO

CREATE PROCEDURE sp_BorrarUsuario
    @UsuarioID INT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE Usuarios
    SET Activo = 0
    WHERE UsuarioID = @UsuarioID;
END
GO

-- =============================================
-- PROCEDIMIENTOS ALMACENADOS: EQUIPOS
-- =============================================

-- SP: Crear Equipo
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_CrearEquipo')
    DROP PROCEDURE sp_CrearEquipo;
GO

CREATE PROCEDURE sp_CrearEquipo
    @TipoEquipo NVARCHAR(50),
    @Modelo NVARCHAR(50),
    @UsuarioID INT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO Equipos (TipoEquipo, Modelo, UsuarioID)
    VALUES (@TipoEquipo, @Modelo, @UsuarioID);
    SELECT SCOPE_IDENTITY() AS EquipoID;
END
GO

-- SP: Consultar Equipos
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ConsultarEquipos')
    DROP PROCEDURE sp_ConsultarEquipos;
GO

CREATE PROCEDURE sp_ConsultarEquipos
AS
BEGIN
    SET NOCOUNT ON;
    SELECT e.EquipoID, e.TipoEquipo, e.Modelo, e.UsuarioID,
           u.Nombre AS NombreUsuario
    FROM Equipos e
    INNER JOIN Usuarios u ON e.UsuarioID = u.UsuarioID
    WHERE e.Activo = 1;
END
GO

-- SP: Consultar Equipo por ID
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ConsultarEquipoPorID')
    DROP PROCEDURE sp_ConsultarEquipoPorID;
GO

CREATE PROCEDURE sp_ConsultarEquipoPorID
    @EquipoID INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT e.EquipoID, e.TipoEquipo, e.Modelo, e.UsuarioID,
           u.Nombre AS NombreUsuario
    FROM Equipos e
    INNER JOIN Usuarios u ON e.UsuarioID = u.UsuarioID
    WHERE e.EquipoID = @EquipoID;
END
GO

-- SP: Modificar Equipo
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ModificarEquipo')
    DROP PROCEDURE sp_ModificarEquipo;
GO

CREATE PROCEDURE sp_ModificarEquipo
    @EquipoID INT,
    @TipoEquipo NVARCHAR(50),
    @Modelo NVARCHAR(50),
    @UsuarioID INT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE Equipos
    SET TipoEquipo = @TipoEquipo,
        Modelo = @Modelo,
        UsuarioID = @UsuarioID
    WHERE EquipoID = @EquipoID;
END
GO

-- SP: Borrar Equipo
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_BorrarEquipo')
    DROP PROCEDURE sp_BorrarEquipo;
GO

CREATE PROCEDURE sp_BorrarEquipo
    @EquipoID INT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE Equipos
    SET Activo = 0
    WHERE EquipoID = @EquipoID;
END
GO

-- =============================================
-- PROCEDIMIENTOS ALMACENADOS: TECNICOS
-- =============================================

-- SP: Crear Tecnico
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_CrearTecnico')
    DROP PROCEDURE sp_CrearTecnico;
GO

CREATE PROCEDURE sp_CrearTecnico
    @Nombre NVARCHAR(100),
    @Especialidad NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO Tecnicos (Nombre, Especialidad)
    VALUES (@Nombre, @Especialidad);
    SELECT SCOPE_IDENTITY() AS TecnicoID;
END
GO

-- SP: Consultar Tecnicos
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ConsultarTecnicos')
    DROP PROCEDURE sp_ConsultarTecnicos;
GO

CREATE PROCEDURE sp_ConsultarTecnicos
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TecnicoID, Nombre, Especialidad
    FROM Tecnicos
    WHERE Activo = 1;
END
GO

-- SP: Consultar Tecnico por ID
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ConsultarTecnicoPorID')
    DROP PROCEDURE sp_ConsultarTecnicoPorID;
GO

CREATE PROCEDURE sp_ConsultarTecnicoPorID
    @TecnicoID INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TecnicoID, Nombre, Especialidad
    FROM Tecnicos
    WHERE TecnicoID = @TecnicoID;
END
GO

-- SP: Modificar Tecnico
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ModificarTecnico')
    DROP PROCEDURE sp_ModificarTecnico;
GO

CREATE PROCEDURE sp_ModificarTecnico
    @TecnicoID INT,
    @Nombre NVARCHAR(100),
    @Especialidad NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE Tecnicos
    SET Nombre = @Nombre,
        Especialidad = @Especialidad
    WHERE TecnicoID = @TecnicoID;
END
GO

-- SP: Borrar Tecnico
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_BorrarTecnico')
    DROP PROCEDURE sp_BorrarTecnico;
GO

CREATE PROCEDURE sp_BorrarTecnico
    @TecnicoID INT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE Tecnicos
    SET Activo = 0
    WHERE TecnicoID = @TecnicoID;
END
GO

-- =============================================
-- PROCEDIMIENTOS ALMACENADOS: REPARACIONES
-- =============================================

-- SP: Crear Reparacion
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_CrearReparacion')
    DROP PROCEDURE sp_CrearReparacion;
GO

CREATE PROCEDURE sp_CrearReparacion
    @EquipoID INT,
    @FechaSolicitud DATE,
    @Estado NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO Reparaciones (EquipoID, FechaSolicitud, Estado)
    VALUES (@EquipoID, @FechaSolicitud, @Estado);
    SELECT SCOPE_IDENTITY() AS ReparacionID;
END
GO

-- SP: Consultar Reparaciones
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ConsultarReparaciones')
    DROP PROCEDURE sp_ConsultarReparaciones;
GO

CREATE PROCEDURE sp_ConsultarReparaciones
AS
BEGIN
    SET NOCOUNT ON;
    SELECT r.ReparacionID, r.EquipoID, r.FechaSolicitud, r.Estado,
           e.TipoEquipo, e.Modelo,
           u.Nombre AS NombreUsuario
    FROM Reparaciones r
    INNER JOIN Equipos e ON r.EquipoID = e.EquipoID
    INNER JOIN Usuarios u ON e.UsuarioID = u.UsuarioID
    WHERE r.Activo = 1;
END
GO

-- SP: Consultar Reparacion por ID
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ConsultarReparacionPorID')
    DROP PROCEDURE sp_ConsultarReparacionPorID;
GO

CREATE PROCEDURE sp_ConsultarReparacionPorID
    @ReparacionID INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT r.ReparacionID, r.EquipoID, r.FechaSolicitud, r.Estado,
           e.TipoEquipo, e.Modelo,
           u.Nombre AS NombreUsuario
    FROM Reparaciones r
    INNER JOIN Equipos e ON r.EquipoID = e.EquipoID
    INNER JOIN Usuarios u ON e.UsuarioID = u.UsuarioID
    WHERE r.ReparacionID = @ReparacionID;
END
GO

-- SP: Modificar Reparacion
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ModificarReparacion')
    DROP PROCEDURE sp_ModificarReparacion;
GO

CREATE PROCEDURE sp_ModificarReparacion
    @ReparacionID INT,
    @EquipoID INT,
    @FechaSolicitud DATE,
    @Estado NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE Reparaciones
    SET EquipoID = @EquipoID,
        FechaSolicitud = @FechaSolicitud,
        Estado = @Estado
    WHERE ReparacionID = @ReparacionID;
END
GO

-- SP: Borrar Reparacion
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_BorrarReparacion')
    DROP PROCEDURE sp_BorrarReparacion;
GO

CREATE PROCEDURE sp_BorrarReparacion
    @ReparacionID INT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE Reparaciones
    SET Activo = 0
    WHERE ReparacionID = @ReparacionID;
END
GO

-- =============================================
-- PROCEDIMIENTOS ALMACENADOS: ASIGNACIONES
-- =============================================

-- SP: Crear Asignacion
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_CrearAsignacion')
    DROP PROCEDURE sp_CrearAsignacion;
GO

CREATE PROCEDURE sp_CrearAsignacion
    @ReparacionID INT,
    @TecnicoID INT,
    @FechaAsignacion DATE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO Asignaciones (ReparacionID, TecnicoID, FechaAsignacion)
    VALUES (@ReparacionID, @TecnicoID, @FechaAsignacion);
    SELECT SCOPE_IDENTITY() AS AsignacionID;
END
GO

-- SP: Consultar Asignaciones
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ConsultarAsignaciones')
    DROP PROCEDURE sp_ConsultarAsignaciones;
GO

CREATE PROCEDURE sp_ConsultarAsignaciones
AS
BEGIN
    SET NOCOUNT ON;
    SELECT a.AsignacionID, a.ReparacionID, a.TecnicoID, a.FechaAsignacion,
           t.Nombre AS NombreTecnico, t.Especialidad,
           r.Estado AS EstadoReparacion,
           e.TipoEquipo, e.Modelo
    FROM Asignaciones a
    INNER JOIN Tecnicos t ON a.TecnicoID = t.TecnicoID
    INNER JOIN Reparaciones r ON a.ReparacionID = r.ReparacionID
    INNER JOIN Equipos e ON r.EquipoID = e.EquipoID
    WHERE a.Activo = 1;
END
GO

-- SP: Consultar Asignacion por ID
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ConsultarAsignacionPorID')
    DROP PROCEDURE sp_ConsultarAsignacionPorID;
GO

CREATE PROCEDURE sp_ConsultarAsignacionPorID
    @AsignacionID INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT a.AsignacionID, a.ReparacionID, a.TecnicoID, a.FechaAsignacion,
           t.Nombre AS NombreTecnico, t.Especialidad,
           r.Estado AS EstadoReparacion
    FROM Asignaciones a
    INNER JOIN Tecnicos t ON a.TecnicoID = t.TecnicoID
    INNER JOIN Reparaciones r ON a.ReparacionID = r.ReparacionID
    WHERE a.AsignacionID = @AsignacionID;
END
GO

-- SP: Modificar Asignacion
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ModificarAsignacion')
    DROP PROCEDURE sp_ModificarAsignacion;
GO

CREATE PROCEDURE sp_ModificarAsignacion
    @AsignacionID INT,
    @ReparacionID INT,
    @TecnicoID INT,
    @FechaAsignacion DATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE Asignaciones
    SET ReparacionID = @ReparacionID,
        TecnicoID = @TecnicoID,
        FechaAsignacion = @FechaAsignacion
    WHERE AsignacionID = @AsignacionID;
END
GO

-- SP: Borrar Asignacion
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_BorrarAsignacion')
    DROP PROCEDURE sp_BorrarAsignacion;
GO

CREATE PROCEDURE sp_BorrarAsignacion
    @AsignacionID INT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE Asignaciones
    SET Activo = 0
    WHERE AsignacionID = @AsignacionID;
END
GO

-- =============================================
-- PROCEDIMIENTOS ALMACENADOS: DETALLES REPARACION
-- =============================================

-- SP: Crear Detalle Reparacion
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_CrearDetalleReparacion')
    DROP PROCEDURE sp_CrearDetalleReparacion;
GO

CREATE PROCEDURE sp_CrearDetalleReparacion
    @ReparacionID INT,
    @Descripcion NVARCHAR(255),
    @FechaInicio DATE,
    @FechaFin DATE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO DetallesReparacion (ReparacionID, Descripcion, FechaInicio, FechaFin)
    VALUES (@ReparacionID, @Descripcion, @FechaInicio, @FechaFin);
    SELECT SCOPE_IDENTITY() AS DetalleID;
END
GO

-- SP: Consultar Detalles Reparacion
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ConsultarDetallesReparacion')
    DROP PROCEDURE sp_ConsultarDetallesReparacion;
GO

CREATE PROCEDURE sp_ConsultarDetallesReparacion
AS
BEGIN
    SET NOCOUNT ON;
    SELECT d.DetalleID, d.ReparacionID, d.Descripcion, d.FechaInicio, d.FechaFin,
           r.Estado AS EstadoReparacion,
           e.TipoEquipo, e.Modelo
    FROM DetallesReparacion d
    INNER JOIN Reparaciones r ON d.ReparacionID = r.ReparacionID
    INNER JOIN Equipos e ON r.EquipoID = e.EquipoID
    WHERE d.Activo = 1;
END
GO

-- SP: Consultar Detalles por Reparacion
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ConsultarDetallesPorReparacion')
    DROP PROCEDURE sp_ConsultarDetallesPorReparacion;
GO

CREATE PROCEDURE sp_ConsultarDetallesPorReparacion
    @ReparacionID INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT DetalleID, ReparacionID, Descripcion, FechaInicio, FechaFin
    FROM DetallesReparacion
    WHERE ReparacionID = @ReparacionID AND Activo = 1;
END
GO

-- SP: Consultar Detalle por ID
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ConsultarDetallePorID')
    DROP PROCEDURE sp_ConsultarDetallePorID;
GO

CREATE PROCEDURE sp_ConsultarDetallePorID
    @DetalleID INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT DetalleID, ReparacionID, Descripcion, FechaInicio, FechaFin
    FROM DetallesReparacion
    WHERE DetalleID = @DetalleID;
END
GO

-- SP: Modificar Detalle Reparacion
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ModificarDetalleReparacion')
    DROP PROCEDURE sp_ModificarDetalleReparacion;
GO

CREATE PROCEDURE sp_ModificarDetalleReparacion
    @DetalleID INT,
    @ReparacionID INT,
    @Descripcion NVARCHAR(255),
    @FechaInicio DATE,
    @FechaFin DATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE DetallesReparacion
    SET ReparacionID = @ReparacionID,
        Descripcion = @Descripcion,
        FechaInicio = @FechaInicio,
        FechaFin = @FechaFin
    WHERE DetalleID = @DetalleID;
END
GO

-- SP: Borrar Detalle Reparacion
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_BorrarDetalleReparacion')
    DROP PROCEDURE sp_BorrarDetalleReparacion;
GO

CREATE PROCEDURE sp_BorrarDetalleReparacion
    @DetalleID INT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE DetallesReparacion
    SET Activo = 0
    WHERE DetalleID = @DetalleID;
END
GO

-- =============================================
-- PROCEDIMIENTOS ALMACENADOS: LOGIN
-- =============================================

-- SP: Validar Login
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ValidarLogin')
    DROP PROCEDURE sp_ValidarLogin;
GO

CREATE PROCEDURE sp_ValidarLogin
    @NombreUsuario NVARCHAR(50),
    @Contrasena NVARCHAR(255)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT LoginID, NombreUsuario, NombreCompleto, Rol
    FROM UsuariosLogin
    WHERE NombreUsuario = @NombreUsuario 
      AND Contrasena = @Contrasena 
      AND Activo = 1;
END
GO

-- =============================================
-- DATOS DE PRUEBA
-- =============================================

-- Insertar usuario administrador por defecto
IF NOT EXISTS (SELECT * FROM UsuariosLogin WHERE NombreUsuario = 'admin')
BEGIN
    INSERT INTO UsuariosLogin (NombreUsuario, Contrasena, NombreCompleto, Rol)
    VALUES ('admin', '123456', 'Administrador del Sistema', 'Admin');
END

-- Insertar datos de prueba
IF NOT EXISTS (SELECT * FROM Usuarios WHERE UsuarioID = 1)
BEGIN
    INSERT INTO Usuarios (Nombre, CorreoElectronico, Telefono)
    VALUES 
        ('Juan Pérez', 'juan.perez@email.com', '555-1234'),
        ('María González', 'maria.gonzalez@email.com', '555-5678');
END

IF NOT EXISTS (SELECT * FROM Tecnicos WHERE TecnicoID = 1)
BEGIN
    INSERT INTO Tecnicos (Nombre, Especialidad)
    VALUES 
        ('Carlos Rodríguez', 'Hardware'),
        ('Ana Martínez', 'Software');
END

PRINT 'Base de datos y procedimientos almacenados creados exitosamente.';
GO
