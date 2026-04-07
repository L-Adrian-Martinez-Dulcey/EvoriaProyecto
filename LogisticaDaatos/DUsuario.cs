using System;
using System.Data;
using System.Data.SqlClient;
using LogisticaEntidad;


namespace LogisticaDatos
{
    public class DUsuario
    {
        private Conexion conexion = new Conexion();

        // Registrar nuevo usuario
        public int RegistrarUsuario(EUsuario usuario)
        {
            SqlParameter[] parametros = new SqlParameter[]
            {
                new SqlParameter("@Nombre", usuario.Nombre),
                new SqlParameter("@Correo", usuario.Correo),
                new SqlParameter("@Contrasena", usuario.Contrasena)
            };

            DataTable dt = conexion.EjecutarConsulta("sp_RegistrarUsuario", parametros);

            if (dt.Rows.Count > 0)
            {
                return Convert.ToInt32(dt.Rows[0]["UsuarioID"]);
            }

            return -1; // Error
        }

        // Iniciar sesión
        public EUsuario IniciarSesion(string correo, string contrasena)
        {
            SqlParameter[] parametros = new SqlParameter[]
            {
                new SqlParameter("@Correo", correo),
                new SqlParameter("@Contrasena", contrasena)
            };

            DataTable dt = conexion.EjecutarConsulta("sp_IniciarSesion", parametros);

            if (dt.Rows.Count > 0)
            {
                EUsuario usuario = new EUsuario();
                usuario.UsuarioID = Convert.ToInt32(dt.Rows[0]["UsuarioID"]);
                usuario.Nombre = dt.Rows[0]["Nombre"].ToString();
                usuario.Correo = dt.Rows[0]["Correo"].ToString();
                usuario.FechaRegistro = Convert.ToDateTime(dt.Rows[0]["FechaRegistro"]);
                return usuario;
            }

            return null; // No encontrado
        }

        // Obtener usuario por ID
        public EUsuario ObtenerUsuarioPorID(int usuarioID)
        {
            SqlParameter[] parametros = new SqlParameter[]
            {
                new SqlParameter("@UsuarioID", usuarioID)
            };

            DataTable dt = conexion.EjecutarConsulta("sp_ObtenerUsuarioPorID", parametros);

            if (dt.Rows.Count > 0)
            {
                EUsuario usuario = new EUsuario();
                usuario.UsuarioID = Convert.ToInt32(dt.Rows[0]["UsuarioID"]);
                usuario.Nombre = dt.Rows[0]["Nombre"].ToString();
                usuario.Correo = dt.Rows[0]["Correo"].ToString();
                usuario.FechaRegistro = Convert.ToDateTime(dt.Rows[0]["FechaRegistro"]);
                return usuario;
            }

            return null;
        }

        // Actualizar perfil
        public bool ActualizarUsuario(EUsuario usuario)
        {
            SqlParameter[] parametros = new SqlParameter[]
            {
                new SqlParameter("@UsuarioID", usuario.UsuarioID),
                new SqlParameter("@Nombre", usuario.Nombre),
                new SqlParameter("@Correo", usuario.Correo)
            };

            DataTable dt = conexion.EjecutarConsulta("sp_ActualizarUsuario", parametros);

            if (dt.Rows.Count > 0)
            {
                return Convert.ToInt32(dt.Rows[0]["Resultado"]) == 1;
            }

            return false;
        }
    }
}