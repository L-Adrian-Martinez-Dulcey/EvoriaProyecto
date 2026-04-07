<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DetalleDeEventos.aspx.cs" Inherits="LogisticaPresentacion.Presentacion.Pages.DetalleDeEventos" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Evoria - Detalle del Evento</title>
    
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
            max-width: 1200px;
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

        /* Grid principal */
        .evento-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
            background: white;
            border-radius: 50px;
            overflow: hidden;
            box-shadow: 0 20px 40px rgba(78, 10, 11, 0.2);
            border: 2px solid #e38792;
        }

        /* Lado izquierdo - Info principal */
        .evento-info {
            padding: 40px;
        }

        /* Categoría badge */
        .categoria-badge {
            display: inline-block;
            background: #e38792;
            color: white;
            padding: 6px 20px;
            border-radius: 30px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 20px;
        }

        .evento-titulo {
            font-size: 32px;
            font-weight: 700;
            color: #4e0a0b;
            margin-bottom: 15px;
            line-height: 1.2;
        }

        .evento-descripcion {
            color: #666;
            line-height: 1.6;
            margin-bottom: 25px;
            font-size: 14px;
        }

        /* Detalles en lista */
        .detalles-lista {
            margin: 25px 0;
        }

        .detalle-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 0;
            border-bottom: 1px solid #f0e6df;
        }

        .detalle-icono {
            width: 40px;
            height: 40px;
            background: #f8f4f0;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #e38792;
            font-size: 18px;
        }

        .detalle-texto {
            flex: 1;
        }

        .detalle-label {
            font-size: 12px;
            color: #999;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .detalle-valor {
            font-size: 16px;
            font-weight: 600;
            color: #4e0a0b;
        }

        /* Lado derecho - Cupos y acciones */
        .evento-cupos {
            background: linear-gradient(135deg, #e38792 0%, #4e0a0b 100%);
            padding: 40px;
            color: white;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        /* Tarjeta de fecha destacada */
        .fecha-destacada {
            text-align: center;
            background: rgba(255,255,255,0.2);
            border-radius: 30px;
            padding: 20px;
            margin-bottom: 30px;
            backdrop-filter: blur(10px);
        }

        .fecha-dia {
            font-size: 48px;
            font-weight: 700;
            line-height: 1;
        }

        .fecha-mes {
            font-size: 18px;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        .hora-destacada {
            font-size: 24px;
            font-weight: 600;
            margin-top: 10px;
        }

        /* Estadísticas de cupos */
        .cupos-estadisticas {
            margin-bottom: 30px;
        }

        .cupos-numeros {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            font-size: 14px;
        }

        .cupos-disponibles {
            font-weight: 700;
            font-size: 18px;
        }

        .progress-bar-container {
            background: rgba(255,255,255,0.3);
            border-radius: 20px;
            height: 12px;
            overflow: hidden;
            margin-bottom: 10px;
        }

        .progress-fill {
            background: #ffd966;
            height: 100%;
            width: 0%;
            border-radius: 20px;
            transition: width 0.5s ease;
        }

        .estado-cupos {
            font-size: 12px;
            text-align: center;
            margin-top: 10px;
            font-weight: 500;
        }

        /* Badge evento lleno */
        .badge-lleno {
            background: #dc3545;
            color: white;
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
            margin-top: 10px;
        }

        /* Botones de acción */
        .acciones-evento {
            display: flex;
            gap: 15px;
            margin-top: 20px;
            flex-wrap: wrap;
        }

        .btn-inscribirse, .btn-editar, .btn-eliminar {
            flex: 1;
            padding: 14px 20px;
            border: none;
            border-radius: 40px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            text-align: center;
            text-decoration: none;
            display: inline-block;
            font-size: 14px;
        }

        .btn-inscribirse {
            background: #ffd966;
            color: #4e0a0b;
            border: 2px solid white;
        }

        .btn-inscribirse:hover:enabled {
            background: white;
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }

        .btn-inscribirse:disabled {
            background: #aaa;
            cursor: not-allowed;
            opacity: 0.7;
        }

        .btn-editar {
            background: #28a745;
            color: white;
            border: 2px solid white;
        }

        .btn-editar:hover {
            background: #218838;
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }

        .btn-eliminar {
            background: #dc3545;
            color: white;
            border: 2px solid white;
        }

        .btn-eliminar:hover {
            background: #c82333;
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }

        /* Mensajes */
        .mensaje {
            margin-top: 20px;
            padding: 12px 20px;
            border-radius: 40px;
            text-align: center;
            font-size: 14px;
            font-weight: 500;
            animation: slideIn 0.3s ease;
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
            .evento-grid {
                grid-template-columns: 1fr;
            }
            
            .evento-info {
                padding: 30px;
            }
            
            .evento-cupos {
                padding: 30px;
            }
            
            .evento-titulo {
                font-size: 24px;
            }
            
            .acciones-evento {
                flex-direction: column;
            }
        }
        
        @media (max-width: 480px) {
            .evento-info {
                padding: 20px;
            }
            
            .evento-cupos {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <a href="ListaEventos.aspx" class="btn-back">
                <i class="fas fa-arrow-left"></i> Volver a Eventos
            </a>
            
            <div class="evento-grid">
                <!-- Lado izquierdo: Información del evento -->
                <div class="evento-info">
                    <span class="categoria-badge">
                        <asp:Label ID="lblCategoria" runat="server" Text="General"></asp:Label>
                    </span>
                    <h1 class="evento-titulo">
                        <asp:Label ID="lblNombreEvento" runat="server" Text="Nombre del Evento"></asp:Label>
                    </h1>
                    <p class="evento-descripcion">
                        <asp:Label ID="lblDescripcion" runat="server" Text="Descripción del evento"></asp:Label>
                    </p>
                    
                    <div class="detalles-lista">
                        <div class="detalle-item">
                            <div class="detalle-icono">
                                <i class="fas fa-map-marker-alt"></i>
                            </div>
                            <div class="detalle-texto">
                                <div class="detalle-label">Ubicación</div>
                                <div class="detalle-valor">
                                    <asp:Label ID="lblLugar" runat="server" Text="Lugar del evento"></asp:Label>
                                </div>
                            </div>
                        </div>
                        
                        <div class="detalle-item">
                            <div class="detalle-icono">
                                <i class="fas fa-user"></i>
                            </div>
                            <div class="detalle-texto">
                                <div class="detalle-label">Organizador</div>
                                <div class="detalle-valor">
                                    <asp:Label ID="lblCreador" runat="server" Text="Creador"></asp:Label>
                                </div>
                            </div>
                        </div>
                        
                        <div class="detalle-item">
                            <div class="detalle-icono">
                                <i class="fas fa-calendar-alt"></i>
                            </div>
                            <div class="detalle-texto">
                                <div class="detalle-label">Fecha</div>
                                <div class="detalle-valor">
                                    <asp:Label ID="lblFecha" runat="server" Text="Fecha"></asp:Label>
                                </div>
                            </div>
                        </div>
                        
                        <div class="detalle-item">
                            <div class="detalle-icono">
                                <i class="fas fa-clock"></i>
                            </div>
                            <div class="detalle-texto">
                                <div class="detalle-label">Hora</div>
                                <div class="detalle-valor">
                                    <asp:Label ID="lblHora" runat="server" Text="Hora"></asp:Label>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Lado derecho: Cupos y acciones -->
                <div class="evento-cupos">
                    <div class="fecha-destacada">
                        <div class="fecha-dia">
                            <asp:Label ID="lblFechaDia" runat="server" Text="00"></asp:Label>
                        </div>
                        <div class="fecha-mes">
                            <asp:Label ID="lblFechaMes" runat="server" Text="MES"></asp:Label>
                        </div>
                        <div class="hora-destacada">
                            <asp:Label ID="lblHoraDestacada" runat="server" Text="00:00 HR"></asp:Label>
                        </div>
                    </div>
                    
                    <div class="cupos-estadisticas">
                        <div class="cupos-numeros">
                            <span>Cupos disponibles</span>
                            <span class="cupos-disponibles">
                                <asp:Label ID="lblCuposActuales" runat="server" Text="0"></asp:Label> / 
                                <asp:Label ID="lblCapacidadMaxima" runat="server" Text="0"></asp:Label>
                            </span>
                        </div>
                        <div class="progress-bar-container">
                            <div id="progressFill" runat="server" class="progress-fill"></div>
                        </div>
                        <div class="estado-cupos">
                            <asp:Label ID="lblEstadoCupos" runat="server" Text=""></asp:Label>
                        </div>
                        <div id="lblBadgeLleno" runat="server" class="badge-lleno" visible="false">
                            <i class="fas fa-exclamation-triangle"></i> EVENTO COMPLETO
                        </div>
                    </div>
                    
                    <!-- Botones de acción -->
                    <div class="acciones-evento">
                        <asp:Button ID="btnInscribirse" runat="server" Text="Inscribirme" 
                                    CssClass="btn-inscribirse" OnClick="btnInscribirse_Click" />
                        <asp:HyperLink ID="hlEditar" runat="server" CssClass="btn-editar" Visible="false">
                            <i class="fas fa-edit"></i> Editar Evento
                        </asp:HyperLink>
                        <asp:Button ID="btnEliminar" runat="server" Text="Eliminar Evento" 
                                    CssClass="btn-eliminar" OnClick="btnEliminar_Click" 
                                    OnClientClick="return confirm('⚠️ ¿ESTÁS SEGURO?\n\nSe eliminarán todas las inscripciones y reseñas asociadas a este evento.\n\nEsta acción no se puede deshacer.');"
                                    Visible="false" />
                    </div>
                    
                    <!-- Mensajes -->
                    <asp:Label ID="lblMensaje" runat="server" CssClass="mensaje"></asp:Label>
                </div>
            </div>
        </div>
    </form>
</body>
</html>