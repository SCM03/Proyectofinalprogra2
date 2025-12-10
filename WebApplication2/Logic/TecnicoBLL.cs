using System;
using System.Collections.Generic;
using WebApplication2.Data;
using WebApplication2.Models;

namespace WebApplication2.Logic
{
    public class TecnicoBLL
    {
        public static int Crear(Tecnico tecnico)
        {
            // Validaciones
            if (string.IsNullOrWhiteSpace(tecnico.Nombre))
                throw new Exception("El nombre del técnico es requerido");

            if (string.IsNullOrWhiteSpace(tecnico.Especialidad))
                throw new Exception("La especialidad del técnico es requerida");

            return TecnicoDAL.Crear(tecnico);
        }

        public static List<Tecnico> Consultar()
        {
            return TecnicoDAL.Consultar();
        }

        public static Tecnico ConsultarPorID(int tecnicoID)
        {
            if (tecnicoID <= 0)
                throw new Exception("ID de técnico inválido");

            return TecnicoDAL.ConsultarPorID(tecnicoID);
        }

        public static bool Modificar(Tecnico tecnico)
        {
            if (tecnico.TecnicoID <= 0)
                throw new Exception("ID de técnico inválido");

            if (string.IsNullOrWhiteSpace(tecnico.Nombre))
                throw new Exception("El nombre del técnico es requerido");

            if (string.IsNullOrWhiteSpace(tecnico.Especialidad))
                throw new Exception("La especialidad del técnico es requerida");

            return TecnicoDAL.Modificar(tecnico);
        }

        public static bool Borrar(int tecnicoID)
        {
            if (tecnicoID <= 0)
                throw new Exception("ID de técnico inválido");

            return TecnicoDAL.Borrar(tecnicoID);
        }
    }
}
