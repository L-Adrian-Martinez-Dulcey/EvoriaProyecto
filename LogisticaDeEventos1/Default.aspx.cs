using System;

namespace LogisticaPresentacion
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UsuarioID"] != null)
            {
                // Si hay sesión, ir a lista de eventos
                Response.Redirect("Presentacion/Pages/ListaEventos.aspx");
            }
            else
            {
                // Si no hay sesión, ir al login
                Response.Redirect("Presentacion/Pages/Login.aspx");
            }
        }
    }
}