using System;

namespace WebApplication2.Models
{
    public class DetalleReparacion
    {
        public int DetalleID { get; set; }
        public int ReparacionID { get; set; }
        public string Descripcion { get; set; }
        public DateTime FechaInicio { get; set; }
        public DateTime? FechaFin { get; set; }
        
        // Propiedades adicionales para mostrar en vistas
        public string EstadoReparacion { get; set; }
        public string TipoEquipo { get; set; }
        public string Modelo { get; set; }
    }
}
