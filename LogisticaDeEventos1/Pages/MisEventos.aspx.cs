using System;
using System.Collections.Generic;
using LogisticaEntidad;
using LogisticaDatos;

namespace LogisticaPresentacion.Presentacion.Pages
{
    public partial class MisEventos : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UsuarioID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                lblBienvenida.Text = "Hola, " + Session["Nombre"].ToString();
                CargarMisEventos();
            }
        }

        private void CargarMisEventos()
        {
            try
            {
                int usuarioID = Convert.ToInt32(Session["UsuarioID"]);
                DInscripcion dInscripcion = new DInscripcion();

                // Obtener eventos del SP
                List<EEvento> eventos = dInscripcion.ObtenerMisEventos(usuarioID);

                List<EEvento> creados = new List<EEvento>();
                List<EEvento> inscritos = new List<EEvento>();

                // Separar por tipo usando la propiedad Tipo del SP
                foreach (EEvento evt in eventos)
                {
                    if (evt.Tipo == "Creado")
                    {
                        creados.Add(evt);
                    }
                    else if (evt.Tipo == "Inscrito")
                    {
                        inscritos.Add(evt);
                    }
                }

                // Cargar eventos creados
                if (creados.Count > 0)
                {
                    rptCreados.DataSource = creados;
                    rptCreados.DataBind();
                    lblSinCreados.Visible = false;
                }
                else
                {
                    rptCreados.DataSource = null;
                    rptCreados.DataBind();
                    lblSinCreados.Visible = true;
                }

                // Cargar eventos inscritos
                if (inscritos.Count > 0)
                {
                    rptInscritos.DataSource = inscritos;
                    rptInscritos.DataBind();
                    lblSinInscritos.Visible = false;
                }
                else
                {
                    rptInscritos.DataSource = null;
                    rptInscritos.DataBind();
                    lblSinInscritos.Visible = true;
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error en CargarMisEventos: " + ex.Message);
                // Mostrar error en la página si tienes un lblMensaje, sino silencioso
            }
        }

        protected void btnCerrarSesion_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");
        }
    }
}