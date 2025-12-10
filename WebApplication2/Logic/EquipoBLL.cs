using System;
using System.Collections.Generic;
using WebApplication2.Data;
using WebApplication2.Models;

namespace WebApplication2.Logic
{
    public class EquipoBLL
    {
        public static int Crear(Equipo equipo)
        {
            // Validaciones
            if (string.IsNullOrWhiteSpace(equipo.TipoEquipo))
                throw new Exception("El tipo de equipo es requerido");

            if (string.IsNullOrWhiteSpace(equipo.Modelo))
                throw new Exception("El modelo es requerido");

            if (equipo.UsuarioID <= 0)
                throw new Exception("Debe seleccionar un usuario");

            return EquipoDAL.Crear(equipo);
        }

        public static List<Equipo> Consultar()
        {
            return EquipoDAL.Consultar();
        }

        public static Equipo ConsultarPorID(int equipoID)
        {
            if (equipoID <= 0)
                throw new Exception("ID de equipo inválido");

            return EquipoDAL.ConsultarPorID(equipoID);
        }

        public static bool Modificar(Equipo equipo)
        {
            if (equipo.EquipoID <= 0)
                throw new Exception("ID de equipo inválido");

            if (string.IsNullOrWhiteSpace(equipo.TipoEquipo))
                throw new Exception("El tipo de equipo es requerido");

            if (string.IsNullOrWhiteSpace(equipo.Modelo))
                throw new Exception("El modelo es requerido");

            if (equipo.UsuarioID <= 0)
                throw new Exception("Debe seleccionar un usuario");

            return EquipoDAL.Modificar(equipo);
        }

        public static bool Borrar(int equipoID)
        {
            if (equipoID <= 0)
                throw new Exception("ID de equipo inválido");

            return EquipoDAL.Borrar(equipoID);
        }
    }
}
