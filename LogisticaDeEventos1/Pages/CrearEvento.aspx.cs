using LogisticaDatos;
using LogisticaEntidad;
using System;
using System.IO;

namespace LogisticaPresentacion.Presentacion.Pages
{
    public partial class CrearEvento : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UsuarioID"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            // Fecha mínima para evitar fechas pasadas
            if (!IsPostBack)
            {
                txtFecha.Attributes["min"] = DateTime.Now.ToString("yyyy-MM-dd");
            }
        }

        protected void btnCrear_Click(object sender, EventArgs e)
        {
            // Validar campos obligatorios
            if (string.IsNullOrEmpty(txtNombre.Text) ||
                string.IsNullOrEmpty(txtFecha.Text) ||
                string.IsNullOrEmpty(txtHora.Text) ||
                string.IsNullOrEmpty(txtLugar.Text) ||
                string.IsNullOrEmpty(txtCapacidad.Text))
            {
                lblMensaje.Text = "❌ Todos los campos marcados con * son obligatorios";
                lblMensaje.CssClass = "mensaje mensaje-error";
                return;
            }

            // Validar que la fecha no sea pasada
            DateTime fechaEvento = Convert.ToDateTime(txtFecha.Text);
            if (fechaEvento < DateTime.Now.Date)
            {
                lblMensaje.Text = "❌ La fecha del evento no puede ser anterior a hoy";
                lblMensaje.CssClass = "mensaje mensaje-error";
                return;
            }

            // Validar capacidad
            int capacidad = Convert.ToInt32(txtCapacidad.Text);
            if (capacidad <= 0)
            {
                lblMensaje.Text = "❌ La capacidad debe ser mayor a 0";
                lblMensaje.CssClass = "mensaje mensaje-error";
                return;
            }

            EEvento evento = new EEvento();
            evento.UsuarioID = Convert.ToInt32(Session["UsuarioID"]);
            evento.NombreEvento = txtNombre.Text.Trim();
            evento.Fecha = Convert.ToDateTime(txtFecha.Text);
            evento.Hora = TimeSpan.Parse(txtHora.Text);
            evento.Lugar = txtLugar.Text.Trim();
            evento.Descripcion = txtDescripcion.Text.Trim();
            evento.CapacidadMaxima = capacidad;
            evento.Categoria = ddlCategoria.SelectedValue;

            // Guardar imagen si se seleccionó
            if (fuImagen.HasFile)
            {
                try
                {
                    // Validar extensión
                    string extension = Path.GetExtension(fuImagen.FileName).ToLower();
                    string[] extensionesPermitidas = { ".jpg", ".jpeg", ".png", ".gif", ".bmp" };

                    if (!Array.Exists(extensionesPermitidas, ext => ext == extension))
                    {
                        lblMensaje.Text = "❌ Formato no permitido. Usa JPG, PNG, GIF o BMP";
                        lblMensaje.CssClass = "mensaje mensaje-error";
                        return;
                    }

                    // Validar tamaño (5MB)
                    if (fuImagen.PostedFile.ContentLength > 5 * 1024 * 1024)
                    {
                        lblMensaje.Text = "❌ La imagen no debe superar los 5MB";
                        lblMensaje.CssClass = "mensaje mensaje-error";
                        return;
                    }

                    // Crear carpeta si no existe
                    string carpeta = Server.MapPath("~/Multimedia/Eventos/");
                    if (!Directory.Exists(carpeta))
                    {
                        Directory.CreateDirectory(carpeta);
                    }

                    // Generar nombre único
                    string nombreArchivo = Guid.NewGuid().ToString() + extension;
                    string rutaCompleta = Path.Combine(carpeta, nombreArchivo);

                    // Guardar imagen
                    fuImagen.SaveAs(rutaCompleta);
                    evento.ImagenUrl = "~/Multimedia/Eventos/" + nombreArchivo;
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error al guardar imagen: " + ex.Message);
                    evento.ImagenUrl = null;
                }
            }

            DEvento dEvento = new DEvento();
            int eventoID = dEvento.CrearEvento(evento);

            if (eventoID > 0)
            {
                lblMensaje.Text = "✅ ¡Evento creado exitosamente! Redirigiendo...";
                lblMensaje.CssClass = "mensaje mensaje-exito";
                Response.AddHeader("REFRESH", "2;URL=DetalleDeEventos.aspx?id=" + eventoID);
            }
            else
            {
                lblMensaje.Text = "❌ Error al crear el evento. Intenta nuevamente.";
                lblMensaje.CssClass = "mensaje mensaje-error";
            }
        }
    }
}