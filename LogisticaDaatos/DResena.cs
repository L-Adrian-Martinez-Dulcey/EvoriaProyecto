using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using LogisticaEntidad;

namespace LogisticaDatos
{
    public class DResena
    {
        private Conexion conexion = new Conexion();

        // Insertar reseña
        public string InsertarResena(EResena resena)
        {
            SqlParameter[] parametros = new SqlParameter[]
            {
                new SqlParameter("@UsuarioID", resena.UsuarioID),
                new SqlParameter("@EventoID", resena.EventoID),
                new SqlParameter("@Calificacion", resena.Calificacion),
                new SqlParameter("@Comentario", resena.Comentario)
            };

            DataTable dt = conexion.EjecutarConsulta("sp_InsertarResena", parametros);

            if (dt.Rows.Count > 0)
            {
                return dt.Rows[0]["Mensaje"].ToString();
            }

            return "Error al publicar reseña";
        }

        // Obtener reseñas de un evento
        public List<EResena> ObtenerResenasEvento(int eventoID)
        {
            List<EResena> lista = new List<EResena>();
            SqlParameter[] parametros = new SqlParameter[]
            {
                new SqlParameter("@EventoID", eventoID)
            };

            DataTable dt = conexion.EjecutarConsulta("sp_ObtenerResenasEvento", parametros);

            foreach (DataRow row in dt.Rows)
            {
                EResena resena = new EResena();
                resena.ResenaID = Convert.ToInt32(row["ResenaID"]);
                resena.NombreUsuario = row["Usuario"].ToString();
                resena.Calificacion = Convert.ToInt32(row["Calificacion"]);
                resena.Comentario = row["Comentario"].ToString();
                resena.FechaResena = Convert.ToDateTime(row["FechaResena"]);
                lista.Add(resena);
            }

            return lista;
        }

        // Verificar si puede dejar reseña
        public bool PuedeDejarResena(int usuarioID, int eventoID, out string mensaje)
        {
            SqlParameter[] parametros = new SqlParameter[]
            {
                new SqlParameter("@UsuarioID", usuarioID),
                new SqlParameter("@EventoID", eventoID)
            };

            DataTable dt = conexion.EjecutarConsulta("sp_PuedeDejarResena", parametros);

            if (dt.Rows.Count > 0)
            {
                mensaje = dt.Rows[0]["Mensaje"].ToString();
                return Convert.ToBoolean(dt.Rows[0]["PuedeResenar"]);
            }

            mensaje = "Error al verificar";
            return false;
        }
    }
}