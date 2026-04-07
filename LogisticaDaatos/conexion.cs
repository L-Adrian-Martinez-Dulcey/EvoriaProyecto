// Conexion.cs
using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace LogisticaDatos
{
    public class Conexion
    {
        private string cadenaConexion;

        public Conexion()
        {
            // ✅ Verificar que exista la cadena de conexión
            if (ConfigurationManager.ConnectionStrings["MiConexion"] == null)
            {
                throw new Exception("ERROR: No se encontró 'MiConexion' en Web.config");
            }

            cadenaConexion = ConfigurationManager.ConnectionStrings["MiConexion"].ConnectionString;

            if (string.IsNullOrEmpty(cadenaConexion))
            {
                throw new Exception("ERROR: La cadena de conexión está vacía");
            }
        }

        public DataTable EjecutarConsulta(string nombreProcedimiento, SqlParameter[] parametros = null)
        {
            DataTable dt = new DataTable();

            try
            {
                using (SqlConnection con = new SqlConnection(cadenaConexion))
                {
                    con.Open(); // ✅ Abrir conexión explícitamente

                    using (SqlCommand cmd = new SqlCommand(nombreProcedimiento, con))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;

                        if (parametros != null)
                        {
                            cmd.Parameters.AddRange(parametros);
                        }

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            da.Fill(dt);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                throw new Exception("Error en EjecutarConsulta: " + ex.Message, ex);
            }

            return dt;
        }
    }
}