using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using WebApplication2.Models;

namespace WebApplication2.Data
{
    public class TecnicoDAL
    {
        public static int Crear(Tecnico tecnico)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@Nombre", tecnico.Nombre),
                new SqlParameter("@Especialidad", tecnico.Especialidad)
            };

            object result = ConexionDB.ExecuteScalar("sp_CrearTecnico", parameters);
            return result != null ? Convert.ToInt32(result) : 0;
        }

        public static List<Tecnico> Consultar()
        {
            List<Tecnico> tecnicos = new List<Tecnico>();
            DataTable dt = ConexionDB.ExecuteQuery("sp_ConsultarTecnicos");

            foreach (DataRow row in dt.Rows)
            {
                tecnicos.Add(new Tecnico
                {
                    TecnicoID = Convert.ToInt32(row["TecnicoID"]),
                    Nombre = row["Nombre"].ToString(),
                    Especialidad = row["Especialidad"].ToString()
                });
            }

            return tecnicos;
        }

        public static Tecnico ConsultarPorID(int tecnicoID)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@TecnicoID", tecnicoID)
            };

            DataTable dt = ConexionDB.ExecuteQuery("sp_ConsultarTecnicoPorID", parameters);

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                return new Tecnico
                {
                    TecnicoID = Convert.ToInt32(row["TecnicoID"]),
                    Nombre = row["Nombre"].ToString(),
                    Especialidad = row["Especialidad"].ToString()
                };
            }

            return null;
        }

        public static bool Modificar(Tecnico tecnico)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@TecnicoID", tecnico.TecnicoID),
                new SqlParameter("@Nombre", tecnico.Nombre),
                new SqlParameter("@Especialidad", tecnico.Especialidad)
            };

            return ConexionDB.ExecuteNonQuery("sp_ModificarTecnico", parameters) > 0;
        }

        public static bool Borrar(int tecnicoID)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@TecnicoID", tecnicoID)
            };

            return ConexionDB.ExecuteNonQuery("sp_BorrarTecnico", parameters) > 0;
        }
    }
}
