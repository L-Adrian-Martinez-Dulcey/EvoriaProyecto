using System;
using LogisticaEntidad;
using LogisticaDatos;

namespace LogisticaPresentacion.Presentacion.Pages
{
    public partial class DetalleDeEventos : System.Web.UI.Page
    {
        private int eventoID;
        private EEvento evento;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UsuarioID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (Request.QueryString["id"] == null)
            {
                Response.Redirect("ListaEventos.aspx");
                return;
            }

            eventoID = Convert.ToInt32(Request.QueryString["id"]);

            if (!IsPostBack)
            {
                CargarEvento();
            }
        }

        private void CargarEvento()
        {
            try
            {
                DEvento dEvento = new DEvento();
                evento = dEvento.ObtenerEventoPorID(eventoID);

                if (evento == null)
                {
                    Response.Redirect("ListaEventos.aspx");
                    return;
                }

                // ============================================
                // IMAGEN ELIMINADA - NO SE MUESTRA NINGUNA IMAGEN
                // ============================================

                // DATOS BÁSICOS
                lblCategoria.Text = evento.Categoria;
                lblNombreEvento.Text = evento.NombreEvento;
                lblDescripcion.Text = evento.Descripcion;
                lblLugar.Text = evento.Lugar;
                lblCreador.Text = evento.NombreCreador;
                lblFecha.Text = evento.Fecha.ToString("dd/MM/yyyy");
                lblHora.Text = evento.Hora.ToString(@"hh\:mm");
                lblFechaDia.Text = evento.Fecha.ToString("dd");
                lblFechaMes.Text = evento.Fecha.ToString("MMM").ToUpper();
                lblHoraDestacada.Text = evento.Hora.ToString(@"hh\:mm") + " HR";

                // CUPOS
                int cuposDisponibles = evento.CuposDisponibles;
                int capacidadMaxima = evento.CapacidadMaxima;
                lblCuposActuales.Text = cuposDisponibles.ToString();
                lblCapacidadMaxima.Text = capacidadMaxima.ToString();

                int porcentaje = 100 - ((cuposDisponibles * 100) / capacidadMaxima);
                progressFill.Style.Add("width", porcentaje + "%");

                if (cuposDisponibles <= 0)
                {
                    lblEstadoCupos.Text = "Evento lleno";
                    lblBadgeLleno.Visible = true;
                    btnInscribirse.Text = "Evento Lleno";
                    btnInscribirse.Enabled = false;
                }
                else if (cuposDisponibles <= 5)
                {
                    lblEstadoCupos.Text = "¡Últimos " + cuposDisponibles + " cupos!";
                    btnInscribirse.Text = "Inscribirme";
                    btnInscribirse.Enabled = true;
                }
                else
                {
                    lblEstadoCupos.Text = cuposDisponibles + " cupos disponibles";
                    btnInscribirse.Text = "Inscribirme";
                    btnInscribirse.Enabled = true;
                }

                // BOTONES DE ACCIÓN (Editar y Eliminar solo para el creador)
                int usuarioID = Convert.ToInt32(Session["UsuarioID"]);
                if (evento.UsuarioID == usuarioID)
                {
                    hlEditar.Visible = true;
                    hlEditar.NavigateUrl = "EditarEvento.aspx?id=" + eventoID;
                    btnEliminar.Visible = true;
                    btnInscribirse.Visible = false;
                }
                else
                {
                    hlEditar.Visible = false;
                    btnEliminar.Visible = false;
                    btnInscribirse.Visible = true;
                }
            }
            catch (Exception ex)
            {
                lblMensaje.Text = "Error: " + ex.Message;
                lblMensaje.CssClass = "mensaje mensaje-error";
            }
        }

        protected void btnInscribirse_Click(object sender, EventArgs e)
        {
            try
            {
                int usuarioID = Convert.ToInt32(Session["UsuarioID"]);
                DInscripcion dInscripcion = new DInscripcion();
                string resultado = dInscripcion.InscribirseEvento(usuarioID, eventoID);

                lblMensaje.Text = resultado;
                lblMensaje.CssClass = resultado.Contains("exitosa") ? "mensaje mensaje-exito" : "mensaje mensaje-error";

                if (resultado.Contains("exitosa"))
                {
                    btnInscribirse.Enabled = false;
                    btnInscribirse.Text = "¡Inscrito!";
                    CargarEvento(); // Recargar para actualizar cupos
                }
            }
            catch (Exception ex)
            {
                lblMensaje.Text = "Error al inscribirse: " + ex.Message;
                lblMensaje.CssClass = "mensaje mensaje-error";
            }
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            try
            {
                int usuarioID = Convert.ToInt32(Session["UsuarioID"]);
                DEvento dEvento = new DEvento();
                bool resultado = dEvento.EliminarEvento(eventoID, usuarioID);

                if (resultado)
                {
                    lblMensaje.Text = "✅ Evento eliminado exitosamente. Redirigiendo...";
                    lblMensaje.CssClass = "mensaje mensaje-exito";
                    Response.AddHeader("REFRESH", "2;URL=ListaEventos.aspx");
                }
                else
                {
                    lblMensaje.Text = "❌ No tienes permiso para eliminar este evento";
                    lblMensaje.CssClass = "mensaje mensaje-error";
                }
            }
            catch (Exception ex)
            {
                lblMensaje.Text = "Error al eliminar: " + ex.Message;
                lblMensaje.CssClass = "mensaje mensaje-error";
            }
        }
    }
}