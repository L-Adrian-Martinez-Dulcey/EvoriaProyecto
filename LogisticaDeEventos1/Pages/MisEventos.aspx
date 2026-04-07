<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MisEventos.aspx.cs" Inherits="LogisticaPresentacion.Presentacion.Pages.MisEventos" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Evoria - Mis Eventos</title>
    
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
        }

        /* HEADER */
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 25px 50px;
            background: linear-gradient(135deg, #e38792 0%, #4e0a0b 100%);
            color: white;
            border-bottom-left-radius: 50px;
            border-bottom-right-radius: 50px;
            box-shadow: 0 10px 20px rgba(78, 10, 11, 0.2);
        }

        .header h2 {
            font-family: 'Lily Script One', cursive;
            font-weight: 400;
            font-size: 32px;
        }

        .header h2 i {
            margin-right: 10px;
            color: #f2eee8;
        }

        .header-actions {
            display: flex;
            gap: 12px;
            align-items: center;
            flex-wrap: wrap;
        }

        .btn {
            padding: 8px 20px;
            border-radius: 30px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.3s ease;
            border: 2px solid transparent;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
        }

        .btn-primary {
            background: #f2eee8;
            color: #4e0a0b;
            border: 2px solid #e38792;
        }

        .btn-success {
            background: #e38792;
            color: white;
            border: 2px solid #4e0a0b;
        }

        .btn-primary:hover, .btn-success:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(227, 135, 146, 0.4);
            background: #4e0a0b;
            color: #f2eee8;
            border-color: #e38792;
        }

        /* Bienvenida */
        .bienvenida {
            background: rgba(255,255,255,0.2);
            padding: 6px 18px;
            border-radius: 30px;
            color: white;
            font-weight: 500;
            font-size: 13px;
            backdrop-filter: blur(5px);
        }

        /* Contenedor principal */
        .container {
            max-width: 1400px;
            margin: 30px auto;
            padding: 0 40px;
        }

        /* Botón volver */
        .btn-back {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: #4e0a0b;
            color: white;
            text-decoration: none;
            padding: 8px 20px;
            border-radius: 30px;
            font-weight: 500;
            font-size: 14px;
            margin-bottom: 25px;
            transition: all 0.3s ease;
            border: 2px solid #e38792;
        }

        .btn-back:hover {
            background: #e38792;
            transform: translateX(-5px);
            border-color: #4e0a0b;
        }

        /* Secciones */
        .seccion {
            background: white;
            border-radius: 30px;
            margin-bottom: 35px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(78, 10, 11, 0.08);
            border: 1px solid #e8e0d8;
        }

        .seccion-header {
            background: linear-gradient(135deg, #e38792 0%, #4e0a0b 100%);
            padding: 15px 25px;
            color: white;
        }

        .seccion-header h3 {
            font-size: 20px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .seccion-header h3 i {
            font-size: 22px;
        }

        .seccion-header p {
            font-size: 12px;
            opacity: 0.85;
            margin-top: 3px;
        }

        /* Grid de tarjetas - DISTRIBUCIÓN HORIZONTAL OPTIMIZADA */
        .eventos-grid {
            padding: 25px;
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            justify-content: flex-start;
            align-items: stretch;
        }

        /* Tarjeta de evento - TAMAÑO FIJO PARA DISTRIBUCIÓN HORIZONTAL */
        .evento-card {
            flex: 0 0 calc(25% - 15px);
            min-width: 260px;
            max-width: 320px;
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 3px 12px rgba(78, 10, 11, 0.08);
            transition: all 0.3s ease;
            cursor: pointer;
            border: 1px solid #f0e6df;
            position: relative;
        }

        .evento-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 25px rgba(227, 135, 146, 0.25);
            border-color: #e38792;
        }

        /* Badge de tipo */
        .tipo-badge {
            position: absolute;
            top: 12px;
            right: 12px;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 10px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            z-index: 2;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .tipo-creado {
            background: #28a745;
            color: white;
        }

        .tipo-inscrito {
            background: #007bff;
            color: white;
        }

        /* Categoría badge */
        .categoria-badge {
            display: inline-block;
            background: #e38792;
            color: white;
            padding: 3px 10px;
            border-radius: 12px;
            font-size: 9px;
            font-weight: 600;
            margin: 12px 0 0 12px;
        }

        /* Contenido de la tarjeta */
        .card-content {
            padding: 12px 15px 15px 15px;
        }

        .evento-titulo {
            font-size: 15px;
            font-weight: 700;
            color: #4e0a0b;
            margin: 8px 0 6px 0;
            line-height: 1.3;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
            min-height: 40px;
        }

        .evento-info {
            font-size: 12px;
            color: #666;
            margin: 5px 0;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .evento-info i {
            color: #e38792;
            width: 14px;
            font-size: 11px;
        }

        .evento-cupos {
            margin-top: 10px;
            padding-top: 8px;
            border-top: 1px solid #f0e6df;
            font-size: 12px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .cupos-disponibles {
            color: #28a745;
        }

        .inscrito-mensaje {
            color: #007bff;
        }

        /* Mensaje sin eventos */
        .sin-eventos {
            text-align: center;
            padding: 50px 20px;
            color: #999;
        }

        .sin-eventos i {
            font-size: 55px;
            margin-bottom: 15px;
            color: #e38792;
            opacity: 0.5;
        }

        .sin-eventos p {
            font-size: 16px;
            font-weight: 500;
            margin-bottom: 18px;
        }

        .sin-eventos .btn-crear {
            display: inline-block;
            background: #e38792;
            color: white;
            padding: 10px 25px;
            border-radius: 30px;
            text-decoration: none;
            font-weight: 600;
            font-size: 13px;
            transition: all 0.3s ease;
        }

        .sin-eventos .btn-crear:hover {
            background: #4e0a0b;
            transform: translateY(-2px);
        }

        /* OLAS */
        .wave {
            margin-top: -20px;
        }

        .wave svg path {
            fill: #f2eee8;
        }

        /* Responsive - AJUSTE DE COLUMNAS HORIZONTALES */
        @media (max-width: 1200px) {
            .evento-card {
                flex: 0 0 calc(33.333% - 14px);
            }
        }

        @media (max-width: 992px) {
            .container {
                padding: 0 30px;
            }
            
            .evento-card {
                flex: 0 0 calc(50% - 10px);
                min-width: 240px;
            }
        }

        @media (max-width: 768px) {
            .header {
                padding: 20px 30px;
                flex-direction: column;
                gap: 12px;
                text-align: center;
            }
            
            .header h2 {
                font-size: 24px;
            }
            
            .header-actions {
                justify-content: center;
            }
            
            .container {
                padding: 0 20px;
            }
            
            .eventos-grid {
                padding: 20px;
                gap: 15px;
            }
            
            .evento-card {
                flex: 0 0 100%;
                max-width: 100%;
            }
            
            .seccion-header {
                padding: 12px 20px;
            }
            
            .seccion-header h3 {
                font-size: 18px;
            }
        }
        
        @media (max-width: 480px) {
            .container {
                padding: 0 15px;
            }
            
            .eventos-grid {
                padding: 15px;
            }
            
            .card-content {
                padding: 10px 12px 12px 12px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- HEADER -->
        <div class="header">
            <h2 style="font-family: 'Lily Script One', system-ui;">
                <i class="fas fa-user-circle"></i> Mis Eventos
            </h2>
            <div class="header-actions">
                <span class="bienvenida">
                    <i class="fas fa-smile"></i> Hola, <asp:Label ID="lblBienvenida" runat="server" Style="font-weight: 700;"></asp:Label>
                </span>
                <a href="CrearEvento.aspx" class="btn btn-success">
                    <i class="fas fa-plus-circle"></i> Crear
                </a>
                <a href="ListaEventos.aspx" class="btn btn-primary">
                    <i class="fas fa-calendar-alt"></i> Explorar
                </a>
                <asp:LinkButton ID="btnCerrarSesion" runat="server" CssClass="btn btn-primary" OnClick="btnCerrarSesion_Click">
                    <i class="fas fa-sign-out-alt"></i> Salir
                </asp:LinkButton>
            </div>
        </div>

        <!-- OLAS -->
        <div class="wave">
            <svg viewBox="0 0 1440 150" style="display: block;">
                <path fill="#f2eee8" d="M0,64L60,80C120,96,240,128,360,122.7C480,117,600,75,720,64C840,53,960,75,1080,96C1200,117,1320,139,1380,149.3L1440,160V0H0Z"></path>
            </svg>
        </div>

        <div class="container">
            <a href="ListaEventos.aspx" class="btn-back">
                <i class="fas fa-arrow-left"></i> Volver
            </a>

            <!-- SECCIÓN: EVENTOS QUE CREÉ -->
            <div class="seccion">
                <div class="seccion-header">
                    <h3>
                        <i class="fas fa-crown"></i>
                        Eventos que creé
                    </h3>
                    <p>Eventos que has organizado</p>
                </div>
                <div class="eventos-grid">
                    <asp:Repeater ID="rptCreados" runat="server">
                        <ItemTemplate>
                            <div class="evento-card" onclick='window.location="DetalleDeEventos.aspx?id=<%# Eval("EventoID") %>"'>
                                <span class="tipo-badge tipo-creado">
                                    <i class="fas fa-crown"></i> CREADO
                                </span>
                                <span class="categoria-badge"><%# Eval("Categoria") %></span>
                                <div class="card-content">
                                    <div class="evento-titulo"><%# Eval("NombreEvento") %></div>
                                    <div class="evento-info">
                                        <i class="far fa-calendar-alt"></i>
                                        <%# Convert.ToDateTime(Eval("Fecha")).ToString("dd/MM/yyyy") %>
                                    </div>
                                    <div class="evento-info">
                                        <i class="fas fa-clock"></i>
                                        <%# Eval("Hora") %>
                                    </div>
                                    <div class="evento-info">
                                        <i class="fas fa-map-marker-alt"></i>
                                        <%# Eval("Lugar") %>
                                    </div>
                                    <div class="evento-cupos">
                                        <i class="fas fa-ticket-alt"></i>
                                        <span class="cupos-disponibles"><%# Eval("CuposDisponibles") %></span> / <%# Eval("CapacidadMaxima") %> cupos
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
                <asp:Label ID="lblSinCreados" runat="server" CssClass="sin-eventos" Visible="false">
                    <div>
                        <i class="fas fa-calendar-times"></i>
                        <p>No has creado eventos aún</p>
                        <a href="CrearEvento.aspx" class="btn-crear">
                            <i class="fas fa-plus-circle"></i> Crear mi primer evento
                        </a>
                    </div>
                </asp:Label>
            </div>

            <!-- SECCIÓN: EVENTOS INSCRITOS -->
            <div class="seccion">
                <div class="seccion-header">
                    <h3>
                        <i class="fas fa-ticket-alt"></i>
                        Eventos inscritos
                    </h3>
                    <p>Eventos donde participarás</p>
                </div>
                <div class="eventos-grid">
                    <asp:Repeater ID="rptInscritos" runat="server">
                        <ItemTemplate>
                            <div class="evento-card" onclick='window.location="DetalleDeEventos.aspx?id=<%# Eval("EventoID") %>"'>
                                <span class="tipo-badge tipo-inscrito">
                                    <i class="fas fa-check-circle"></i> INSCRITO
                                </span>
                                <span class="categoria-badge"><%# Eval("Categoria") %></span>
                                <div class="card-content">
                                    <div class="evento-titulo"><%# Eval("NombreEvento") %></div>
                                    <div class="evento-info">
                                        <i class="far fa-calendar-alt"></i>
                                        <%# Convert.ToDateTime(Eval("Fecha")).ToString("dd/MM/yyyy") %>
                                    </div>
                                    <div class="evento-info">
                                        <i class="fas fa-clock"></i>
                                        <%# Eval("Hora") %>
                                    </div>
                                    <div class="evento-info">
                                        <i class="fas fa-map-marker-alt"></i>
                                        <%# Eval("Lugar") %>
                                    </div>
                                    <div class="evento-cupos">
                                        <i class="fas fa-check-circle"></i>
                                        <span class="inscrito-mensaje">Ya estás inscrito</span>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
                <asp:Label ID="lblSinInscritos" runat="server" CssClass="sin-eventos" Visible="false">
                    <div>
                        <i class="fas fa-calendar-plus"></i>
                        <p>No estás inscrito en eventos</p>
                        <a href="ListaEventos.aspx" class="btn-crear">
                            <i class="fas fa-search"></i> Explorar eventos
                        </a>
                    </div>
                </asp:Label>
            </div>
        </div>
    </form>
</body>
</html>