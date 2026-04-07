using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace LogisticaEntidad
{
    public class EResena
    {
        public int ResenaID { get; set; }
        public int UsuarioID { get; set; }
        public int EventoID { get; set; }
        public int Calificacion { get; set; }
        public string Comentario { get; set; }
        public DateTime FechaResena { get; set; }

        // Campos adicionales para mostrar información
        public string NombreUsuario { get; set; }
    }
}
    