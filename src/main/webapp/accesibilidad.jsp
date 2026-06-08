<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>
    /* Panel flotante */
    .panel-accesibilidad {
        position: fixed;
        bottom: 20px;
        left: 20px; 
        z-index: 999999;
        display: flex;
        flex-direction: column-reverse; 
        gap: 12px;
    }

    /* Botón principal */
    .btn-principal {
        background-color: #064E3B; 
        color: white;
        border-radius: 50px;
        padding: 12px 22px;
        font-size: 1.05rem;
        font-weight: bold;
        border: 3px solid rgba(255,255,255,0.9);
        box-shadow: 0 4px 15px rgba(0,0,0,0.3);
        cursor: pointer;
        display: flex;
        align-items: center;
        gap: 10px;
        transition: all 0.3s ease;
    }

    .btn-principal:hover { transform: scale(1.05); background-color: #047857; }

    /* Contenedor del menú */
    .menu-opciones {
        display: flex;
        flex-direction: column;
        gap: 10px;
        max-height: 0;
        overflow: hidden;
        opacity: 0;
        transition: max-height 0.3s ease-out, opacity 0.3s ease;
    }

    .menu-opciones.abierto {
        max-height: 150px; 
        opacity: 1;
    }

    /* Botón de Voz */
    .btn-opcion {
        border-radius: 50px;
        padding: 10px 20px;
        font-size: 0.95rem;
        font-weight: bold;
        display: flex;
        align-items: center;
        gap: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        border: 2px solid rgba(255,255,255,0.8);
        transition: transform 0.2s ease;
        color: white;
        cursor: pointer;
        width: 100%;
        justify-content: flex-start;
    }

    .btn-opcion:hover { transform: scale(1.05); }

    /* Control de Zoom (+ / -) */
    .control-zoom {
        background-color: #0284C7; /* Azul oscuro accesible */
        border-radius: 50px;
        padding: 8px 15px;
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 12px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        border: 2px solid rgba(255,255,255,0.8);
        color: white;
    }

    .btn-ajuste-zoom {
        background: none;
        border: none;
        color: white;
        font-size: 1.3rem;
        cursor: pointer;
        padding: 0;
        transition: transform 0.2s, color 0.2s;
        display: flex;
        align-items: center;
    }

    .btn-ajuste-zoom:hover {
        transform: scale(1.2);
        color: #FEF08A; /* Amarillo claro al pasar el mouse */
    }

    .texto-porcentaje {
        font-weight: bold;
        font-size: 0.95rem;
        min-width: 45px;
        text-align: center;
    }
</style>

<div class="panel-accesibilidad">
    <!-- Botón Principal -->
    <button class="btn-principal" onclick="toggleMenu()" aria-label="Abrir panel de accesibilidad">
        <i class="bi bi-universal-access-circle fs-4" aria-hidden="true"></i> Accesibilidad
    </button>
    
    <!-- Sub-menú Desplegable -->
    <div id="menu-acc" class="menu-opciones">
        
        <!-- Botón de Asistente de Voz -->
        <button id="btn-voz" class="btn-opcion bg-danger" onclick="toggleVoz()" aria-label="Activar o desactivar Asistente de Voz">
            <i id="icono-voz" class="bi bi-earbuds fs-5" aria-hidden="true"></i> <span id="texto-voz">Voz OFF</span>
        </button>
        
        <!-- Control de Zoom Interactivo -->
        <div class="control-zoom" role="group" aria-label="Controles de tamaño de pantalla">
            <i class="bi bi-search" aria-hidden="true"></i>
            <button class="btn-ajuste-zoom" onclick="ajustarZoom(-10)" aria-label="Reducir tamaño de letra">
                <i class="bi bi-dash-circle-fill" aria-hidden="true"></i>
            </button>
            <span id="texto-zoom" class="texto-porcentaje" aria-live="polite">100%</span>
            <button class="btn-ajuste-zoom" onclick="ajustarZoom(10)" aria-label="Aumentar tamaño de letra">
                <i class="bi bi-plus-circle-fill" aria-hidden="true"></i>
            </button>
        </div>
        
    </div>
</div>

<script>
    // Variables guardadas en el navegador
    let vozActiva = localStorage.getItem('vozActiva') === 'true';
    let nivelZoom = parseInt(localStorage.getItem('nivelZoom')) || 100;
    let menuAbierto = false;
    
    let synth = window.speechSynthesis;
    let speakingTimeout = null;

    // Al cargar la página
    document.addEventListener("DOMContentLoaded", () => {
        aplicarEstadoVoz();
        aplicarZoomFisico();
    });

    // --- 0. LÓGICA DEL MENÚ DESPLEGABLE ---
    function toggleMenu() {
        menuAbierto = !menuAbierto;
        const menu = document.getElementById("menu-acc");
        if (menuAbierto) {
            menu.classList.add("abierto");
        } else {
            menu.classList.remove("abierto");
        }
    }

    // --- 1. LÓGICA DE VOZ ---
    function toggleVoz() {
        vozActiva = !vozActiva;
        localStorage.setItem('vozActiva', vozActiva); 
        aplicarEstadoVoz();
        if (vozActiva) hablar("Asistente de voz activado.");
        else synth.cancel();
    }

    function aplicarEstadoVoz() {
        const btnVoz = document.getElementById("btn-voz");
        const textoVoz = document.getElementById("texto-voz");
        
        if (vozActiva) {
            btnVoz.classList.replace("bg-danger", "bg-success");
            textoVoz.innerText = "Voz ON";
        } else {
            btnVoz.classList.replace("bg-success", "bg-danger");
            textoVoz.innerText = "Voz OFF";
        }
    }

    function hablar(texto) {
        if (!vozActiva || !texto) return;
        synth.cancel(); 
        let locucion = new SpeechSynthesisUtterance(texto);
        locucion.lang = 'es-ES'; 
        locucion.rate = 0.95; 
        synth.speak(locucion);
    }

    document.addEventListener('mouseover', (e) => {
        if (!vozActiva) return;
        const leible = e.target.closest('button, a, h1, h2, h3, p, label, input, select, td, th');
        if (leible) {
            clearTimeout(speakingTimeout);
            speakingTimeout = setTimeout(() => {
                let textoALeer = leible.getAttribute('aria-label') || leible.placeholder || leible.innerText;
                if (textoALeer) hablar(textoALeer.trim());
            }, 300); 
        }
    });

    // --- 2. LÓGICA DE ZOOM DINÁMICO ---
    function ajustarZoom(cambio) {
        nivelZoom += cambio;
        
        // Ponemos límites prácticos para no romper el diseño (entre 80% y 150%)
        if (nivelZoom < 80) nivelZoom = 80;
        if (nivelZoom > 150) nivelZoom = 150;
        
        localStorage.setItem('nivelZoom', nivelZoom);
        aplicarZoomFisico();
    }

    function aplicarZoomFisico() {
        document.getElementById("texto-zoom").innerText = nivelZoom + "%";
        // Aplica el zoom directo a la página
        document.body.style.zoom = (nivelZoom / 100);
    }
</script>