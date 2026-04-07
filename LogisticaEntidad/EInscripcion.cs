using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace LogisticaEntidad
{
    public class EInscripcion
    {
        public int InscripcionID { get; set; }
        public int UsuarioID { get; set; }
        public int EventoID { get; set; }
        public DateTime FechaInscripcion { get; set; }

        // Campos adicionales para mostrar información
        public string NombreUsuario { get; set; }
        public string NombreEvento { get; set; }
    }
}
