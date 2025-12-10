using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using WebApplication2.Models;

namespace WebApplication2.Data
{
    public class DetalleReparacionDAL
    {
        public static int Crear(DetalleReparacion detalle)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@ReparacionID", detalle.ReparacionID),
                new SqlParameter("@Descripcion", detalle.Descripcion),
                new SqlParameter("@FechaInicio", detalle.FechaInicio),
                new SqlParameter("@FechaFin", detalle.FechaFin ?? (object)DBNull.Value)
            };

            object result = ConexionDB.ExecuteScalar("sp_CrearDetalleReparacion", parameters);
            return result != null ? Convert.ToInt32(result) : 0;
        }

        public static List<DetalleReparacion> Consultar()
        {
            List<DetalleReparacion> detalles = new List<DetalleReparacion>();
            DataTable dt = ConexionDB.ExecuteQuery("sp_ConsultarDetallesReparacion");

            foreach (DataRow row in dt.Rows)
            {
                detalles.Add(new DetalleReparacion
                {
                    DetalleID = Convert.ToInt32(row["DetalleID"]),
                    ReparacionID = Convert.ToInt32(row["ReparacionID"]),
                    Descripcion = row["Descripcion"].ToString(),
                    FechaInicio = Convert.ToDateTime(row["FechaInicio"]),
                    FechaFin = row["FechaFin"] != DBNull.Value ? Convert.ToDateTime(row["FechaFin"]) : (DateTime?)null,
                    EstadoReparacion = row["Estado"].ToString(),
                    TipoEquipo = row["TipoEquipo"].ToString(),
                    Modelo = row["Modelo"].ToString()
                });
            }

            return detalles;
        }

        public static List<DetalleReparacion> ConsultarPorReparacion(int reparacionID)
        {
            List<DetalleReparacion> detalles = new List<DetalleReparacion>();
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@ReparacionID", reparacionID)
            };

            DataTable dt = ConexionDB.ExecuteQuery("sp_ConsultarDetallesPorReparacion", parameters);

            foreach (DataRow row in dt.Rows)
            {
                detalles.Add(new DetalleReparacion
                {
                    DetalleID = Convert.ToInt32(row["DetalleID"]),
                    ReparacionID = Convert.ToInt32(row["ReparacionID"]),
                    Descripcion = row["Descripcion"].ToString(),
                    FechaInicio = Convert.ToDateTime(row["FechaInicio"]),
                    FechaFin = row["FechaFin"] != DBNull.Value ? Convert.ToDateTime(row["FechaFin"]) : (DateTime?)null
                });
            }

            return detalles;
        }

        public static DetalleReparacion ConsultarPorID(int detalleID)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@DetalleID", detalleID)
            };

            DataTable dt = ConexionDB.ExecuteQuery("sp_ConsultarDetallePorID", parameters);

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                return new DetalleReparacion
                {
                    DetalleID = Convert.ToInt32(row["DetalleID"]),
                    ReparacionID = Convert.ToInt32(row["ReparacionID"]),
                    Descripcion = row["Descripcion"].ToString(),
                    FechaInicio = Convert.ToDateTime(row["FechaInicio"]),
                    FechaFin = row["FechaFin"] != DBNull.Value ? Convert.ToDateTime(row["FechaFin"]) : (DateTime?)null
                };
            }

            return null;
        }

        public static bool Modificar(DetalleReparacion detalle)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@DetalleID", detalle.DetalleID),
                new SqlParameter("@ReparacionID", detalle.ReparacionID),
                new SqlParameter("@Descripcion", detalle.Descripcion),
                new SqlParameter("@FechaInicio", detalle.FechaInicio),
                new SqlParameter("@FechaFin", detalle.FechaFin ?? (object)DBNull.Value)
            };

            return ConexionDB.ExecuteNonQuery("sp_ModificarDetalleReparacion", parameters) > 0;
        }

        public static bool Borrar(int detalleID)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@DetalleID", detalleID)
            };

            return ConexionDB.ExecuteNonQuery("sp_BorrarDetalleReparacion", parameters) > 0;
        }
    }
}
