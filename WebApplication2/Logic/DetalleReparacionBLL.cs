using System;
using System.Collections.Generic;
using WebApplication2.Data;
using WebApplication2.Models;

namespace WebApplication2.Logic
{
    public class DetalleReparacionBLL
    {
        public static int Crear(DetalleReparacion detalle)
        {
            // Validaciones
            if (detalle.ReparacionID <= 0)
                throw new Exception("Debe seleccionar una reparación");

            if (string.IsNullOrWhiteSpace(detalle.Descripcion))
                throw new Exception("La descripción es requerida");

            return DetalleReparacionDAL.Crear(detalle);
        }

        public static List<DetalleReparacion> Consultar()
        {
            return DetalleReparacionDAL.Consultar();
        }

        public static List<DetalleReparacion> ConsultarPorReparacion(int reparacionID)
        {
            if (reparacionID <= 0)
                throw new Exception("ID de reparación inválido");

            return DetalleReparacionDAL.ConsultarPorReparacion(reparacionID);
        }

        public static DetalleReparacion ConsultarPorID(int detalleID)
        {
            if (detalleID <= 0)
                throw new Exception("ID de detalle inválido");

            return DetalleReparacionDAL.ConsultarPorID(detalleID);
        }

        public static bool Modificar(DetalleReparacion detalle)
        {
            if (detalle.DetalleID <= 0)
                throw new Exception("ID de detalle inválido");

            if (detalle.ReparacionID <= 0)
                throw new Exception("Debe seleccionar una reparación");

            if (string.IsNullOrWhiteSpace(detalle.Descripcion))
                throw new Exception("La descripción es requerida");

            return DetalleReparacionDAL.Modificar(detalle);
        }

        public static bool Borrar(int detalleID)
        {
            if (detalleID <= 0)
                throw new Exception("ID de detalle inválido");

            return DetalleReparacionDAL.Borrar(detalleID);
        }
    }
}
