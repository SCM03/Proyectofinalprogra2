using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using WebApplication2.Models;

namespace WebApplication2.Data
{
    public class ReparacionDAL
    {
        public static int Crear(Reparacion reparacion)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@EquipoID", reparacion.EquipoID),
                new SqlParameter("@EstadoReparacion", reparacion.Estado),
                new SqlParameter("@FechaIngreso", reparacion.FechaSolicitud),
            };

            object result = ConexionDB.ExecuteScalar("sp_CrearReparacion", parameters);
            return result != null ? Convert.ToInt32(result) : 0;
        }

        public static List<Reparacion> Consultar()
        {
            List<Reparacion> reparaciones = new List<Reparacion>();
            DataTable dt = ConexionDB.ExecuteQuery("sp_ConsultarReparaciones");

            foreach (DataRow row in dt.Rows)
            {
                reparaciones.Add(new Reparacion
                {
                    ReparacionID = Convert.ToInt32(row["ReparacionID"]),
                    EquipoID = Convert.ToInt32(row["EquipoID"]),
                    FechaSolicitud = Convert.ToDateTime(row["FechaSolicitud"]),
                    Estado = row["Estado"].ToString(),
                    TipoEquipo = row["TipoEquipo"].ToString(),
                    Modelo = row["Modelo"].ToString(),
                    NombreUsuario = row["Nombre"].ToString()
                });
            }

            return reparaciones;
        }

        public static Reparacion ConsultarPorID(int reparacionID)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@ReparacionID", reparacionID)
            };

            DataTable dt = ConexionDB.ExecuteQuery("sp_ConsultarReparacionPorID", parameters);

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                return new Reparacion
                {
                    ReparacionID = Convert.ToInt32(row["ReparacionID"]),
                    EquipoID = Convert.ToInt32(row["EquipoID"]),
                    FechaSolicitud = Convert.ToDateTime(row["FechaSolicitud"]),
                    Estado = row["Estado"].ToString()
                    

                };
            }

            return null;
        }

        public static bool Modificar(Reparacion reparacion)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@ReparacionID", reparacion.ReparacionID),
                new SqlParameter("@EquipoID", reparacion.EquipoID),
                new SqlParameter("@FechaIngreso", reparacion.FechaSolicitud),
                new SqlParameter("@EstadoReparacion", reparacion.Estado)
            };

            return ConexionDB.ExecuteNonQuery("sp_ModificarReparacion", parameters) > 0;
        }

        public static bool Borrar(int reparacionID)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@ReparacionID", reparacionID)
            };

            return ConexionDB.ExecuteNonQuery("sp_BorrarReparacion", parameters) > 0;
        }
    }
}
