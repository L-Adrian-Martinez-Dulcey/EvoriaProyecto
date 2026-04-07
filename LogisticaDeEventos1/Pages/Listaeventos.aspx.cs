using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using LogisticaEntidad;
using LogisticaDatos;

namespace LogisticaPresentacion.Presentacion.Pages
{
    public partial class ListaEventos : System.Web.UI.Page
    {
        private DEvento dEvento = new DEvento();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UsuarioID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                lblBienvenida.Text = Session["Nombre"].ToString();
                CargarFiltros();
                CargarEventos();
                CargarEventosPorCategoria();
            }
        }

        private void CargarFiltros()
        {
            var categorias = dEvento.ObtenerCategorias();
            var listaFiltros = new List<object>();
            string categoriaFiltro = ViewState["CategoriaFiltro"] as string ?? "";

            listaFiltros.Add(new
            {
                Categoria = "Todos",
                CssClass = string.IsNullOrEmpty(categoriaFiltro) ? "filtro-btn activo" : "filtro-btn"
            });

            foreach (var cat in categorias)
            {
                listaFiltros.Add(new
                {
                    Categoria = cat,
                    CssClass = categoriaFiltro == cat ? "filtro-btn activo" : "filtro-btn"
                });
            }

            rptFiltros.DataSource = listaFiltros;
            rptFiltros.DataBind();
        }

        private void CargarEventos()
        {
            string categoriaFiltro = ViewState["CategoriaFiltro"] as string ?? "";
            List<EEvento> eventos;

            if (string.IsNullOrEmpty(categoriaFiltro) || categoriaFiltro == "Todos")
            {
                eventos = dEvento.ObtenerEventosActivos();
                lblTituloSeccion.Text = "Todos los Eventos";
            }
            else
            {
                eventos = dEvento.ObtenerEventosPorCategoria(categoriaFiltro);
                lblTituloSeccion.Text = "Eventos: " + categoriaFiltro;
            }

            rptEventos.DataSource = eventos;
            rptEventos.DataBind();

            if (eventos.Count == 0)
            {
                lblMensaje.Text = "No hay eventos disponibles en esta categoría.";
            }
            else
            {
                lblMensaje.Text = "";
            }
        }

        private void CargarEventosPorCategoria()
        {
            var categorias = dEvento.ObtenerCategorias();
            var secciones = new List<object>();
            int id = 0;

            foreach (var cat in categorias)
            {
                var eventosCat = dEvento.ObtenerEventosPorCategoria(cat);

                if (eventosCat.Count > 0)
                {
                    secciones.Add(new
                    {
                        CategoriaID = "Cat" + id++,
                        NombreCategoria = cat,
                        Eventos = eventosCat
                    });
                }
            }

            rptSeccionesCategoria.DataSource = secciones;
            rptSeccionesCategoria.DataBind();
        }

        protected void rptFiltros_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Filtrar")
            {
                string categoria = e.CommandArgument.ToString();
                ViewState["CategoriaFiltro"] = categoria == "Todos" ? "" : categoria;
                CargarFiltros();
                CargarEventos();
            }
        }

        protected void rptSeccionesCategoria_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                try
                {
                    dynamic data = e.Item.DataItem;
                    var rptEventosCategoria = (Repeater)e.Item.FindControl("rptEventosCategoria");

                    if (rptEventosCategoria != null && data != null)
                    {
                        var eventos = data.Eventos as List<EEvento>;
                        if (eventos != null)
                        {
                            rptEventosCategoria.DataSource = eventos;
                            rptEventosCategoria.DataBind();
                        }
                    }
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error en ItemDataBound: " + ex.Message);
                }
            }
        }

        protected void btnCerrarSesion_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");
        }
    }
}