using System;
using System.Collections.Generic;
using WebApplication2.Data;
using WebApplication2.Models;

namespace WebApplication2.Logic
{
    public class AsignacionBLL
    {
        public static int Crear(Asignacion asignacion)
        {
            // Validaciones
            if (asignacion.ReparacionID <= 0)
                throw new Exception("Debe seleccionar una reparación");

            if (asignacion.TecnicoID <= 0)
                throw new Exception("Debe seleccionar un técnico");

            return AsignacionDAL.Crear(asignacion);
        }

        public static List<Asignacion> Consultar()
        {
            return AsignacionDAL.Consultar();
        }

        public static Asignacion ConsultarPorID(int asignacionID)
        {
            if (asignacionID <= 0)
                throw new Exception("ID de asignación inválido");

            return AsignacionDAL.ConsultarPorID(asignacionID);
        }

        public static bool Modificar(Asignacion asignacion)
        {
            if (asignacion.AsignacionID <= 0)
                throw new Exception("ID de asignación inválido");

            if (asignacion.ReparacionID <= 0)
                throw new Exception("Debe seleccionar una reparación");

            if (asignacion.TecnicoID <= 0)
                throw new Exception("Debe seleccionar un técnico");

            return AsignacionDAL.Modificar(asignacion);
        }

        public static bool Borrar(int asignacionID)
        {
            if (asignacionID <= 0)
                throw new Exception("ID de asignación inválido");

            return AsignacionDAL.Borrar(asignacionID);
        }
    }
}
