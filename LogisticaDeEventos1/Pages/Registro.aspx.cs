

using System;
using LogisticaEntidad;
using LogisticaDatos;

namespace LogisticaPresentacion.Presentacion.Pages
{
    public partial class Registro : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Se ejecuta al cargar la página
        }

        protected void btnRegistrar_Click(object sender, EventArgs e)
        {
            // Validar que los campos no estén vacíos
            if (string.IsNullOrEmpty(txtNombre.Text) ||
                string.IsNullOrEmpty(txtCorreo.Text) ||
                string.IsNullOrEmpty(txtContrasena.Text))
            {
                lblMensaje.Text = "Todos los campos son obligatorios";
                lblMensaje.CssClass = "mensaje error";
                return;
            }

            // Crear objeto usuario
            EUsuario usuario = new EUsuario();
            usuario.Nombre = txtNombre.Text.Trim();
            usuario.Correo = txtCorreo.Text.Trim();
            usuario.Contrasena = txtContrasena.Text; // En producción debes encriptarla

            // Llamar a la capa de datos
            DUsuario dUsuario = new DUsuario();
            int usuarioID = dUsuario.RegistrarUsuario(usuario);

            if (usuarioID > 0)
            {
                lblMensaje.Text = "¡Registro exitoso! Redirigiendo al login...";
                lblMensaje.CssClass = "mensaje exito";

                // Redirigir al login después de 2 segundos
                Response.AddHeader("REFRESH", "2;URL=Login.aspx");
            }
            else
            {
                lblMensaje.Text = "El correo ya está registrado";
                lblMensaje.CssClass = "mensaje error";
            }
        }
    }
}