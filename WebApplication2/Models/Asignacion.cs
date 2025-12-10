using System;

namespace WebApplication2.Models
{
    public class Asignacion
    {
        public int AsignacionID { get; set; }
        public int ReparacionID { get; set; }
        public int TecnicoID { get; set; }
        public DateTime FechaAsignacion { get; set; }
        
        // Propiedades adicionales para mostrar en vistas
        public string NombreTecnico { get; set; }
        public string Especialidad { get; set; }
        public string EstadoReparacion { get; set; }
        public string TipoEquipo { get; set; }
        public string Modelo { get; set; }
    }
}
