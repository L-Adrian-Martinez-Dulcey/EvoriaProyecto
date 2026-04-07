<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ListaEventos.aspx.cs" Inherits="LogisticaPresentacion.Presentacion.Pages.ListaEventos" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Evoria - Eventos</title>
    
    <!-- FUENTES -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Lily+Script+One&family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <!-- BOOTSTRAP Y FONTAWESOME -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background-color: #f2eee8;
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

        .bienvenida {
            background: rgba(255,255,255,0.2);
            padding: 6px 18px;
            border-radius: 30px;
            color: white;
            font-weight: 500;
            font-size: 13px;
            backdrop-filter: blur(5px);
        }

        /* FILTROS */
        .filtros-container {
            margin: 25px 50px 20px 50px;
            text-align: center;
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 10px;
        }

        .filtro-btn {
            display: inline-block;
            padding: 8px 22px;
            border-radius: 30px;
            background: white;
            color: #4e0a0b;
            border: 2px solid #e38792;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
        }

        .filtro-btn:hover, .filtro-btn.activo {
            background: #e38792;
            color: white;
            transform: translateY(-2px);
        }

        /* SECCIONES */
        .section {
            margin: 30px 50px;
            position: relative;
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-left: 10px;
        }

        .section-header h3 {
            font-size: 22px;
            font-weight: 700;
            color: #4e0a0b;
            text-transform: uppercase;
            letter-spacing: 1px;
            border-left: 6px solid #e38792;
            padding-left: 15px;
        }

        .section-header h3 i {
            color: #e38792;
            margin-right: 10px;
        }

        /* CARRUSEL */
        .carousel-container {
            position: relative;
            display: flex;
            align-items: center;
        }

        .carousel {
            display: flex;
            gap: 20px;
            overflow-x: auto;
            scroll-behavior: smooth;
            padding: 10px 5px 25px 5px;
            scrollbar-width: none;
            -ms-overflow-style: none;
        }

        .carousel::-webkit-scrollbar {
            display: none;
        }

        .carousel-btn {
            background: #e38792;
            color: white;
            border: none;
            width: 44px;
            height: 44px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            position: absolute;
            z-index: 10;
            box-shadow: 0 4px 12px rgba(78, 10, 11, 0.3);
            transition: all 0.3s ease;
            border: 2px solid #4e0a0b;
        }

        .carousel-btn:hover {
            background: #4e0a0b;
            transform: scale(1.1);
            color: #e38792;
        }

        .carousel-btn.prev { 
            left: -25px; 
        }
        
        .carousel-btn.next { 
            right: -25px; 
        }

        /* PUNTOS INDICADORES */
        .carousel-indicators-custom {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-top: 15px;
            padding: 10px 0;
        }

        .carousel-dot {
            width: 10px;
            height: 10px;
            border-radius: 50%;
            background: #e38792;
            opacity: 0.4;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .carousel-dot:hover {
            opacity: 0.7;
            transform: scale(1.2);
        }

        .carousel-dot.active {
            opacity: 1;
            background: #4e0a0b;
            transform: scale(1.2);
        }

        /* CARD */
        .evento-card {
            min-width: 220px;
            max-width: 220px;
            background: white;
            border-radius: 25px;
            overflow: hidden;
            box-shadow: 0 8px 20px rgba(78, 10, 11, 0.12);
            transition: all 0.4s ease;
            cursor: pointer;
            display: flex;
            flex-direction: column;
            position: relative;
            border: 2px solid transparent;
        }

        .evento-card:hover {
            transform: translateY(-8px) scale(1.02);
            box-shadow: 0 15px 30px rgba(227, 135, 146, 0.35);
            border-color: #e38792;
        }

        .card-img {
            width: 100%;
            height: 130px;
            object-fit: cover;
            border-bottom: 3px solid #e38792;
            transition: 0.4s;
        }

        .evento-card:hover .card-img {
            transform: scale(1.03);
        }

        .categoria-badge {
            position: absolute;
            top: 10px;
            right: 10px;
            background: #e38792;
            color: white;
            padding: 4px 12px;
            border-radius: 15px;
            font-size: 10px;
            font-weight: 700;
            text-transform: uppercase;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
            z-index: 2;
        }

        .evento-titulo {
            font-size: 14px;
            font-weight: 700;
            padding: 12px 12px 5px 12px;
            color: #4e0a0b;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
            line-height: 1.3;
            min-height: 48px;
        }

        .evento-info {
            font-size: 11px;
            color: #666;
            padding: 3px 12px;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .evento-info i {
            color: #e38792;
            width: 14px;
            font-size: 11px;
        }

        .cupos, .sin-cupos {
            padding: 10px 12px 12px 12px;
            font-size: 12px;
            display: flex;
            align-items: center;
            gap: 6px;
            border-top: 1px dashed #e38792;
            margin-top: 5px;
            font-weight: 600;
        }

        .cupos {
            color: #28a745;
        }

        .sin-cupos {
            color: #dc3545;
        }

        /* OLAS */
        .wave {
            margin-top: -20px;
        }

        .wave svg path {
            fill: #f2eee8;
        }

        /* MENSAJE */
        .mensaje {
            text-align: center;
            padding: 30px;
            color: #4e0a0b;
            font-weight: 600;
            background: #f2eee8;
            margin: 20px 50px;
            border-radius: 30px;
            border: 2px dashed #e38792;
        }

        /* Responsive */
        @media (max-width: 1024px) {
            .carousel-btn.prev { left: -15px; }
            .carousel-btn.next { right: -15px; }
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
            
            .filtros-container {
                margin: 20px 20px;
            }
            
            .section {
                margin: 25px 20px;
            }
            
            .carousel-btn {
                width: 36px;
                height: 36px;
            }
            
            .carousel-btn.prev { left: -10px; }
            .carousel-btn.next { right: -10px; }
        }
        
        @media (max-width: 480px) {
            .filtros-container {
                margin: 15px 15px;
            }
            
            .section {
                margin: 20px 15px;
            }
            
            .carousel-btn {
                width: 32px;
                height: 32px;
            }
            
            .carousel-btn.prev { left: -8px; }
            .carousel-btn.next { right: -8px; }
            
            .evento-card {
                min-width: 200px;
                max-width: 200px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- HEADER -->
        <div class="header">
            <h2 style="font-family: 'Lily Script One', system-ui;">
                <i class="fas fa-calendar-alt"></i> Evoria Events
            </h2>
            <div class="header-actions">
                <span class="bienvenida">
                    <i class="fas fa-smile"></i> Hola, <asp:Label ID="lblBienvenida" runat="server" Style="font-weight: 700;"></asp:Label>
                </span>
                <a href="CrearEvento.aspx" class="btn btn-success">
                    <i class="fas fa-plus-circle"></i> Crear
                </a>
                <a href="MisEventos.aspx" class="btn btn-primary">
                    <i class="fas fa-user"></i> Mis Eventos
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

        <!-- FILTROS -->
        <div class="filtros-container">
            <asp:Repeater ID="rptFiltros" runat="server" OnItemCommand="rptFiltros_ItemCommand">
                <ItemTemplate>
                    <asp:LinkButton ID="btnFiltro" runat="server"
                        CommandName="Filtrar"
                        CommandArgument='<%# Eval("Categoria") %>'
                        CssClass='<%# Eval("CssClass") %>'>
                        <%# Eval("Categoria") %>
                    </asp:LinkButton>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <!-- CARRUSEL PRINCIPAL - TODOS LOS EVENTOS -->
        <div class="section">
            <div class="section-header">
                <h3><i class="fas fa-calendar-check"></i> <asp:Label ID="lblTituloSeccion" runat="server" Text="Todos los Eventos"></asp:Label></h3>
            </div>
            <div class="carousel-container">
                <button class="carousel-btn prev" onclick="moverCarrusel('carouselPrincipal', -1); return false;">
                    <i class="fas fa-chevron-left"></i>
                </button>
                <div class="carousel" id="carouselPrincipal">
                    <asp:Repeater ID="rptEventos" runat="server">
                        <ItemTemplate>
                            <div class="evento-card" onclick='window.location="DetalleDeEventos.aspx?id=<%# Eval("EventoID") %>"'>
                                <span class="categoria-badge"><%# Eval("Categoria") %></span>
                                <asp:Image ID="imgEventoPrincipal" runat="server" CssClass="card-img"
                                    ImageUrl='<%# (Eval("ImagenUrl") != null && !string.IsNullOrEmpty(Eval("ImagenUrl").ToString())) ? Eval("ImagenUrl").ToString() : "~/Pages/MULTIMEDIA/evento-default.jpg" %>'
                                    AlternateText='<%# Eval("NombreEvento") %>' />
                                <div class="evento-titulo"><%# Eval("NombreEvento") %></div>
                                <div class="evento-info"><i class="far fa-calendar"></i> <%# Convert.ToDateTime(Eval("Fecha")).ToString("dd/MM/yyyy") %></div>
                                <div class="evento-info"><i class="fas fa-map-marker-alt"></i> <%# Eval("Lugar") %></div>
                                <div class='<%# Convert.ToInt32(Eval("CuposDisponibles")) > 0 ? "cupos" : "sin-cupos" %>'>
                                    <i class="fas fa-ticket-alt"></i> <%# Eval("CuposDisponibles") %> / <%# Eval("CapacidadMaxima") %> cupos
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
                <button class="carousel-btn next" onclick="moverCarrusel('carouselPrincipal', 1); return false;">
                    <i class="fas fa-chevron-right"></i>
                </button>
            </div>
            <!-- PUNTOS INDICADORES -->
            <div class="carousel-indicators-custom" id="indicatorsPrincipal"></div>
        </div>

        <!-- SECCIONES POR CATEGORÍA -->
        <asp:Repeater ID="rptSeccionesCategoria" runat="server" OnItemDataBound="rptSeccionesCategoria_ItemDataBound">
            <ItemTemplate>
                <div class="section">
                    <div class="section-header">
                        <h3><i class="fas fa-tag"></i> <%# Eval("NombreCategoria") %></h3>
                    </div>
                    <div class="carousel-container">
                        <button class="carousel-btn prev" onclick="scrollCarousel('carousel<%# Eval("CategoriaID") %>', -220); return false;">
                            <i class="fas fa-chevron-left"></i>
                        </button>
                        <div class="carousel" id='carousel<%# Eval("CategoriaID") %>'>
                            <asp:Repeater ID="rptEventosCategoria" runat="server">
                                <ItemTemplate>
                                    <div class="evento-card" onclick='window.location="DetalleDeEventos.aspx?id=<%# Eval("EventoID") %>"'>
                                        <span class="categoria-badge"><%# Eval("Categoria") %></span>
                                        <asp:Image ID="imgEvento" runat="server" CssClass="card-img"
                                            ImageUrl='<%# (Eval("ImagenUrl") != null && !string.IsNullOrEmpty(Eval("ImagenUrl").ToString())) ? Eval("ImagenUrl").ToString() : "~/Pages/MULTIMEDIA/evento-default.jpg" %>'
                                            AlternateText='<%# Eval("NombreEvento") %>' />
                                        <div class="evento-titulo"><%# Eval("NombreEvento") %></div>
                                        <div class="evento-info"><i class="far fa-calendar"></i> <%# Convert.ToDateTime(Eval("Fecha")).ToString("dd/MM/yyyy") %></div>
                                        <div class="evento-info"><i class="fas fa-map-marker-alt"></i> <%# Eval("Lugar") %></div>
                                        <div class='<%# Convert.ToInt32(Eval("CuposDisponibles")) > 0 ? "cupos" : "sin-cupos" %>'>
                                            <i class="fas fa-ticket-alt"></i> <%# Eval("CuposDisponibles") %> / <%# Eval("CapacidadMaxima") %> cupos
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                        <button class="carousel-btn next" onclick="scrollCarousel('carousel<%# Eval("CategoriaID") %>', 220); return false;">
                            <i class="fas fa-chevron-right"></i>
                        </button>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>

        <asp:Label ID="lblMensaje" runat="server" CssClass="mensaje"></asp:Label>
    </form>

    <script type="text/javascript">
        let autoScrollInterval;
        let currentIndex = 0;
        let totalCards = 0;
        let cardsPerView = 0;
        let carouselElement = null;

        // Calcular cuántas tarjetas se ven según el ancho de pantalla
        function calcularCardsPorVista() {
            if (window.innerWidth >= 1200) return 5;
            if (window.innerWidth >= 992) return 4;
            if (window.innerWidth >= 768) return 3;
            if (window.innerWidth >= 576) return 2;
            return 1;
        }

        // Actualizar puntos indicadores
        function actualizarIndicadores() {
            const dots = document.querySelectorAll('#indicatorsPrincipal .carousel-dot');
            dots.forEach((dot, i) => {
                if (i === currentIndex) {
                    dot.classList.add('active');
                } else {
                    dot.classList.remove('active');
                }
            });
        }

        // Mover carrusel a un índice específico
        function irAEvento(index) {
            if (!carouselElement || totalCards === 0) return;

            // Limitar índice
            const maxIndex = Math.max(0, totalCards - cardsPerView);
            currentIndex = Math.min(Math.max(0, index), maxIndex);

            // Calcular scroll
            const cardWidth = 240; // ancho de tarjeta + gap
            const scrollAmount = currentIndex * cardWidth;

            carouselElement.scrollTo({
                left: scrollAmount,
                behavior: 'smooth'
            });

            actualizarIndicadores();
        }

        // Mover carrusel hacia adelante o atrás
        function moverCarrusel(carouselId, direccion) {
            if (carouselId !== 'carouselPrincipal') return;

            const nuevoIndex = currentIndex + direccion;
            const maxIndex = Math.max(0, totalCards - cardsPerView);

            if (nuevoIndex >= 0 && nuevoIndex <= maxIndex) {
                irAEvento(nuevoIndex);
            } else if (nuevoIndex < 0 && totalCards > cardsPerView) {
                // Ir al final
                irAEvento(maxIndex);
            } else if (nuevoIndex > maxIndex && totalCards > cardsPerView) {
                // Ir al inicio
                irAEvento(0);
            }
        }

        // Crear puntos indicadores
        function crearIndicadores() {
            const indicatorsContainer = document.getElementById('indicatorsPrincipal');
            if (!indicatorsContainer) return;

            indicatorsContainer.innerHTML = '';

            const maxIndicators = Math.max(1, Math.ceil(totalCards / cardsPerView));

            for (let i = 0; i < maxIndicators; i++) {
                const dot = document.createElement('span');
                dot.className = 'carousel-dot' + (i === 0 ? ' active' : '');
                dot.onclick = (function (index) {
                    return function () { irAEvento(index * cardsPerView); };
                })(i);
                indicatorsContainer.appendChild(dot);
            }
        }

        // Inicializar carrusel principal
        function inicializarCarruselPrincipal() {
            carouselElement = document.getElementById('carouselPrincipal');
            if (!carouselElement) return;

            const cards = carouselElement.querySelectorAll('.evento-card');
            totalCards = cards.length;

            if (totalCards === 0) return;

            cardsPerView = calcularCardsPorVista();
            currentIndex = 0;

            crearIndicadores();

            // Detener auto-scroll anterior
            if (autoScrollInterval) clearInterval(autoScrollInterval);

            // Iniciar auto-scroll SOLO si hay más tarjetas que las que se ven
            if (totalCards > cardsPerView) {
                autoScrollInterval = setInterval(function () {
                    moverCarrusel('carouselPrincipal', 1);
                }, 4000);
            }

            // Eventos para detener auto-scroll
            carouselElement.addEventListener('mouseenter', function () {
                if (autoScrollInterval) clearInterval(autoScrollInterval);
            });

            carouselElement.addEventListener('mouseleave', function () {
                if (autoScrollInterval) clearInterval(autoScrollInterval);
                if (totalCards > cardsPerView) {
                    autoScrollInterval = setInterval(function () {
                        moverCarrusel('carouselPrincipal', 1);
                    }, 4000);
                }
            });

            // Evento scroll para sincronizar puntos
            carouselElement.addEventListener('scroll', function () {
                const scrollLeft = carouselElement.scrollLeft;
                const cardWidth = 240;
                const newIndex = Math.round(scrollLeft / cardWidth);
                const maxIndex = Math.max(0, totalCards - cardsPerView);
                const clampedIndex = Math.min(Math.max(0, newIndex), maxIndex);

                if (clampedIndex !== currentIndex) {
                    currentIndex = clampedIndex;
                    actualizarIndicadores();
                }
            });
        }

        // Función para carruseles secundarios (sin auto-scroll)
        function scrollCarousel(carouselId, amount) {
            const carousel = document.getElementById(carouselId);
            if (carousel) {
                carousel.scrollBy({
                    left: amount,
                    behavior: 'smooth'
                });
            }
        }

        // Re-inicializar al cambiar tamaño de pantalla
        let resizeTimeout;
        window.addEventListener('resize', function () {
            clearTimeout(resizeTimeout);
            resizeTimeout = setTimeout(function () {
                const oldCardsPerView = cardsPerView;
                cardsPerView = calcularCardsPorVista();

                if (oldCardsPerView !== cardsPerView && totalCards > 0) {
                    crearIndicadores();
                    irAEvento(currentIndex);
                }
            }, 250);
        });

        // Inicializar cuando la página cargue
        document.addEventListener('DOMContentLoaded', function () {
            inicializarCarruselPrincipal();
        });
    </script>
</body>
</html>