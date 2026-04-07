// DEvento.cs
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using LogisticaEntidad;

namespace LogisticaDatos
{
    public class DEvento
    {
        private Conexion conexion = new Conexion();

        // Crear evento
        public int CrearEvento(EEvento evento)
        {
            SqlParameter[] parametros = new SqlParameter[]
            {
        new SqlParameter("@UsuarioID", evento.UsuarioID),
        new SqlParameter("@NombreEvento", evento.NombreEvento),
        new SqlParameter("@Fecha", evento.Fecha),
        new SqlParameter("@Hora", evento.Hora),
        new SqlParameter("@Lugar", evento.Lugar),
        new SqlParameter("@Descripcion", evento.Descripcion),
        new SqlParameter("@CapacidadMaxima", evento.CapacidadMaxima),
        new SqlParameter("@Categoria", evento.Categoria ?? "General"),
        new SqlParameter("@ImagenUrl", (object)evento.ImagenUrl ?? DBNull.Value) // 🔥 NUEVO
            };

            DataTable dt = conexion.EjecutarConsulta("sp_CrearEvento", parametros);

            if (dt.Rows.Count > 0)
            {
                return Convert.ToInt32(dt.Rows[0]["EventoID"]);
            }
            return -1;
        }

        // Editar evento
        public bool EditarEvento(EEvento evento)
        {
            SqlParameter[] parametros = new SqlParameter[]
            {
        new SqlParameter("@EventoID", evento.EventoID),
        new SqlParameter("@UsuarioID", evento.UsuarioID),
        new SqlParameter("@NombreEvento", evento.NombreEvento),
        new SqlParameter("@Fecha", evento.Fecha),
        new SqlParameter("@Hora", evento.Hora),
        new SqlParameter("@Lugar", evento.Lugar),
        new SqlParameter("@Descripcion", evento.Descripcion),
        new SqlParameter("@CapacidadMaxima", evento.CapacidadMaxima),
        new SqlParameter("@Categoria", evento.Categoria ?? "General"),
        new SqlParameter("@ImagenUrl", (object)evento.ImagenUrl ?? DBNull.Value) // 🔥 NUEVO
            };

            DataTable dt = conexion.EjecutarConsulta("sp_EditarEvento", parametros);

            if (dt.Rows.Count > 0)
            {
                return Convert.ToInt32(dt.Rows[0]["Resultado"]) == 1;
            }
            return false;
        }

        // Obtener todos los eventos activos
        public List<EEvento> ObtenerEventosActivos()
        {
            List<EEvento> lista = new List<EEvento>();
            DataTable dt = conexion.EjecutarConsulta("sp_ObtenerEventosActivos");

            foreach (DataRow row in dt.Rows)
            {
                EEvento evento = new EEvento();
                evento.EventoID = Convert.ToInt32(row["EventoID"]);
                evento.NombreEvento = row["NombreEvento"].ToString();
                evento.Fecha = Convert.ToDateTime(row["Fecha"]);
                evento.Hora = (TimeSpan)row["Hora"];
                evento.Lugar = row["Lugar"].ToString();
                evento.CuposDisponibles = Convert.ToInt32(row["CuposDisponibles"]);
                evento.CapacidadMaxima = Convert.ToInt32(row["CapacidadMaxima"]);
                evento.Categoria = row["Categoria"].ToString();
                evento.NombreCreador = row["Creador"].ToString();

                // 🔥 NUEVO: Cargar ImagenUrl si existe
                if (dt.Columns.Contains("ImagenUrl") && row["ImagenUrl"] != DBNull.Value)
                {
                    evento.ImagenUrl = row["ImagenUrl"].ToString();
                }

                lista.Add(evento);
            }
            return lista;
        }

        // Obtener eventos por categoría
        // En DEvento.cs - ObtenerEventosPorCategoria
        public List<EEvento> ObtenerEventosPorCategoria(string categoria)
        {
            List<EEvento> lista = new List<EEvento>();
            SqlParameter[] parametros = new SqlParameter[]
            {
        new SqlParameter("@Categoria", categoria)
            };

            DataTable dt = conexion.EjecutarConsulta("sp_ObtenerEventosPorCategoria", parametros);

            foreach (DataRow row in dt.Rows)
            {
                EEvento evento = new EEvento();
                evento.EventoID = Convert.ToInt32(row["EventoID"]);
                evento.NombreEvento = row["NombreEvento"].ToString();
                evento.Fecha = Convert.ToDateTime(row["Fecha"]);
                evento.Hora = (TimeSpan)row["Hora"];
                evento.Lugar = row["Lugar"].ToString();
                evento.CuposDisponibles = Convert.ToInt32(row["CuposDisponibles"]);
                evento.CapacidadMaxima = Convert.ToInt32(row["CapacidadMaxima"]);
                evento.Categoria = row["Categoria"].ToString();
                evento.NombreCreador = row["Creador"].ToString();

                // 🔥 IMPORTANTE: Incluir ImagenUrl
                if (dt.Columns.Contains("ImagenUrl") && row["ImagenUrl"] != DBNull.Value)
                {
                    evento.ImagenUrl = row["ImagenUrl"].ToString();
                }

                lista.Add(evento);
            }
            return lista;
        }

        // Obtener evento por ID
        public EEvento ObtenerEventoPorID(int eventoID)
        {
            SqlParameter[] parametros = new SqlParameter[]
            {
        new SqlParameter("@EventoID", eventoID)
            };

            DataTable dt = conexion.EjecutarConsulta("sp_ObtenerEventoPorID", parametros);

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                EEvento evento = new EEvento();
                evento.EventoID = Convert.ToInt32(row["EventoID"]);
                evento.UsuarioID = Convert.ToInt32(row["UsuarioID"]);
                evento.NombreEvento = row["NombreEvento"].ToString();
                evento.Fecha = Convert.ToDateTime(row["Fecha"]);
                evento.Hora = (TimeSpan)row["Hora"];
                evento.Lugar = row["Lugar"].ToString();
                evento.Descripcion = row["Descripcion"].ToString();
                evento.CapacidadMaxima = Convert.ToInt32(row["CapacidadMaxima"]);
                evento.CuposDisponibles = Convert.ToInt32(row["CuposDisponibles"]);
                evento.Categoria = row["Categoria"].ToString();

                // 🔥 NUEVO: Cargar ImagenUrl si existe
                if (row.Table.Columns.Contains("ImagenUrl") && row["ImagenUrl"] != DBNull.Value)
                {
                    evento.ImagenUrl = row["ImagenUrl"].ToString();
                }

                evento.NombreCreador = row["Creador"].ToString();
                evento.TotalInscritos = Convert.ToInt32(row["TotalInscritos"]);
                return evento;
            }
            return null;
        }
        public List<string> ObtenerCategorias()
        {
            List<string> categorias = new List<string>();
            DataTable dt = conexion.EjecutarConsulta("sp_ObtenerCategorias");

            foreach (DataRow row in dt.Rows)
            {
                categorias.Add(row["Categoria"].ToString());
            }

            return categorias;
        }

        // Eliminar evento
        public bool EliminarEvento(int eventoID, int usuarioID)
        {
            SqlParameter[] parametros = new SqlParameter[]
            {
        new SqlParameter("@EventoID", eventoID),
        new SqlParameter("@UsuarioID", usuarioID)
            };

            DataTable dt = conexion.EjecutarConsulta("sp_EliminarEvento", parametros);

            if (dt.Rows.Count > 0)
            {
                return Convert.ToInt32(dt.Rows[0]["Resultado"]) == 1;
            }

            return false;
        }
    }
}