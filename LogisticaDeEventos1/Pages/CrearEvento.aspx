<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CrearEvento.aspx.cs" Inherits="LogisticaPresentacion.Presentacion.Pages.CrearEvento" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Evoria - Crear Evento</title>
    
    <!-- FUENTES -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Lily+Script+One&family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <!-- FONTAWESOME -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: linear-gradient(135deg, #f2eee8 0%, #e8e2d9 100%);
            min-height: 100vh;
            padding: 40px 20px;
        }

        /* Contenedor principal */
        .container {
            max-width: 900px;
            margin: 0 auto;
            animation: fadeInUp 0.6s ease;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Botón volver */
        .btn-back {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: #4e0a0b;
            color: white;
            text-decoration: none;
            padding: 10px 25px;
            border-radius: 30px;
            font-weight: 500;
            margin-bottom: 30px;
            transition: all 0.3s ease;
            border: 2px solid #e38792;
        }

        .btn-back:hover {
            background: #e38792;
            transform: translateX(-5px);
            border-color: #4e0a0b;
        }

        /* Tarjeta principal */
        .create-card {
            background: white;
            border-radius: 50px;
            overflow: hidden;
            box-shadow: 0 20px 40px rgba(78, 10, 11, 0.2);
            border: 2px solid #e38792;
        }

        /* Header */
        .create-header {
            background: linear-gradient(135deg, #e38792 0%, #4e0a0b 100%);
            padding: 35px;
            color: white;
            position: relative;
            overflow: hidden;
        }

        .create-header::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
            animation: rotate 20s linear infinite;
        }

        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }

        .create-header h2 {
            font-family: 'Lily Script One', cursive;
            font-size: 38px;
            font-weight: 400;
            position: relative;
            z-index: 2;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .create-header h2 i {
            font-size: 38px;
            color: #f2eee8;
        }

        .create-header p {
            position: relative;
            z-index: 2;
            opacity: 0.9;
            margin-top: 8px;
            font-size: 14px;
        }

        /* Contenido */
        .create-content {
            padding: 40px;
        }

        /* Grid de dos columnas */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group-full {
            grid-column: span 2;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #4e0a0b;
            font-size: 13px;
            letter-spacing: 0.5px;
        }

        label i {
            color: #e38792;
            margin-right: 8px;
            width: 18px;
        }

        .form-control {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid #e8e0d8;
            border-radius: 25px;
            font-size: 14px;
            transition: all 0.3s ease;
            background: #fefcf9;
            font-family: 'Poppins', sans-serif;
        }

        .form-control:focus {
            outline: none;
            border-color: #e38792;
            box-shadow: 0 0 0 3px rgba(227, 135, 146, 0.2);
            background: white;
        }

        textarea.form-control {
            resize: vertical;
            min-height: 120px;
            border-radius: 25px;
        }

        select.form-control {
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='%23e38792' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 16px center;
            background-size: 16px;
            cursor: pointer;
        }

        /* File upload */
        .file-upload {
            position: relative;
            margin-top: 5px;
        }

        .file-upload input[type="file"] {
            position: absolute;
            opacity: 0;
            width: 100%;
            height: 100%;
            cursor: pointer;
        }

        .file-upload-label {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            padding: 14px 20px;
            background: #f8f4f0;
            border: 2px dashed #e38792;
            border-radius: 30px;
            color: #4e0a0b;
            font-weight: 500;
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .file-upload-label:hover {
            background: #e38792;
            color: white;
            border-color: #4e0a0b;
        }

        .file-upload-label i {
            font-size: 20px;
        }

        .file-info {
            font-size: 11px;
            color: #999;
            margin-top: 8px;
            text-align: center;
        }

        /* Preview de imagen */
        .image-preview {
            margin-top: 15px;
            text-align: center;
            display: none;
        }

        .image-preview img {
            max-width: 150px;
            max-height: 150px;
            border-radius: 20px;
            border: 3px solid #e38792;
            padding: 5px;
            background: white;
        }

        /* Botones */
        .acciones {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 14px 35px;
            border: none;
            border-radius: 40px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            flex: 1;
            min-width: 180px;
            border: 2px solid transparent;
        }

        .btn-crear {
            background: linear-gradient(135deg, #28a745, #20c997);
            color: white;
            box-shadow: 0 5px 15px rgba(40, 167, 69, 0.3);
        }

        .btn-crear:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(40, 167, 69, 0.4);
        }

        .btn-cancelar {
            background: transparent;
            color: #4e0a0b;
            border: 2px solid #e38792;
        }

        .btn-cancelar:hover {
            background: #e38792;
            color: white;
            transform: translateY(-3px);
            border-color: #4e0a0b;
        }

        /* Mensajes */
        .mensaje {
            margin-top: 20px;
            padding: 12px 20px;
            border-radius: 40px;
            display: flex;
            align-items: center;
            gap: 10px;
            animation: slideIn 0.3s ease;
            font-size: 14px;
        }

        .mensaje i {
            font-size: 18px;
        }

        .mensaje-exito {
            background: #d4edda;
            color: #155724;
            border: 2px solid #28a745;
        }

        .mensaje-error {
            background: #f8d7da;
            color: #721c24;
            border: 2px solid #dc3545;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Campo requerido */
        .required:after {
            content: " *";
            color: #dc3545;
        }

        /* Responsive */
        @media (max-width: 768px) {
            body {
                padding: 20px 15px;
            }
            
            .create-header {
                padding: 25px;
            }
            
            .create-header h2 {
                font-size: 28px;
            }
            
            .create-header h2 i {
                font-size: 28px;
            }
            
            .create-content {
                padding: 25px;
            }
            
            .form-grid {
                grid-template-columns: 1fr;
                gap: 0;
            }
            
            .form-group-full {
                grid-column: span 1;
            }
            
            .acciones {
                flex-direction: column;
            }
            
            .btn {
                width: 100%;
            }
        }
        
        @media (max-width: 480px) {
            .create-header {
                padding: 20px;
            }
            
            .create-header h2 {
                font-size: 24px;
            }
            
            .create-content {
                padding: 20px;
            }
        }
    </style>
    
    <script type="text/javascript">
        function previewImage(input) {
            var preview = document.getElementById('imgPreview');
            var previewDiv = document.getElementById('imagePreviewDiv');
            
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                
                reader.onload = function(e) {
                    preview.src = e.target.result;
                    previewDiv.style.display = 'block';
                }
                
                reader.readAsDataURL(input.files[0]);
            } else {
                previewDiv.style.display = 'none';
                preview.src = '';
            }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <a href="ListaEventos.aspx" class="btn-back">
                <i class="fas fa-arrow-left"></i> Volver a Eventos
            </a>
            
            <div class="create-card">
                <!-- Header -->
                <div class="create-header">
                    <h2>
                        <i class="fas fa-calendar-plus"></i>
                        Crear Nuevo Evento
                    </h2>
                    <p><i class="fas fa-sparkles"></i> Comparte tu idea y reúne a las personas</p>
                </div>
                
                <!-- Contenido -->
                <div class="create-content">
                    <div class="form-grid">
                        <!-- Nombre del evento -->
                        <div class="form-group form-group-full">
                            <label class="required"><i class="fas fa-heading"></i> Nombre del Evento</label>
                            <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" placeholder="Ej: Fiesta de Fin de Año, Conferencia Tech, Concierto..." MaxLength="200"></asp:TextBox>
                        </div>
                        
                        <!-- Categoría -->
                        <div class="form-group">
                            <label><i class="fas fa-tag"></i> Categoría</label>
                            <asp:DropDownList ID="ddlCategoria" runat="server" CssClass="form-control">
                                <asp:ListItem Value="General">📌 General</asp:ListItem>
                                <asp:ListItem Value="Libros">📚 Libros</asp:ListItem>
                                <asp:ListItem Value="Terror">👻 Terror</asp:ListItem>
                                <asp:ListItem Value="Fiesta">🎉 Fiesta</asp:ListItem>
                                <asp:ListItem Value="Música">🎵 Música</asp:ListItem>
                                <asp:ListItem Value="Deportes">⚽ Deportes</asp:ListItem>
                                <asp:ListItem Value="Tecnología">💻 Tecnología</asp:ListItem>
                                <asp:ListItem Value="Arte">🎨 Arte</asp:ListItem>
                                <asp:ListItem Value="Cine">🎬 Cine</asp:ListItem>
                                <asp:ListItem Value="Gastronomía">🍽️ Gastronomía</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        
                        <!-- Capacidad -->
                        <div class="form-group">
                            <label class="required"><i class="fas fa-users"></i> Capacidad Máxima</label>
                            <asp:TextBox ID="txtCapacidad" runat="server" TextMode="Number" min="1" CssClass="form-control" placeholder="Número de personas"></asp:TextBox>
                        </div>
                        
                        <!-- Fecha -->
                        <div class="form-group">
                            <label class="required"><i class="fas fa-calendar-alt"></i> Fecha</label>
                            <asp:TextBox ID="txtFecha" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                        </div>
                        
                        <!-- Hora -->
                        <div class="form-group">
                            <label class="required"><i class="fas fa-clock"></i> Hora</label>
                            <asp:TextBox ID="txtHora" runat="server" TextMode="Time" CssClass="form-control"></asp:TextBox>
                        </div>
                        
                        <!-- Lugar -->
                        <div class="form-group form-group-full">
                            <label class="required"><i class="fas fa-map-marker-alt"></i> Lugar / Ubicación</label>
                            <asp:TextBox ID="txtLugar" runat="server" CssClass="form-control" placeholder="Dirección, lugar o enlace virtual"></asp:TextBox>
                        </div>
                        
                        <!-- Descripción -->
                        <div class="form-group form-group-full">
                            <label><i class="fas fa-align-left"></i> Descripción</label>
                            <asp:TextBox ID="txtDescripcion" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" placeholder="Describe los detalles del evento, actividades, requisitos, etc..."></asp:TextBox>
                        </div>
                        
                        <!-- Imagen -->
                        <div class="form-group form-group-full">
                            <label><i class="fas fa-image"></i> Imagen del Evento</label>
                            <div class="file-upload">
                                <asp:FileUpload ID="fuImagen" runat="server" onchange="previewImage(this)" />
                                <div class="file-upload-label">
                                    <i class="fas fa-cloud-upload-alt"></i>
                                    <span>Seleccionar imagen</span>
                                </div>
                            </div>
                            <div class="file-info">
                                <i class="fas fa-info-circle"></i> Formatos: JPG, PNG, GIF, BMP. Máximo 5MB
                            </div>
                            <div id="imagePreviewDiv" class="image-preview">
                                <img id="imgPreview" src="#" alt="Vista previa" />
                            </div>
                        </div>
                    </div>
                    
                    <!-- Botones -->
                    <div class="acciones">
                        <asp:Button ID="btnCrear" runat="server" Text="Crear Evento" CssClass="btn btn-crear" OnClick="btnCrear_Click" />
                        <a href="ListaEventos.aspx" class="btn btn-cancelar">
                            <i class="fas fa-times"></i> Cancelar
                        </a>
                    </div>
                    
                    <!-- Mensaje -->
                    <asp:Label ID="lblMensaje" runat="server" CssClass="mensaje"></asp:Label>
                </div>
            </div>
        </div>
    </form>
</body>
</html>