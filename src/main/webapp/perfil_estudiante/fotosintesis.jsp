<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String nombre = (String) session.getAttribute("usuario_nombre");
    if (nombre == null) { response.sendRedirect("../login.jsp"); return; }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>La Magia de la Fotosíntesis | El Bosque Mágico</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="../css/estilos.css" rel="stylesheet" type="text/css" />
    <style>
        /* Estructura para fijar el footer */
        html, body { height: 100%; display: flex; flex-direction: column; margin: 0; }
        .content-wrapper { flex: 1 0 auto; display: flex; flex-direction: column; justify-content: center; }
        
        /* Transición suave para el fondo del body */
        body { transition: background-color 0.8s ease; }

        /* Panel Interactivo */
        .interactivo-box { 
            transition: background 0.8s ease, box-shadow 0.3s ease; 
            border-radius: 30px; 
            padding: 40px; 
            border: 4px dashed rgba(0,0,0,0.1);
        }
        .interactivo-box:hover { box-shadow: 0 15px 35px rgba(0,0,0,0.15) !important; }
        
        /* Sol y Luna con efectos de resplandor (Glow) */
        .sun-moon { 
            font-size: 90px; 
            cursor: pointer; 
            transition: transform 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275), text-shadow 0.5s ease; 
            display: inline-block;
            user-select: none;
        }
        .sun-moon:hover { transform: scale(1.15) rotate(15deg); }
        .glow-sun { text-shadow: 0 0 20px #FFEB3B, 0 0 40px #FF9800; }
        .glow-moon { text-shadow: 0 0 20px #81D4FA, 0 0 40px #0277BD; }

        /* Panel de texto interior */
        .info-panel { 
            background: rgba(255,255,255,0.85); 
            border-radius: 20px; 
            padding: 25px; 
            font-size: 1.25rem; 
            font-weight: 500;
            border-left: 5px solid #4CAF50;
            transition: border-color 0.8s ease;
        }

        /* Animación de la Planta (Ilusión de respirar) */
        @keyframes respirar {
            0% { transform: translateY(0px); }
            50% { transform: translateY(-12px); }
            100% { transform: translateY(0px); }
        }
        .planta-animada {
            animation: respirar 4s ease-in-out infinite;
            border-radius: 20px; 
            border: 6px solid white;
        }

        /* Footer */
        .main-footer { flex-shrink: 0; background-color: #2c3e50; color: #bdc3c7; padding: 20px 0; border-top: 5px solid #388E3C; }
    </style>
</head>
<body id="body-bg" style="background-color: #E0F7FA;">

<div class="content-wrapper">
    <div class="container mt-4 mb-5 text-center">
        
        <div class="mb-4">
            <h1 class="titulo-bosque display-4 fw-bold">La Magia de la Fotosíntesis</h1>
            <p class="text-muted fs-5 fw-medium">Toca el cielo para cambiar el clima y ver qué hace la planta.</p>
        </div>
        
        <div class="row align-items-center g-5 justify-content-center">
            
            <div class="col-md-5">
                <img src="../iconos/planta2.webp" class="img-fluid shadow-lg planta-animada" alt="Ilustración de una planta">
            </div>

            <div class="col-md-6">
                <div id="panel" class="interactivo-box shadow-lg" style="background-color: #FFF9C4;">
                    
                    <div id="icono" class="sun-moon glow-sun" onclick="toggleCiclo()" aria-label="Cambiar entre día y noche" tabindex="0">☀️</div>
                    
                    <h2 id="titulo-estado" class="fw-bold mt-3" style="color: #2E7D32;">¡Es de día!</h2>
                    
                    <div id="texto-explicacion" class="info-panel shadow-sm mt-4 text-start">
                        <i class="bi bi-brightness-high-fill text-warning fs-4 me-2" id="icono-detalle"></i>
                        La planta está fabricando su alimento usando la luz del sol, agua y el dióxido de carbono del aire. 
                        <strong>¡Está liberando oxígeno puro para nosotros!</strong>
                    </div>

                </div>
            </div>
        </div>

        <div class="mt-5 pt-3">
            <a href="aventura.jsp" class="btn btn-warning rounded-pill px-5 py-3 fs-5 fw-bold shadow-sm">
                <i class="bi bi-map-fill me-2"></i> Volver al Mapa
            </a>
        </div>
    </div>
</div>

<footer class="main-footer text-center">
    <div class="container">
        <span class="fw-bold text-white"><i class="bi bi-tree-fill text-success"></i> Aventura Botánica</span> &copy; 2026.
    </div>
</footer>

<jsp:include page="../accesibilidad.jsp" />

<script>
    // Tu lógica original, potenciada para cambiar también los estilos de Glow y Bordes
    let esDia = true;

    function toggleCiclo() {
        const icon = document.getElementById("icono");
        const panel = document.getElementById("panel");
        const body = document.getElementById("body-bg");
        const titulo = document.getElementById("titulo-estado");
        const texto = document.getElementById("texto-explicacion");
        const iconoDetalle = document.getElementById("icono-detalle");

        if (esDia) {
            // --- CAMBIO A NOCHE ---
            icon.innerText = "🌙";
            icon.className = "sun-moon glow-moon"; // Cambia el resplandor a azul
            
            panel.style.backgroundColor = "#CFD8DC";
            panel.style.borderColor = "rgba(255,255,255,0.2)";
            
            body.style.backgroundColor = "#263238";
            
            titulo.innerText = "¡Es de noche!";
            titulo.style.color = "#E0F2F1";
            
            texto.style.borderLeftColor = "#37474F"; // Borde del panel oscuro
            texto.innerHTML = `<i class="bi bi-moon-stars-fill text-primary fs-4 me-2" id="icono-detalle"></i> 
                               La planta descansa. Sin luz, no puede hacer fotosíntesis. Ahora respira oxígeno como nosotros y libera un poco de dióxido de carbono.`;
        } else {
            // --- CAMBIO A DÍA ---
            icon.innerText = "☀️";
            icon.className = "sun-moon glow-sun"; // Cambia el resplandor a amarillo
            
            panel.style.backgroundColor = "#FFF9C4";
            panel.style.borderColor = "rgba(0,0,0,0.1)";
            
            body.style.backgroundColor = "#E0F7FA";
            
            titulo.innerText = "¡Es de día!";
            titulo.style.color = "#2E7D32";
            
            texto.style.borderLeftColor = "#4CAF50"; // Borde del panel verde
            texto.innerHTML = `<i class="bi bi-brightness-high-fill text-warning fs-4 me-2" id="icono-detalle"></i>
                               La planta está fabricando su alimento usando la luz del sol, agua y el dióxido de carbono del aire. 
                               <strong>¡Está liberando oxígeno puro para nosotros!</strong>`;
        }
        esDia = !esDia;
    }
</script>
</body>
</html>