using System;

namespace WebApplication2.Models
{
    public class Reparacion
    {
        public int ReparacionID { get; set; }
        public int EquipoID { get; set; }
        public DateTime FechaSolicitud { get; set; }
        public string Estado { get; set; }
        
        // Propiedades adicionales para mostrar en vistas
        public string TipoEquipo { get; set; }
        public string Modelo { get; set; }
        public string NombreUsuario { get; set; }
    }
}
