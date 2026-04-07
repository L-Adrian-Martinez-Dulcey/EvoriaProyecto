using System;
using System.IO;
using LogisticaEntidad;
using LogisticaDatos;

namespace LogisticaPresentacion.Presentacion.Pages
{
    public partial class EditarEvento : System.Web.UI.Page
    {
        private int eventoID;
        private DEvento dEvento = new DEvento();
        private string imagenActualUrl = "";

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
                EEvento evento = dEvento.ObtenerEventoPorID(eventoID);

                if (evento == null)
                {
                    Response.Redirect("ListaEventos.aspx");
                    return;
                }

                // Verificar que sea el creador
                int usuarioID = Convert.ToInt32(Session["UsuarioID"]);
                if (evento.UsuarioID != usuarioID)
                {
                    Response.Redirect("ListaEventos.aspx");
                    return;
                }

                hfEventoID.Value = evento.EventoID.ToString();
                txtNombre.Text = evento.NombreEvento;
                txtFecha.Text = evento.Fecha.ToString("yyyy-MM-dd");
                txtHora.Text = evento.Hora.ToString(@"hh\:mm");
                txtLugar.Text = evento.Lugar;
                txtDescripcion.Text = evento.Descripcion;
                txtCapacidad.Text = evento.CapacidadMaxima.ToString();

                // Seleccionar categoría
                if (!string.IsNullOrEmpty(evento.Categoria))
                {
                    if (ddlCategoria.Items.FindByValue(evento.Categoria) != null)
                    {
                        ddlCategoria.SelectedValue = evento.Categoria;
                    }
                }

                // Guardar URL de la imagen actual
                imagenActualUrl = evento.ImagenUrl;

                // ============================================
                // VERIFICAR IMAGEN
                // ============================================
                divImagenActual.Visible = false;
                lblImagenActual.Visible = false;

                if (!string.IsNullOrEmpty(evento.ImagenUrl))
                {
                    string rutaFisica = Server.MapPath(evento.ImagenUrl);

                    if (File.Exists(rutaFisica))
                    {
                        // La imagen existe físicamente
                        imgEvento.Src = ResolveUrl(evento.ImagenUrl);
                        divImagenActual.Visible = true;
                        lblImagenActual.Visible = true;
                        lblImagenActual.Text = "✅ Imagen actual: " + Path.GetFileName(evento.ImagenUrl);
                        lblMensaje.Text = ""; // Limpiar mensajes de error
                    }
                    else
                    {
                        // La imagen no existe físicamente
                        lblMensaje.Text = "⚠️ La imagen existe en BD pero no en el servidor. Ruta: " + rutaFisica;
                        lblMensaje.CssClass = "mensaje mensaje-error";
                    }
                }
                // ============================================
            }
            catch (Exception ex)
            {
                lblMensaje.Text = "Error al cargar evento: " + ex.Message;
                lblMensaje.CssClass = "mensaje mensaje-error";
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            try
            {
                // Validar campos obligatorios
                if (string.IsNullOrEmpty(txtNombre.Text) ||
                    string.IsNullOrEmpty(txtFecha.Text) ||
                    string.IsNullOrEmpty(txtHora.Text) ||
                    string.IsNullOrEmpty(txtLugar.Text) ||
                    string.IsNullOrEmpty(txtCapacidad.Text))
                {
                    lblMensaje.Text = "Todos los campos son obligatorios";
                    lblMensaje.CssClass = "mensaje mensaje-error";
                    return;
                }

                EEvento evento = new EEvento();
                evento.EventoID = Convert.ToInt32(hfEventoID.Value);
                evento.UsuarioID = Convert.ToInt32(Session["UsuarioID"]);
                evento.NombreEvento = txtNombre.Text.Trim();
                evento.Fecha = Convert.ToDateTime(txtFecha.Text);
                evento.Hora = TimeSpan.Parse(txtHora.Text);
                evento.Lugar = txtLugar.Text.Trim();
                evento.Descripcion = txtDescripcion.Text.Trim();
                evento.CapacidadMaxima = Convert.ToInt32(txtCapacidad.Text);
                evento.Categoria = ddlCategoria.SelectedValue;

                // Manejo de la nueva imagen
                if (fuImagen.HasFile)
                {
                    // Validar tipo de archivo
                    string extension = Path.GetExtension(fuImagen.FileName).ToLower();
                    string[] extensionesPermitidas = { ".jpg", ".jpeg", ".png", ".gif", ".bmp" };

                    if (!Array.Exists(extensionesPermitidas, ext => ext == extension))
                    {
                        lblMensaje.Text = "Solo se permiten imágenes (JPG, PNG, GIF, BMP)";
                        lblMensaje.CssClass = "mensaje mensaje-error";
                        return;
                    }

                    // Validar tamaño (máximo 5MB)
                    if (fuImagen.PostedFile.ContentLength > 5 * 1024 * 1024)
                    {
                        lblMensaje.Text = "La imagen no debe superar los 5MB";
                        lblMensaje.CssClass = "mensaje mensaje-error";
                        return;
                    }

                    try
                    {
                        // Crear carpeta si no existe
                        string carpeta = Server.MapPath("~/Multimedia/Eventos/");
                        if (!Directory.Exists(carpeta))
                        {
                            Directory.CreateDirectory(carpeta);
                        }

                        // Generar nombre único
                        string nombreArchivo = Guid.NewGuid().ToString() + extension;
                        string rutaCompleta = Path.Combine(carpeta, nombreArchivo);

                        // Guardar la imagen
                        fuImagen.SaveAs(rutaCompleta);

                        // Guardar ruta relativa
                        evento.ImagenUrl = "~/Multimedia/Eventos/" + nombreArchivo;

                        // Eliminar imagen anterior si existe y no es la misma
                        if (!string.IsNullOrEmpty(imagenActualUrl) && imagenActualUrl != evento.ImagenUrl)
                        {
                            string rutaAnterior = Server.MapPath(imagenActualUrl);
                            if (File.Exists(rutaAnterior))
                            {
                                try { File.Delete(rutaAnterior); } catch { }
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        System.Diagnostics.Debug.WriteLine("Error al guardar imagen: " + ex.Message);
                        evento.ImagenUrl = imagenActualUrl; // Mantener la anterior
                        lblMensaje.Text = "Error al guardar imagen, pero se guardaron los demás datos";
                        lblMensaje.CssClass = "mensaje mensaje-exito";
                    }
                }
                else
                {
                    // Mantener imagen actual
                    evento.ImagenUrl = imagenActualUrl;
                }

                // Guardar en BD
                bool resultado = dEvento.EditarEvento(evento);

                if (resultado)
                {
                    lblMensaje.Text = "¡Evento actualizado exitosamente!";
                    lblMensaje.CssClass = "mensaje mensaje-exito";
                    Response.AddHeader("REFRESH", "2;URL=DetalleDeEventos.aspx?id=" + evento.EventoID);
                }
                else
                {
                    lblMensaje.Text = "Error al actualizar el evento";
                    lblMensaje.CssClass = "mensaje mensaje-error";
                }
            }
            catch (Exception ex)
            {
                lblMensaje.Text = "Error: " + ex.Message;
                lblMensaje.CssClass = "mensaje mensaje-error";
            }
        }
    }
}