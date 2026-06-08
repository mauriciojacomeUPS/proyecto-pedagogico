<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // VALIDACIÓN DE SESIÓN
    String nombre = (String) session.getAttribute("usuario_nombre");
    if (nombre == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>¡Tu Gran Aventura Botánica! | El Bosque Mágico</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="../css/estilos.css" rel="stylesheet" type="text/css" />
    
    <style>
        html, body { height: 100%; display: flex; flex-direction: column; margin: 0; }
        .content-wrapper { flex: 1 0 auto; display: flex; flex-direction: column; }
        
        .container-aventura {
            max-width: 1300px; 
            width: 95%;
            margin: 0 auto;
        }

        .centro-absoluto {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 20px 0;
        }

        /* FONDO ESTIRADO Y MÁS ALTO */
        body {
            background-image: url('../iconos/fondo.png');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            background-repeat: no-repeat;
            background-color: #ECFDF5; 
            margin: 0;
            min-height: 100vh;
        }
        
        .main-footer { flex-shrink: 0; background-color: #064E3B; color: #FFFFFF; padding: 25px 0; border-top: 5px solid #047857; }
        
        /* Ocultar camiones */
        img[src*="camion"], img[src*="truck"] { display: none !important; }

        /* Ajustes de WAVE - Alto Contraste */
        .header-accesible {
            background-color: #14532D; /* Verde muy oscuro para contraste con blanco */
            border-bottom: 8px solid #064E3B;
        }

        .titulo-bosque {
            color: #064E3B;
            text-shadow: 1px 1px 0px #FFFFFF, -1px -1px 0px #FFFFFF, 1px -1px 0px #FFFFFF, -1px 1px 0px #FFFFFF; /* Borde blanco para garantizar lectura sobre el fondo */
            background: rgba(255, 255, 255, 0.85);
            padding: 15px 40px;
            border-radius: 20px;
            display: inline-block;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        /* Tarjetas mejoradas */
        .tarjeta-bosque {
            background-color: #FFFFFF;
            border-radius: 25px;
            padding: 30px 20px;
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

        /* Tipografía de alto contraste dentro de las tarjetas */
        .text-dark-green { color: #064E3B !important; }
        .text-dark-blue { color: #1E3A8A !important; }
        .text-dark-red { color: #991B1B !important; }

        /* Botones accesibles */
        .btn-juego {
            font-weight: 800;
            text-transform: uppercase;
            border-radius: 50px;
            padding: 12px 20px;
            letter-spacing: 1px;
            transition: all 0.2s;
        }

        .btn-warning-custom { background-color: #F59E0B; color: #451A03; border: 2px solid #B45309; }
        .btn-warning-custom:hover { background-color: #D97706; color: #FFFFFF; }

        .btn-info-custom { background-color: #0284C7; color: #FFFFFF; border: 2px solid #0369A1; }
        .btn-info-custom:hover { background-color: #0369A1; color: #FFFFFF; }

        .btn-salir { background-color: #FFFFFF; color: #991B1B; border: 3px solid #991B1B; font-weight: bold; }
        .btn-salir:hover { background-color: #991B1B; color: #FFFFFF; }
    </style>
</head>
<body>

    <div class="content-wrapper">
        
        <!-- HEADER SEMÁNTICO Y ACCESIBLE -->
        <header class="header-accesible">
            <div class="container text-center py-4">
                <img src="../iconos/logo.png" alt="Logo de Aventura Botánica" style="max-width: 280px; height: auto;" class="mb-2">
                <h1 class="fs-3 mt-2 mb-0 text-white fw-bold">¡Bienvenido, <%= nombre %>!</h1>
            </div>
        </header>

        <!-- MAIN SEMÁNTICO -->
        <main class="container-aventura centro-absoluto text-center mt-4 mb-5"> 
            
            <div class="fondo-aventura w-100">
                <h2 class="titulo-bosque mb-5 fw-bold" style="font-size: 2.8rem;">¿Qué misterio quieres descubrir hoy?</h2>
                
                <div class="row g-4 justify-content-center w-100 mb-5">
                    <div class="col-md-4">
                        <div class="tarjeta-bosque">
                            <div style="font-size: 4.5rem;" aria-hidden="true">🍎</div>
                            <h3 class="text-dark-green fw-bold mt-3 h4">Súper Poderosas</h3>
                            <!-- aria-label provee contexto único para enlaces con el mismo texto -->
                            <a href="ver_planta.jsp?cat=1" class="btn btn-warning-custom btn-juego mt-3 w-75 shadow-sm" aria-label="Explorar plantas súper poderosas">¡EXPLORAR!</a>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="tarjeta-bosque">
                            <div style="font-size: 4.5rem;" aria-hidden="true">🌿</div>
                            <h3 class="text-dark-green fw-bold mt-3 h4">Mágicas que Curan</h3>
                            <a href="ver_planta.jsp?cat=2" class="btn btn-warning-custom btn-juego mt-3 w-75 shadow-sm" aria-label="Explorar plantas mágicas que curan">¡EXPLORAR!</a>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="tarjeta-bosque">
                            <div style="font-size: 4.5rem;" aria-hidden="true">🌸</div>
                            <h3 class="text-dark-green fw-bold mt-3 h4">Plantas de Colores</h3>
                            <a href="ver_planta.jsp?cat=3" class="btn btn-warning-custom btn-juego mt-3 w-75 shadow-sm" aria-label="Explorar plantas de colores">¡EXPLORAR!</a>
                        </div>
                    </div>
                </div>

                <div class="row w-100 justify-content-center g-4 mt-2">
                    <div class="col-md-5">
                        <div class="tarjeta-bosque" style="background-color: #FEF9C3; border-color: #F59E0B;">
                            <h3 class="text-dark-green fw-bold h4"><span aria-hidden="true">☀️</span> Energía Solar</h3>
                            <a href="fotosintesis.jsp" class="btn btn-info-custom btn-juego mt-2 w-75">FOTOSÍNTESIS</a>
                        </div>
                    </div>
                    <div class="col-md-5">
                        <div class="tarjeta-bosque" style="background-color: #DCFCE7; border-color: #166534;">
                            <h3 class="text-dark-green fw-bold h4"><span aria-hidden="true">🌻</span> Tu Huerto</h3>
                            <a href="huerto.jsp" class="btn btn-success btn-juego mt-2 w-75">IR A REGAR</a>
                        </div>
                    </div>
                    
                    <div class="col-md-5">
                        <div class="tarjeta-bosque" style="background-color: #DBEAFE; border-color: #1D4ED8;">
                            <h3 class="text-dark-blue fw-bold h4"><span aria-hidden="true">🧩</span> Arma la Planta</h3>
                            <a href="juego_partes.jsp" class="btn btn-primary btn-juego mt-2 w-75">¡ARMAR AHORA!</a>
                        </div>
                    </div>
                    <div class="col-md-5">
                        <div class="tarjeta-bosque" style="background-color: #FEE2E2; border-color: #B91C1C;">
                            <h3 class="text-dark-red fw-bold h4"><span aria-hidden="true">🔥</span> El Gran Desafío</h3>
                            <a href="juego.jsp" class="btn btn-danger btn-juego mt-2 w-75">¡JUGAR AHORA!</a>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="mt-5">
                <a href="../login.jsp" class="btn btn-salir rounded-pill px-5 py-2 shadow-sm" aria-label="Cerrar sesión y salir del bosque">Salir del Bosque</a>
            </div>
        </main>

    </div> 

    <!-- FOOTER SEMÁNTICO -->
    <footer class="main-footer text-center">
        <div class="container">
            <span class="fw-bold"><i class="bi bi-tree-fill" aria-hidden="true" style="color: #6EE7B7;"></i> Aventura Botánica &copy; 2026</span>
        </div>
    </footer>

    <!-- Panel de Accesibilidad -->
    <jsp:include page="../accesibilidad.jsp" />
</body>
</html>