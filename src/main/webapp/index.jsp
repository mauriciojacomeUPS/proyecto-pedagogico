<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Aventura Botánica - Inicio</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;700;900&display=swap" rel="stylesheet">
    
    <style>
        /* Variables de color de alto contraste (Aprobado por WAVE) */
        :root {
            --verde-oscuro: #064E3B; /* Para textos principales */
            --verde-medio: #15803D; /* Para fondos y botones */
            --verde-claro: #ECFDF5; /* Para el fondo de la página */
            --naranja-accion: #B45309; /* Para botones secundarios */
            --blanco: #FFFFFF;
        }

        body { 
            background-color: var(--verde-claro); 
            color: var(--verde-oscuro); 
            font-family: 'Nunito', sans-serif; 
            background-image: radial-gradient(#A7F3D0 1.5px, transparent 1.5px);
            background-size: 25px 25px;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        /* Cabecera con gradiente */
        .hero { 
            background: linear-gradient(135deg, var(--verde-oscuro) 0%, var(--verde-medio) 100%);
            color: var(--blanco); 
            padding: 60px 20px; 
            border-bottom: 6px solid #047857; 
            text-align: center; 
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        .hero h1 {
            font-weight: 900;
            font-size: 3rem;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }

        .hero p {
            font-size: 1.25rem;
            max-width: 750px;
            margin: 0 auto;
            line-height: 1.6;
            opacity: 0.95;
        }

        /* Tarjetas de Exploración (Estilo Aventura) */
        .tarjeta-bosque {
            background-color: var(--blanco);
            border-radius: 25px;
            padding: 40px 20px;
            box-shadow: 0 10px 25px rgba(6, 78, 59, 0.15);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            height: 100%;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            border: 4px solid #10B981;
        }

        .tarjeta-bosque:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 35px rgba(6, 78, 59, 0.25);
        }

        .emoji-grande {
            font-size: 5rem;
            margin-bottom: 15px;
        }

        /* Botón de explorar */
        .btn-custom {
            border-radius: 50px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            padding: 12px 30px;
            transition: all 0.3s ease;
            background-color: var(--naranja-accion); 
            color: var(--blanco);
            border: 2px solid var(--naranja-accion);
            width: 85%;
        }

        .btn-custom:hover, .btn-custom:focus {
            background-color: #92400E;
            border-color: #92400E;
            color: var(--blanco);
            transform: scale(1.05);
        }
    </style>
</head>
<body>
    <header class="hero">
        <h1><span aria-hidden="true">🌿</span> ¡Aventura Botánica!</h1>
        <p class="mt-3">
            Sumérgete en nuestro catálogo interactivo. Aprende los secretos de la naturaleza, 
            descubre propiedades asombrosas y observa las especies en 3D.
        </p>
    </header>

    <main class="container mt-5 mb-5 flex-grow-1">
        <h2 class="text-center fw-bold mb-5" style="color: var(--verde-oscuro);">¿Qué misterio quieres descubrir hoy?</h2>
        
        <div class="row g-4 justify-content-center">
            <div class="col-md-4">
                <div class="tarjeta-bosque">
                    <div class="emoji-grande" aria-hidden="true">🍎</div>
                    <h3 class="h4 fw-bold mt-2 text-center" style="color: var(--verde-oscuro);">Súper Poderosas</h3>
                    <a href="perfil_estudiante/ver_planta.jsp?cat=1" class="btn btn-custom mt-3 shadow-sm text-center" aria-label="Explorar plantas súper poderosas">¡EXPLORAR!</a>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="tarjeta-bosque">
                    <div class="emoji-grande" aria-hidden="true">🌿</div>
                    <h3 class="h4 fw-bold mt-2 text-center" style="color: var(--verde-oscuro);">Mágicas que Curan</h3>
                    <a href="perfil_estudiante/ver_planta.jsp?cat=2" class="btn btn-custom mt-3 shadow-sm text-center" aria-label="Explorar plantas mágicas que curan">¡EXPLORAR!</a>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="tarjeta-bosque">
                    <div class="emoji-grande" aria-hidden="true">🌸</div>
                    <h3 class="h4 fw-bold mt-2 text-center" style="color: var(--verde-oscuro);">Plantas de Colores</h3>
                    <a href="perfil_estudiante/ver_planta.jsp?cat=3" class="btn btn-custom mt-3 shadow-sm text-center" aria-label="Explorar plantas de colores">¡EXPLORAR!</a>
                </div>
            </div>
        </div>

        <div class="text-center mt-5 pt-4 border-top border-success border-opacity-25">
            <p class="text-muted fw-bold mb-2">¿Quieres acceder al Huerto, los Desafíos y la Bitácora?</p>
            <a href="login.jsp" class="btn btn-outline-success fw-bold px-4 rounded-pill">Iniciar Sesión en el Sistema</a>
        </div>
    </main>

    <footer class="text-center py-4 mt-auto" style="background-color: var(--verde-oscuro); color: var(--blanco);">
        <small>&copy; 2026 Bosque Mágico</small>
    </footer>

    <jsp:include page="accesibilidad.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>