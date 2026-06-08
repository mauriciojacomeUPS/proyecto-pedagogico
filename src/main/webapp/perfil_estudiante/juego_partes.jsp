<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // VALIDACIÓN DE SESIÓN
    String nombre = (String) session.getAttribute("usuario_nombre");
    if (nombre == null) { response.sendRedirect("../login.jsp"); return; }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>¡Arma la Planta! | El Bosque Mágico</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Fredoka+One&family=Nunito:wght@600;800&display=swap" rel="stylesheet">
    
    <style>
        /* Estructura para el Footer abajo */
        html, body { height: 100%; display: flex; flex-direction: column; margin: 0; }
        .content-wrapper { flex: 1 0 auto; display: flex; flex-direction: column; align-items: center; padding-bottom: 60px; }
        
        body { 
            background: linear-gradient(135deg, #ECFDF5 0%, #D1FAE5 100%); 
            font-family: 'Nunito', sans-serif; 
            color: #064E3B; /* Verde muy oscuro para alto contraste */
        }

        /* Títulos */
        .titulo-juego { 
            font-family: 'Fredoka One', cursive;
            color: #14532D; /* Verde bosque profundo */
            text-shadow: 2px 2px #FFFFFF; 
            font-size: 3.5rem; 
            margin-top: 40px; 
        }

        .subtitulo {
            color: #0F172A; /* Gris muy oscuro, aprueba AAA */
            font-weight: 800;
        }

        /* Contenedor principal del juego */
        .game-container { 
            position: relative; 
            display: inline-block; 
            margin-top: 30px; 
            background: #FFFFFF;
            padding: 20px;
            border-radius: 25px;
            box-shadow: 0 15px 35px rgba(6, 78, 59, 0.15);
            border: 6px solid #10B981;
        }
        
        .img-planta { max-width: 450px; height: auto; border-radius: 15px; }
        
        /* Zonas de soltado (DROP ZONES) Accesibles */
        .drop-zone { 
            position: absolute; 
            width: 100px; 
            height: 45px; 
            border: 3px dashed #059669; 
            background: rgba(255, 255, 255, 0.85);
            display: flex; align-items: center; justify-content: center;
            font-family: 'Fredoka One', cursive;
            font-size: 1.1rem; 
            transition: all 0.3s ease; 
            cursor: crosshair; 
            border-radius: 12px;
            z-index: 5;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }

        .drop-zone.correct { 
            background: #15803D; /* Verde oscuro */
            color: #FFFFFF; /* Texto blanco puro = Contraste Perfecto */
            border: 3px solid #064E3B; 
            box-shadow: 0 0 15px rgba(21, 128, 61, 0.6);
            transform: scale(1.1);
        }

        /* Piezas arrastrables (Alto contraste) */
        .draggable-container {
            background: rgba(255, 255, 255, 0.8);
            padding: 25px;
            border-radius: 25px;
            border: 4px dashed #D97706;
            margin-top: 50px;
        }

        .draggable { 
            cursor: grab; 
            background: #F59E0B; /* Amarillo/Naranja cálido */
            padding: 12px 35px; 
            border-radius: 15px; 
            font-family: 'Fredoka One', cursive;
            font-size: 1.4rem;
            border: 3px solid #B45309; 
            box-shadow: 0 6px 0 #B45309, 0 10px 15px rgba(0,0,0,0.1);
            color: #451A03; /* Café extremadamente oscuro para texto (Pasa WCAG AAA) */
            transition: transform 0.2s, box-shadow 0.2s;
        }
        
        .draggable:hover {
            transform: translateY(-3px);
            background: #FBBF24;
        }

        .draggable:active {
            cursor: grabbing;
            transform: translateY(6px);
            box-shadow: 0 0 0 #B45309, 0 2px 5px rgba(0,0,0,0.1);
        }

        /* Botón de volver accesible */
        .btn-volver {
            background-color: #D97706;
            color: #FFFFFF;
            border: 3px solid #B45309;
            transition: transform 0.3s;
        }
        .btn-volver:hover, .btn-volver:focus {
            background-color: #B45309;
            color: #FFFFFF;
            transform: scale(1.05);
        }

        /* Footer */
        .main-footer { 
            flex-shrink: 0; 
            background-color: #064E3B; /* Contraste perfecto para footer */
            color: #FFFFFF; 
            padding: 25px 0; 
            border-top: 6px solid #047857; 
        }
    </style>
</head>
<body>

<header class="text-center w-100 pt-3">
    <h1 class="titulo-juego"><span aria-hidden="true">🧩</span> ¡Ubica las partes!</h1>
</header>

<main class="content-wrapper text-center w-100">
    <div class="container">
        <p class="fs-4 subtitulo">Arrastra las etiquetas a su lugar correcto en la planta.</p>
        
        <div class="game-container">
            <img src="../iconos/planta.jpg" class="img-planta" alt="Ilustración de una planta con sus partes para armar">
            
            <div class="drop-zone" style="top: 15%; left: 40%;" ondrop="drop(event)" ondragover="allowDrop(event)" data-target="Flor" aria-label="Zona para ubicar la Flor"></div>
            <div class="drop-zone" style="top: 35%; left: 10%;" ondrop="drop(event)" ondragover="allowDrop(event)" data-target="Hoja" aria-label="Zona para ubicar la Hoja"></div>
            <div class="drop-zone" style="top: 55%; left: 40%;" ondrop="drop(event)" ondragover="allowDrop(event)" data-target="Tallo" aria-label="Zona para ubicar el Tallo"></div>
            <div class="drop-zone" style="top: 85%; left: 40%;" ondrop="drop(event)" ondragover="allowDrop(event)" data-target="Raíz" aria-label="Zona para ubicar la Raíz"></div>
        </div>

        <div class="draggable-container d-flex justify-content-center gap-4 flex-wrap mx-auto" style="max-width: 650px;">
            <div class="draggable" draggable="true" ondragstart="drag(event)" id="Raíz" role="button" tabindex="0" aria-label="Pieza de la Raíz">Raíz</div>
            <div class="draggable" draggable="true" ondragstart="drag(event)" id="Tallo" role="button" tabindex="0" aria-label="Pieza del Tallo">Tallo</div>
            <div class="draggable" draggable="true" ondragstart="drag(event)" id="Hoja" role="button" tabindex="0" aria-label="Pieza de la Hoja">Hoja</div>
            <div class="draggable" draggable="true" ondragstart="drag(event)" id="Flor" role="button" tabindex="0" aria-label="Pieza de la Flor">Flor</div>
        </div>

        <div id="status" class="mt-4 fs-2 mb-4" role="alert" aria-live="polite"></div>
        
        <a href="aventura.jsp" class="btn btn-volver rounded-pill px-5 py-3 fs-5 fw-bold shadow-sm mt-3" aria-label="Regresar al mapa principal de la aventura">
            <i class="bi bi-arrow-left-circle-fill me-2" aria-hidden="true"></i> Volver al Mapa
        </a>
    </div>
</main>

<footer class="main-footer text-center">
    <div class="container">
        <span class="fw-bold"><i class="bi bi-tree-fill text-success" aria-hidden="true"></i> Aventura Botánica</span> &copy; 2026.
    </div>
</footer>

<jsp:include page="../accesibilidad.jsp" />

<script>
    // LÓGICA DE JUEGO
    function allowDrop(ev) { ev.preventDefault(); }
    function drag(ev) { ev.dataTransfer.setData("text", ev.target.id); }

    function drop(ev) {
        ev.preventDefault();
        var data = ev.dataTransfer.getData("text");
        var target = ev.target.getAttribute("data-target");

        if (data === target) {
            ev.target.classList.add('correct');
            ev.target.innerText = data; // Solo cuando acierta, el texto aparece en blanco sobre verde oscuro
            document.getElementById(data).style.display = "none";
            checkWin();
        } else {
            alert("¡Ups! Esa no es la parte correcta. ¡Inténtalo de nuevo!");
        }
    }

    let count = 0;
    function checkWin() {
        count++;
        if(count === 4) {
            // Contraste oscuro para el mensaje de victoria
            document.getElementById("status").innerHTML = "<span aria-hidden='true'>🎉</span> <span style='color: #064E3B; font-family: \"Fredoka One\", cursive;'>¡Excelente Botánico! Has completado la planta.</span> <span aria-hidden='true'>🎉</span>";
        }
    }
</script>
</body>
</html>