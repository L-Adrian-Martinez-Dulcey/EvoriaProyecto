using System;

namespace LogisticaEntidad
{
    public class EEvento
    {
        public int EventoID { get; set; }
        public int UsuarioID { get; set; }
        public string NombreEvento { get; set; }
        public DateTime Fecha { get; set; }
        public TimeSpan Hora { get; set; }
        public string Lugar { get; set; }
        public string Descripcion { get; set; }
        public int CapacidadMaxima { get; set; }
        public int CuposDisponibles { get; set; }
        public DateTime FechaCreacion { get; set; }
        public bool Activo { get; set; }
        public string Categoria { get; set; }

        // 🔥 NUEVA PROPIEDAD PARA LA IMAGEN
        public string ImagenUrl { get; set; }

        // Campos adicionales para mostrar información
        public string NombreCreador { get; set; }
        public int TotalInscritos { get; set; }
        public string Tipo { get; set; }
    }
}