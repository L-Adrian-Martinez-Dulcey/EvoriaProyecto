<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditarEvento.aspx.cs" Inherits="LogisticaPresentacion.Presentacion.Pages.EditarEvento" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Evoria - Editar Evento</title>
    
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
            background-color: #f2eee8;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            position: relative;
        }

        /* Fondo decorativo */
        body::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 300px;
            background: linear-gradient(135deg, #e38792 0%, #4e0a0b 100%);
            border-bottom-left-radius: 100px;
            border-bottom-right-radius: 100px;
            z-index: 0;
        }

        .container {
            position: relative;
            z-index: 10;
            width: 100%;
            max-width: 700px;
            margin: 40px auto;
            animation: fadeInUp 0.8s ease;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Tarjeta principal */
        .edit-card {
            background: white;
            border-radius: 50px;
            overflow: hidden;
            box-shadow: 0 30px 50px rgba(78, 10, 11, 0.25);
            border: 2px solid #e38792;
        }

        /* Header */
        .edit-header {
            background: linear-gradient(135deg, #e38792 0%, #4e0a0b 100%);
            padding: 30px;
            color: white;
            position: relative;
            overflow: hidden;
        }

        .edit-header::before {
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

        .edit-header h2 {
            font-family: 'Lily Script One', cursive;
            font-size: 36px;
            font-weight: 400;
            position: relative;
            z-index: 2;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .edit-header h2 i {
            font-size: 32px;
            color: #f2eee8;
        }

        .edit-header p {
            position: relative;
            z-index: 2;
            opacity: 0.9;
            margin-top: 5px;
            font-size: 14px;
        }

        /* Contenido */
        .edit-content {
            padding: 35px;
            background: white;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #4e0a0b;
            font-size: 14px;
            letter-spacing: 0.5px;
        }

        label i {
            color: #e38792;
            margin-right: 8px;
            width: 20px;
        }

        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e38792;
            border-radius: 30px;
            font-size: 14px;
            transition: all 0.3s ease;
            background: #f8f4f0;
            font-family: 'Poppins', sans-serif;
        }

        .form-control:focus {
            outline: none;
            border-color: #4e0a0b;
            box-shadow: 0 0 0 3px rgba(227, 135, 146, 0.3);
            background: white;
        }

        textarea.form-control {
            resize: vertical;
            min-height: 100px;
        }

        select.form-control {
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='%23e38792' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 15px center;
            background-size: 16px;
        }

        /* Imagen actual */
        .imagen-actual {
            margin: 15px 0;
            text-align: center;
            padding: 15px;
            background: #f8f4f0;
            border-radius: 30px;
            border: 2px dashed #e38792;
        }

        .imagen-actual img {
            max-width: 200px;
            max-height: 200px;
            border-radius: 20px;
            border: 3px solid #e38792;
            box-shadow: 0 5px 15px rgba(227, 135, 146, 0.3);
        }

        .imagen-label {
            display: inline-block;
            background: #e38792;
            color: white;
            padding: 5px 15px;
            border-radius: 30px;
            font-size: 12px;
            font-weight: 600;
            margin-bottom: 10px;
        }

        /* File upload */
        .file-upload {
            position: relative;
            margin-bottom: 10px;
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
            gap: 10px;
            padding: 12px 20px;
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

        /* Botones */
        .acciones {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 14px 30px;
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

        .btn-guardar {
            background: linear-gradient(135deg, #28a745, #20c997);
            color: white;
            box-shadow: 0 5px 15px rgba(40, 167, 69, 0.3);
        }

        .btn-guardar:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(40, 167, 69, 0.4);
        }

        .btn-volver {
            background: transparent;
            color: #4e0a0b;
            border: 2px solid #e38792;
        }

        .btn-volver:hover {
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

        /* Responsive */
        @media (max-width: 768px) {
            .edit-content {
                padding: 25px;
            }

            .acciones {
                flex-direction: column;
            }

            .btn {
                width: 100%;
            }

            .edit-header h2 {
                font-size: 28px;
            }
        }

        @media (max-width: 480px) {
            .edit-header h2 {
                font-size: 24px;
            }

            .edit-content {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="edit-card">
                <!-- Header -->
                <div class="edit-header">
                    <h2>
                        <i class="fas fa-edit"></i>
                        Editar Evento
                    </h2>
                    <p><i class="fas fa-pencil-alt"></i> Modifica los datos del evento</p>
                </div>

                <!-- Contenido -->
                <div class="edit-content">
                    <asp:HiddenField ID="hfEventoID" runat="server" />
                    
                    <div class="form-group">
                        <label><i class="fas fa-heading"></i> Nombre del Evento</label>
                        <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" placeholder="Ej: Fiesta de Fin de Año"></asp:TextBox>
                    </div>
                    
                    <div class="form-group">
                        <label><i class="fas fa-tag"></i> Categoría</label>
                        <asp:DropDownList ID="ddlCategoria" runat="server" CssClass="form-control">
                            <asp:ListItem Value="General">General</asp:ListItem>
                            <asp:ListItem Value="Libros">Libros</asp:ListItem>
                            <asp:ListItem Value="Terror">Terror</asp:ListItem>
                            <asp:ListItem Value="Fiesta">Fiesta</asp:ListItem>
                            <asp:ListItem Value="Música">Música</asp:ListItem>
                            <asp:ListItem Value="Deportes">Deportes</asp:ListItem>
                            <asp:ListItem Value="Tecnología">Tecnología</asp:ListItem>
                            <asp:ListItem Value="Arte">Arte</asp:ListItem>
                            <asp:ListItem Value="Cine">Cine</asp:ListItem>
                            <asp:ListItem Value="Gastronomía">Gastronomía</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    
                    <div class="form-group">
                        <label><i class="fas fa-calendar-alt"></i> Fecha</label>
                        <asp:TextBox ID="txtFecha" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                    </div>
                    
                    <div class="form-group">
                        <label><i class="fas fa-clock"></i> Hora</label>
                        <asp:TextBox ID="txtHora" runat="server" TextMode="Time" CssClass="form-control"></asp:TextBox>
                    </div>
                    
                    <div class="form-group">
                        <label><i class="fas fa-map-marker-alt"></i> Lugar</label>
                        <asp:TextBox ID="txtLugar" runat="server" CssClass="form-control" placeholder="Ej: Centro de Convenciones"></asp:TextBox>
                    </div>
                    
                    <div class="form-group">
                        <label><i class="fas fa-users"></i> Capacidad Máxima</label>
                        <asp:TextBox ID="txtCapacidad" runat="server" TextMode="Number" min="1" CssClass="form-control" placeholder="Ej: 100"></asp:TextBox>
                    </div>
                    
                    <div class="form-group">
                        <label><i class="fas fa-align-left"></i> Descripción</label>
                        <asp:TextBox ID="txtDescripcion" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" placeholder="Describe los detalles del evento..."></asp:TextBox>
                    </div>
                    
                    <div class="form-group">
                        <label><i class="fas fa-image"></i> Imagen del Evento</label>
                        <div class="file-upload">
                            <asp:FileUpload ID="fuImagen" runat="server" />
                            <div class="file-upload-label">
                                <i class="fas fa-cloud-upload-alt"></i>
                                <span>Seleccionar nueva imagen</span>
                            </div>
                        </div>
                        
                        <asp:Label ID="lblImagenActual" runat="server" CssClass="imagen-label" Visible="false">
                            <i class="fas fa-check-circle"></i> Imagen actual
                        </asp:Label>
                        
                        <div class="imagen-actual" id="divImagenActual" runat="server" visible="false">
                            <img id="imgEvento" runat="server" />
                        </div>
                    </div>
                    
                    <!-- Botones -->
                    <div class="acciones">
                        <asp:Button ID="btnGuardar" runat="server" Text="Guardar Cambios" CssClass="btn btn-guardar" OnClick="btnGuardar_Click" />
                        <a href="ListaEventos.aspx" class="btn btn-volver"><i class="fas fa-times"></i> Cancelar</a>
                    </div>
                    
                    <!-- Mensajes -->
                    <asp:Label ID="lblMensaje" runat="server" CssClass="mensaje"></asp:Label>
                </div>
            </div>
        </div>
    </form>
</body>
</html>