using System;
using System.Collections.Generic;
using WebApplication2.Data;
using WebApplication2.Models;

namespace WebApplication2.Logic
{
    public class ReparacionBLL
    {
        public static int Crear(Reparacion reparacion)
        {
            // Validaciones
            if (reparacion.EquipoID <= 0)
                throw new Exception("Debe seleccionar un equipo");

            if (string.IsNullOrWhiteSpace(reparacion.Estado))
                throw new Exception("El estado es requerido");

            return ReparacionDAL.Crear(reparacion);
        }

        public static List<Reparacion> Consultar()
        {
            return ReparacionDAL.Consultar();
        }

        public static Reparacion ConsultarPorID(int reparacionID)
        {
            if (reparacionID <= 0)
                throw new Exception("ID de reparación inválido");

            return ReparacionDAL.ConsultarPorID(reparacionID);
        }

        public static bool Modificar(Reparacion reparacion)
        {
            if (reparacion.ReparacionID <= 0)
                throw new Exception("ID de reparación inválido");

            if (reparacion.EquipoID <= 0)
                throw new Exception("Debe seleccionar un equipo");

            if (string.IsNullOrWhiteSpace(reparacion.Estado))
                throw new Exception("El estado es requerido");

            return ReparacionDAL.Modificar(reparacion);
        }

        public static bool Borrar(int reparacionID)
        {
            if (reparacionID <= 0)
                throw new Exception("ID de reparación inválido");

            return ReparacionDAL.Borrar(reparacionID);
        }
    }
}
