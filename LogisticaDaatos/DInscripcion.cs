// DInscripcion.cs
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using LogisticaEntidad;

namespace LogisticaDatos
{
    public class DInscripcion
    {
        private Conexion conexion = new Conexion();

        // Inscribirse a evento
        public string InscribirseEvento(int usuarioID, int eventoID)
        {
            SqlParameter[] parametros = new SqlParameter[]
            {
                new SqlParameter("@UsuarioID", usuarioID),
                new SqlParameter("@EventoID", eventoID)
            };

            DataTable dt = conexion.EjecutarConsulta("sp_InscribirseEvento", parametros);

            if (dt.Rows.Count > 0)
            {
                return dt.Rows[0]["Mensaje"].ToString();
            }
            return "Error al inscribirse";
        }

    
        public List<EEvento> ObtenerMisEventos(int usuarioID)
        {
            List<EEvento> lista = new List<EEvento>();

            SqlParameter[] parametros = new SqlParameter[]
            {
        new SqlParameter("@UsuarioID", usuarioID)
            };

            DataTable dt = conexion.EjecutarConsulta("sp_ObtenerMisEventos", parametros);

            foreach (DataRow row in dt.Rows)
            {
                EEvento evento = new EEvento();
                evento.Tipo = row["Tipo"].ToString();
                evento.EventoID = Convert.ToInt32(row["EventoID"]);
                evento.NombreEvento = row["NombreEvento"].ToString();
                evento.Fecha = Convert.ToDateTime(row["Fecha"]);
                evento.Hora = (TimeSpan)row["Hora"];
                evento.Lugar = row["Lugar"].ToString();
                evento.CuposDisponibles = Convert.ToInt32(row["CuposDisponibles"]);
                evento.CapacidadMaxima = Convert.ToInt32(row["CapacidadMaxima"]);
                evento.Categoria = row["Categoria"].ToString(); 

                lista.Add(evento);
            }

            return lista;
        }
    }
    }