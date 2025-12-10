using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using WebApplication2.Models;

namespace WebApplication2.Data
{
    public class UsuarioDAL
    {
        public static int Crear(Usuario usuario)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@Nombre", usuario.Nombre),
                new SqlParameter("@CorreoElectronico", usuario.CorreoElectronico),
                new SqlParameter("@Telefono", usuario.Telefono),
                new SqlParameter("@Password", usuario.Password)
            };

            object result = ConexionDB.ExecuteScalar("sp_CrearUsuario", parameters);
            return result != null ? Convert.ToInt32(result) : 0;
        }

        public static List<Usuario> Consultar()
        {
            List<Usuario> usuarios = new List<Usuario>();
            DataTable dt = ConexionDB.ExecuteQuery("sp_ConsultarUsuarios");

            foreach (DataRow row in dt.Rows)
            {
                usuarios.Add(new Usuario
                {
                    UsuarioID = Convert.ToInt32(row["UsuarioID"]),
                    Nombre = row["Nombre"].ToString(),
                    CorreoElectronico = row["CorreoElectronico"].ToString(),
                    Telefono = row["Telefono"].ToString(),
                    Password = row["Password"].ToString()
                });
            }

            return usuarios;
        }

        public static Usuario ConsultarPorID(int usuarioID)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@UsuarioID", usuarioID)
            };

            DataTable dt = ConexionDB.ExecuteQuery("sp_ConsultarUsuarioPorID", parameters);

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                return new Usuario
                {
                    UsuarioID = Convert.ToInt32(row["UsuarioID"]),
                    Nombre = row["Nombre"].ToString(),
                    CorreoElectronico = row["CorreoElectronico"].ToString(),
                    Telefono = row["Telefono"].ToString(),
                    Password = row["Password"].ToString()
                };
            }

            return null;
        }

        public static bool Modificar(Usuario usuario)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@UsuarioID", usuario.UsuarioID),
                new SqlParameter("@Nombre", usuario.Nombre),
                new SqlParameter("@CorreoElectronico", usuario.CorreoElectronico),
                new SqlParameter("@Telefono", usuario.Telefono),
                new SqlParameter("@Password", usuario.Password)
            };

            return ConexionDB.ExecuteNonQuery("sp_ModificarUsuario", parameters) > 0;
        }

        public static bool Borrar(int usuarioID)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@UsuarioID", usuarioID)
            };

            return ConexionDB.ExecuteNonQuery("sp_BorrarUsuario", parameters) > 0;
        }

        public static Usuario ValidarLogin(string nombre, string password)
        {
            string query = "SELECT TOP 1 * FROM Usuarios WHERE Nombre = @Nombre AND Password = @Password";
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@Nombre", nombre),
                new SqlParameter("@Password", password)
            };

            // Ejecutar como consulta de texto, no como procedimiento almacenado
            DataTable dt = ConexionDB.ExecuteQuery(query, parameters, isStoredProcedure: false);

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                return new Usuario
                {
                    UsuarioID = Convert.ToInt32(row["UsuarioID"]),
                    Nombre = row["Nombre"].ToString(),
                    CorreoElectronico = row["CorreoElectronico"].ToString(),
                    Telefono = row["Telefono"].ToString()
                };
            }

            return null;
        }
    }
}
