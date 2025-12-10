using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using WebApplication2.Models;

namespace WebApplication2.Data
{
    public class AsignacionDAL
    {
        public static int Crear(Asignacion asignacion)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@ReparacionID", asignacion.ReparacionID),
                new SqlParameter("@TecnicoID", asignacion.TecnicoID),
                new SqlParameter("@FechaAsignacion", asignacion.FechaAsignacion)
            };

            object result = ConexionDB.ExecuteScalar("sp_CrearAsignacion", parameters);
            return result != null ? Convert.ToInt32(result) : 0;
        }

        public static List<Asignacion> Consultar()
        {
            List<Asignacion> asignaciones = new List<Asignacion>();
            DataTable dt = ConexionDB.ExecuteQuery("sp_ConsultarAsignaciones");

            foreach (DataRow row in dt.Rows)
            {
                asignaciones.Add(new Asignacion
                {
                    AsignacionID = Convert.ToInt32(row["AsignacionID"]),
                    ReparacionID = Convert.ToInt32(row["ReparacionID"]),
                    TecnicoID = Convert.ToInt32(row["TecnicoID"]),
                    FechaAsignacion = Convert.ToDateTime(row["FechaAsignacion"]),
                    NombreTecnico = row["NombreTecnico"].ToString(),
                    Especialidad = row["Especialidad"].ToString(),
                    EstadoReparacion = row["EstadoReparacion"].ToString(),
                    TipoEquipo = row["TipoEquipo"].ToString(),
                    Modelo = row["Modelo"].ToString()
                });
            }

            return asignaciones;
        }

        public static Asignacion ConsultarPorID(int asignacionID)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@AsignacionID", asignacionID)
            };

            DataTable dt = ConexionDB.ExecuteQuery("sp_ConsultarAsignacionPorID", parameters);

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                return new Asignacion
                {
                    AsignacionID = Convert.ToInt32(row["AsignacionID"]),
                    ReparacionID = Convert.ToInt32(row["ReparacionID"]),
                    TecnicoID = Convert.ToInt32(row["TecnicoID"]),
                    FechaAsignacion = Convert.ToDateTime(row["FechaAsignacion"]),
                    NombreTecnico = row["NombreTecnico"].ToString(),
                    Especialidad = row["Especialidad"].ToString(),
                    EstadoReparacion = row["EstadoReparacion"].ToString()
                };
            }

            return null;
        }

        public static bool Modificar(Asignacion asignacion)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@AsignacionID", asignacion.AsignacionID),
                new SqlParameter("@ReparacionID", asignacion.ReparacionID),
                new SqlParameter("@TecnicoID", asignacion.TecnicoID),
                new SqlParameter("@FechaAsignacion", asignacion.FechaAsignacion)
            };

            return ConexionDB.ExecuteNonQuery("sp_ModificarAsignacion", parameters) > 0;
        }

        public static bool Borrar(int asignacionID)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@AsignacionID", asignacionID)
            };

            return ConexionDB.ExecuteNonQuery("sp_BorrarAsignacion", parameters) > 0;
        }
    }
}
