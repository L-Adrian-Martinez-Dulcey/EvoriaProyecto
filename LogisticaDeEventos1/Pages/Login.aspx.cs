using System;
using LogisticaEntidad;
using LogisticaDatos;

namespace LogisticaPresentacion.Presentacion.Pages
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtCorreo.Text) || string.IsNullOrEmpty(txtContrasena.Text))
            {
                lblMensaje.Text = "Ingrese correo y contraseña";
                lblMensaje.CssClass = "mensaje error";
                return;
            }

            DUsuario dUsuario = new DUsuario();
            EUsuario usuario = dUsuario.IniciarSesion(txtCorreo.Text.Trim(), txtContrasena.Text);

            if (usuario != null)
            {
                Session["UsuarioID"] = usuario.UsuarioID;
                Session["Nombre"] = usuario.Nombre;
                Response.Redirect("ListaEventos.aspx");
            }
            else
            {
                lblMensaje.Text = "Correo o contraseña incorrectos";
                lblMensaje.CssClass = "mensaje error";
            }
        }
    }
}