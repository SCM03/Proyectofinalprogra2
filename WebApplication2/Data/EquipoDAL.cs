using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using WebApplication2.Models;

namespace WebApplication2.Data
{
    public class EquipoDAL
    {
        public static int Crear(Equipo equipo)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@TipoEquipo", equipo.TipoEquipo),
                new SqlParameter("@Modelo", equipo.Modelo),
                new SqlParameter("@UsuarioID", equipo.UsuarioID)
            };

            object result = ConexionDB.ExecuteScalar("sp_CrearEquipo", parameters);
            return result != null ? Convert.ToInt32(result) : 0;
        }

        public static List<Equipo> Consultar()
        {
            List<Equipo> equipos = new List<Equipo>();
            DataTable dt = ConexionDB.ExecuteQuery("sp_ConsultarEquipos");

            foreach (DataRow row in dt.Rows)
            {
                equipos.Add(new Equipo
                {
                    EquipoID = Convert.ToInt32(row["EquipoID"]),
                    TipoEquipo = row["TipoEquipo"].ToString(),
                    Modelo = row["Modelo"].ToString(),
                    UsuarioID = Convert.ToInt32(row["UsuarioID"]),
                    NombreUsuario = row["Nombre"].ToString()
                });
            }

            return equipos;
        }

        public static Equipo ConsultarPorID(int equipoID)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@EquipoID", equipoID)
            };

            DataTable dt = ConexionDB.ExecuteQuery("sp_ConsultarEquipoPorID", parameters);

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                return new Equipo
                {
                    EquipoID = Convert.ToInt32(row["EquipoID"]),
                    TipoEquipo = row["TipoEquipo"].ToString(),
                    Modelo = row["Modelo"].ToString(),
                    UsuarioID = Convert.ToInt32(row["UsuarioID"]),
                    NombreUsuario = row["Nombre"].ToString()
                };
            }

            return null;
        }

        public static bool Modificar(Equipo equipo)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@EquipoID", equipo.EquipoID),
                new SqlParameter("@TipoEquipo", equipo.TipoEquipo),
                new SqlParameter("@Modelo", equipo.Modelo),
                new SqlParameter("@UsuarioID", equipo.UsuarioID)
            };

            return ConexionDB.ExecuteNonQuery("sp_ModificarEquipo", parameters) > 0;
        }

        public static bool Borrar(int equipoID)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@EquipoID", equipoID)
            };

            return ConexionDB.ExecuteNonQuery("sp_BorrarEquipo", parameters) > 0;
        }
    }
}
