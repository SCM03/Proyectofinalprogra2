using System;
using System.Collections.Generic;
using WebApplication2.Data;
using WebApplication2.Models;

namespace WebApplication2.Logic
{
    public class UsuarioBLL
    {
        public static int Crear(Usuario usuario)
        {
            // Validaciones
            if (string.IsNullOrWhiteSpace(usuario.Nombre))
                throw new Exception("El nombre es requerido");

            if (string.IsNullOrWhiteSpace(usuario.CorreoElectronico))
                throw new Exception("El correo electrónico es requerido");

            if (string.IsNullOrWhiteSpace(usuario.Telefono))
                throw new Exception("El teléfono es requerido");

            if (string.IsNullOrWhiteSpace(usuario.Password))
                throw new Exception("La contraseña es requerida");

            return UsuarioDAL.Crear(usuario);
        }

        public static List<Usuario> Consultar()
        {
            return UsuarioDAL.Consultar();
        }

        public static Usuario ConsultarPorID(int usuarioID)
        {
            if (usuarioID <= 0)
                throw new Exception("ID de usuario inválido");

            return UsuarioDAL.ConsultarPorID(usuarioID);
        }

        public static bool Modificar(Usuario usuario)
        {
            if (usuario.UsuarioID <= 0)
                throw new Exception("ID de usuario inválido");

            if (string.IsNullOrWhiteSpace(usuario.Nombre))
                throw new Exception("El nombre es requerido");

            if (string.IsNullOrWhiteSpace(usuario.CorreoElectronico))
                throw new Exception("El correo electrónico es requerido");

            if (string.IsNullOrWhiteSpace(usuario.Telefono))
                throw new Exception("El teléfono es requerido");

            if (string.IsNullOrWhiteSpace(usuario.Password))
                throw new Exception("La contraseña es requerida");

            return UsuarioDAL.Modificar(usuario);
        }

        public static bool Borrar(int usuarioID)
        {
            if (usuarioID <= 0)
                throw new Exception("ID de usuario inválido");

            return UsuarioDAL.Borrar(usuarioID);
        }

        public static Usuario ValidarLogin(string nombre, string password)
        {
            if (string.IsNullOrWhiteSpace(nombre))
                throw new Exception("El nombre de usuario es requerido");

            if (string.IsNullOrWhiteSpace(password))
                throw new Exception("La contraseña es requerida");

            return UsuarioDAL.ValidarLogin(nombre, password);
        }
    }
}
