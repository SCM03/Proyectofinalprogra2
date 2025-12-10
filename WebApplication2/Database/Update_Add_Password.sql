-- =============================================
-- Script ACTUALIZADO: Agregar columna PASSWORD a tabla Usuarios
-- =============================================

USE SistemaReparaciones;
GO

-- Agregar columna Password si no existe
IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[Usuarios]') AND name = 'Password')
BEGIN
    ALTER TABLE Usuarios
    ADD Password NVARCHAR(50) NULL;
    
    PRINT 'Columna Password agregada a tabla Usuarios';
END
GO

-- Actualizar procedimientos almacenados para incluir Password

-- SP: Crear Usuario (ACTUALIZADO)
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_CrearUsuario')
    DROP PROCEDURE sp_CrearUsuario;
GO

CREATE PROCEDURE sp_CrearUsuario
    @Nombre NVARCHAR(100),
    @CorreoElectronico NVARCHAR(100),
    @Telefono NVARCHAR(20),
    @Password NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO Usuarios (Nombre, CorreoElectronico, Telefono, Password)
    VALUES (@Nombre, @CorreoElectronico, @Telefono, @Password);
    SELECT SCOPE_IDENTITY() AS UsuarioID;
END
GO

-- SP: Consultar Usuarios (ACTUALIZADO)
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ConsultarUsuarios')
    DROP PROCEDURE sp_ConsultarUsuarios;
GO

CREATE PROCEDURE sp_ConsultarUsuarios
AS
BEGIN
    SET NOCOUNT ON;
    SELECT UsuarioID, Nombre, CorreoElectronico, Telefono, Password
    FROM Usuarios
    WHERE Activo = 1;
END
GO

-- SP: Consultar Usuario por ID (ACTUALIZADO)
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ConsultarUsuarioPorID')
    DROP PROCEDURE sp_ConsultarUsuarioPorID;
GO

CREATE PROCEDURE sp_ConsultarUsuarioPorID
    @UsuarioID INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT UsuarioID, Nombre, CorreoElectronico, Telefono, Password
    FROM Usuarios
    WHERE UsuarioID = @UsuarioID;
END
GO

-- SP: Modificar Usuario (ACTUALIZADO)
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'sp_ModificarUsuario')
    DROP PROCEDURE sp_ModificarUsuario;
GO

CREATE PROCEDURE sp_ModificarUsuario
    @UsuarioID INT,
    @Nombre NVARCHAR(100),
    @CorreoElectronico NVARCHAR(100),
    @Telefono NVARCHAR(20),
    @Password NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE Usuarios
    SET Nombre = @Nombre,
        CorreoElectronico = @CorreoElectronico,
        Telefono = @Telefono,
        Password = @Password
    WHERE UsuarioID = @UsuarioID;
END
GO

-- Actualizar usuarios existentes con password por defecto
UPDATE Usuarios 
SET Password = '123456' 
WHERE Password IS NULL;
GO

PRINT 'Procedimientos almacenados actualizados con campo Password';
PRINT 'Usuarios existentes actualizados con contraseña por defecto: 123456';
GO
