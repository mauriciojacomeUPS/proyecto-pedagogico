<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // VALIDACIÓN FLEXIBLE: Permite invitados y usuarios logueados
    String nombre = (String) session.getAttribute("usuario_nombre");
    boolean esInvitado = (nombre == null); // Detecta si viene del index sin iniciar sesión

    String cat = request.getParameter("cat");
    if (cat == null) cat = "1"; 

    String titulo = "", video = "", modelo3d = "", colorTema = "";
    String[] datosCuriosos;

    // Lógica con recursos y múltiples datos curiosos
    switch(cat) {
        case "1": 
            titulo = "Apple Tree (El Árbol de Manzanas)"; 
            video = "https://www.youtube.com/embed/ZfzM3IXKWzE";
            modelo3d = "https://sketchfab.com/models/e6396aea1101449e98a5dd3f24e0fce5/embed"; 
            datosCuriosos = new String[]{
                "¡Las manzanas flotan en el agua porque el 25% de su volumen es aire!",
                "Se necesitan unas 50 hojas trabajando en el árbol para producir una sola manzana.",
                "Existen miles de tipos de manzanas. ¡Si probaras una al día, tardarías 20 años en probarlas todas!"
            };
            colorTema = "#B91C1C"; 
            break;
        case "2": 
            titulo = "Aloe Vera (La Planta Sanadora)"; 
            video = "https://www.youtube.com/embed/vCbeW-gIPh4";
            modelo3d = "https://sketchfab.com/models/689a4edc310149938fddf1e875bf2562/embed"; 
            datosCuriosos = new String[]{
                "Dentro de sus hojas tiene un gel mágico que ayuda a curar raspones y quemaduras solares.",
                "¡El Aloe Vera puede sobrevivir meses sin agua cerrando sus poros para no sudar!",
                "Se le conoce como la 'Planta de la Inmortalidad' y se usa desde la época de los antiguos egipcios."
            };
            colorTema = "#15803D"; 
            break;
        case "3": 
        default:
            titulo = "Tulip (El Tulipán de Colores)"; 
            video = "https://www.youtube.com/embed/zqhXLqFVJ-A";
            modelo3d = "https://sketchfab.com/models/aec0943ae2184cd7aa43c04945952d70/embed"; 
            datosCuriosos = new String[]{
                "En el pasado, ¡los tulipanes eran tan valiosos que la gente los cambiaba por casas enteras!",
                "Los tulipanes siguen creciendo hasta 2 centímetros incluso después de haber sido cortados y puestos en agua.",
                "¡Sus pétalos son comestibles! En algunas partes del mundo se usan en ensaladas en lugar de cebollas."
            };
            colorTema = "#BE185D"; 
            break;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Explorando | <%= titulo %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Fredoka+One&family=Nunito:wght@600;800&display=swap" rel="stylesheet">
    <style>
        html, body { height: 100%; display: flex; flex-direction: column; margin: 0; }
        body { 
            font-family: 'Nunito', sans-serif; 
            background: linear-gradient(135deg, #ECFDF5 0%, #D1FAE5 100%); 
        }
        
        .titulo-plantas { 
            font-family: 'Fredoka One', cursive;
            color: <%= colorTema %>; 
            text-shadow: 2px 2px #FFFFFF; 
        }

        .card-estilo { 
            border-radius: 30px; 
            border: 5px solid <%= colorTema %>; 
            background: #FFFFFF; 
            overflow: hidden; 
        }

        .btn-regreso { 
            border-radius: 50px; 
            padding: 12px 30px; 
            font-family: 'Fredoka One', cursive;
            transition: transform 0.2s; 
            color: #451A03;
            border: 3px solid #B45309;
        }
        .btn-regreso:hover { transform: scale(1.05); background-color: #D97706; color: #FFFFFF;}

        .dato-box { 
            background: #FEF9C3; 
            border: 4px dashed #D97706; 
            border-radius: 20px; 
            padding: 25px; 
            margin-top: 20px; 
            min-height: 140px; 
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        
        #texto-curioso {
            transition: opacity 0.5s ease-in-out;
            opacity: 1;
        }

        .main-footer { flex-shrink: 0; background-color: #064E3B; color: #FFFFFF; padding: 20px 0; border-top: 5px solid #047857; }
    </style>
</head>
<body>

    <main class="container my-5 text-center flex-grow-1">
        
        <header>
            <h1 class="titulo-plantas display-4 fw-bold mt-3">
                <span aria-hidden="true"><%= cat.equals("1") ? "🍎" : (cat.equals("2") ? "🌿" : "🌸") %></span> 
                <%= titulo %>
            </h1>
        </header>
        
        <div class="dato-box shadow-sm mb-5 mx-auto" style="max-width: 800px;" aria-live="polite">
            <h2 class="h4 fw-bold" style="color: #B45309;">
                <i class="bi bi-lightbulb-fill" aria-hidden="true"></i> ¿Sabías que...?
            </h2>
            <p id="texto-curioso" class="fs-4 mt-2 fw-bold" style="color: #451A03;"><%= datosCuriosos[0] %></p>
            
            <div class="progress mt-3" style="height: 5px; background-color: #FDE047;">
                <div id="barra-progreso" class="progress-bar bg-warning" role="progressbar" style="width: 0%; transition: width 0.1s linear;"></div>
            </div>
        </div>

        <div class="row mt-4 g-4 justify-content-center">
            <div class="col-md-6 col-lg-5">
                <h3 class="h4 fw-bold" style="color: <%= colorTema %>;">¡Gírala en 3D!</h3>
                <div class="card-estilo shadow-lg p-1">
                    <iframe src="<%= modelo3d %>" width="100%" height="350px" frameborder="0" allow="autoplay; fullscreen; xr-spatial-tracking" allowfullscreen title="Modelo 3D interactivo de <%= titulo %>"></iframe>
                </div>
            </div>
            <div class="col-md-6 col-lg-5">
                <h3 class="h4 fw-bold" style="color: <%= colorTema %>;">¡Mira el video!</h3>
                <div class="card-estilo shadow-lg p-1">
                    <iframe src="<%= video %>" width="100%" height="350px" frameborder="0" allowfullscreen title="Video educativo sobre <%= titulo %>"></iframe>
                </div>
            </div>
        </div>
        
        <div class="mt-5">
            <% if(esInvitado) { %>
                <a href="../index.jsp" class="btn btn-lg btn-warning btn-regreso shadow-sm" aria-label="Volver a la página principal de inicio">
                    <i class="bi bi-house-door-fill me-2" aria-hidden="true"></i> ¡Volver al Inicio!
                </a>
            <% } else { %>
                <a href="aventura.jsp" class="btn btn-lg btn-warning btn-regreso shadow-sm" aria-label="Volver al menú principal del bosque">
                    <i class="bi bi-arrow-left-circle-fill me-2" aria-hidden="true"></i> ¡Volver al Bosque!
                </a>
            <% } %>
        </div>
    </main>

    <footer class="main-footer text-center">
        <div class="container">
            <span class="fw-bold"><i class="bi bi-tree-fill text-success" aria-hidden="true"></i> Aventura Botánica &copy; 2026</span>
        </div>
    </footer>

    <jsp:include page="../accesibilidad.jsp" />

    <script>
        const datos = [
            <% for(int i = 0; i < datosCuriosos.length; i++) { %>
                "<%= datosCuriosos[i] %>"<%= (i < datosCuriosos.length - 1) ? "," : "" %>
            <% } %>
        ];

        let indiceActual = 0;
        const textoElemento = document.getElementById("texto-curioso");
        const barraProgreso = document.getElementById("barra-progreso");
        
        const tiempoRotacion = 6000; 
        let tiempoActual = 0;

        setInterval(() => {
            tiempoActual += 100;
            let porcentaje = (tiempoActual / tiempoRotacion) * 100;
            barraProgreso.style.width = porcentaje + "%";

            if (tiempoActual >= tiempoRotacion) {
                tiempoActual = 0; 
                barraProgreso.style.width = "0%";
                textoElemento.style.opacity = 0; 
                
                setTimeout(() => {
                    indiceActual = (indiceActual + 1) % datos.length;
                    textoElemento.innerText = datos[indiceActual];
                    textoElemento.style.opacity = 1; 
                }, 500); 
            }
        }, 100);
    </script>
</body>
</html>