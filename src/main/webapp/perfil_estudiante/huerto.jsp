<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // VALIDACIÓN DE SESIÓN (Para mantener la seguridad del bosque)
    String nombre = (String) session.getAttribute("usuario_nombre");
    if (nombre == null) { response.sendRedirect("../login.jsp"); return; }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mi Huerto Botánico | El Bosque Mágico</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Fredoka+One&family=Segoe+UI:wght@400;600&display=swap" rel="stylesheet">
    
    <style>
        /* --- BLOQUE ANTICAMIÓN: Blindaje --- */
        img[src*="camion"], img[src*="truck"], [class*="camion"], [id*="truck"], .camion, .truck { 
            display: none !important; opacity: 0 !important; height: 0 !important; width: 0 !important; 
        }

        /* Estructura para el Footer abajo */
        html, body { height: 100%; display: flex; flex-direction: column; margin: 0; }
        .content-wrapper { flex: 1 0 auto; display: flex; justify-content: center; align-items: center; padding: 40px 20px; }
        
        body { 
            background: linear-gradient(135deg, #ECFDF5 0%, #D1FAE5 100%); 
            font-family: 'Fredoka One', cursive; 
            color: #064E3B; /* Verde muy oscuro, accesible */
        }
        
        /* Tarjeta más grande y llamativa */
        .garden-card {
            background: #FFFFFF; 
            border-radius: 40px; 
            padding: 50px;
            box-shadow: 0 20px 40px rgba(6, 78, 59, 0.15); 
            border: 6px solid #10B981;
            max-width: 650px; 
            width: 100%;
            transition: transform 0.3s ease;
        }
        .garden-card:hover { border-color: #059669; }

        /* Contenedor y Planta Gigante */
        .plant-container { position: relative; display: inline-block; margin-top: 20px; }
        .planta-img { 
            width: 320px; 
            transition: transform 0.3s ease; 
            filter: drop-shadow(0 10px 15px rgba(0,0,0,0.1));
        }
        
        /* Regadera ajustada al nuevo tamaño */
        #watering-can-overlay {
            position: absolute; top: -10px; right: -20px; font-size: 5rem;
            color: #0284C7; /* Azul oscuro accesible */
            display: none; filter: drop-shadow(3px 3px 8px rgba(0,0,0,0.3));
            animation: bounce 1s infinite;
        }
        
        @keyframes bounce { 0%, 100% { transform: translateY(0) rotate(-15deg); } 50% { transform: translateY(-15px) rotate(-15deg); } }

        /* Caja de información más amigable */
        #info-box {
            background: #F0F9FF; border-left: 6px solid #0284C7;
            padding: 20px; border-radius: 15px; margin-top: 30px;
            display: none; text-align: left; font-family: 'Segoe UI', sans-serif;
            box-shadow: 0 5px 15px rgba(2, 132, 199, 0.1);
        }

        /* Botones robustos y de alto contraste */
        .btn-huerto {
            font-size: 1.25rem;
            padding: 15px;
            border-radius: 50px;
            font-family: 'Fredoka One', cursive;
            letter-spacing: 1px;
            transition: transform 0.2s, box-shadow 0.2s;
            border: 3px solid transparent;
        }
        
        .btn-regar { background-color: #0284C7; color: #FFFFFF; border-color: #0369A1; }
        .btn-regar:hover { background-color: #0369A1; color: #FFFFFF; transform: scale(1.05); }

        .btn-volver { background-color: #F59E0B; color: #451A03; border-color: #B45309; }
        .btn-volver:hover { background-color: #D97706; color: #FFFFFF; transform: scale(1.05); }
        
        /* Footer */
        .main-footer { flex-shrink: 0; background-color: #064E3B; color: #FFFFFF; padding: 20px 0; border-top: 5px solid #047857; font-family: 'Segoe UI', sans-serif;}
    </style>
</head>
<body>

<main class="content-wrapper">
    <div class="garden-card text-center">
        <h1 class="text-success mb-2" style="font-size: 3rem; color: #15803D !important;"><span aria-hidden="true">🌸</span> Mi Huerto</h1>
        <p class="fs-5 text-dark fw-bold" style="font-family: 'Segoe UI', sans-serif;">¡Activa la regadera y mira cómo crece tu planta!</p>
        
        <div class="plant-container">
            <img id="planta-img" src="https://cdn-icons-png.flaticon.com/512/3757/3757395.png" class="planta-img" alt="Ilustración de una planta lista para ser regada">
            <div id="watering-can-overlay"><i class="bi bi-watering-can-fill" aria-hidden="true"></i></div>
        </div>

        <div id="info-box" aria-live="polite">
            <h2 class="h5 fw-bold mb-2" style="color: #0369A1;"><i class="bi bi-info-circle-fill me-2" aria-hidden="true"></i> Importancia del Riego:</h2>
            <p class="mb-0 fs-6 text-dark fw-bold">El agua permite que la planta realice la fotosíntesis. Sin ella, los nutrientes no pueden llegar a sus hojas para que crezca fuerte.</p>
        </div>
        
        <div class="d-grid gap-3 mt-5">
            <button class="btn btn-regar btn-huerto shadow-sm" onclick="toggleRegadera()" aria-label="Botón para regar la planta">
                <i class="bi bi-water" aria-hidden="true"></i> ¡REGAR PLANTA!
            </button>
            <a href="aventura.jsp" class="btn btn-volver btn-huerto shadow-sm" aria-label="Volver al mapa principal de la aventura">
                <i class="bi bi-map-fill" aria-hidden="true"></i> VOLVER AL MAPA
            </a>
        </div>
    </div>
</main>

<footer class="main-footer text-center">
    <div class="container">
        <span class="fw-bold"><i class="bi bi-tree-fill" style="color: #6EE7B7;" aria-hidden="true"></i> Aventura Botánica &copy; 2026</span>
    </div>
</footer>

<jsp:include page="../accesibilidad.jsp" />

<script>
    let regaderaActiva = false;
    const img = document.getElementById('planta-img');
    const overlay = document.getElementById('watering-can-overlay');
    const infoBox = document.getElementById('info-box');
    
    // Objeto de Audio de JavaScript (Enlace directo a un MP3 libre)
    const sonidoRegadera = new Audio('https://www.soundjay.com/nature/sounds/water-pour-1.mp3');
    sonidoRegadera.loop = true; // Hace que el sonido se repita mientras riegas
    
    // Rutas de imágenes
    const gifUrl = "../iconos/gifplanta.gif"; 
    const staticImg = "https://cdn-icons-png.flaticon.com/512/3757/3757395.png";

    function toggleRegadera() {
        regaderaActiva = !regaderaActiva;
        
        if (regaderaActiva) {
            // Activar: Mostrar regadera, cambiar al GIF, mostrar info y REPRODUCIR SONIDO
            overlay.style.display = 'block';
            img.src = gifUrl + "?t=" + new Date().getTime();
            infoBox.style.display = 'block';
            
            // Inicia el sonido desde el principio
            sonidoRegadera.currentTime = 0;
            sonidoRegadera.play().catch(e => console.log("El navegador bloqueó el autoplay del sonido."));
            
        } else {
            // Desactivar: Ocultar todo, volver a imagen estática y PAUSAR SONIDO
            overlay.style.display = 'none';
            img.src = staticImg;
            infoBox.style.display = 'none';
            
            sonidoRegadera.pause();
        }
    }
</script>
</body>
</html>