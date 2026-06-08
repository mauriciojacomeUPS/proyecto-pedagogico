<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Entrar al Bosque</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        body { 
            /* Imagen de fondo local */
            background-image: url('iconos/fondo.png');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            background-attachment: fixed;
            min-height: 100vh; 
            display: flex; 
            align-items: center; 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
        }
        
        /* Tarjeta con efecto semitransparente */
        .bosque-card {
            background: rgba(255, 255, 255, 0.90);
            border: 4px solid #FFCA28;
            border-radius: 30px;
            box-shadow: 0 15px 40px rgba(0,0,0,0.3);
            max-width: 400px;
            width: 100%;
            transition: all 0.3s ease;
        }
        
        .form-control { border-radius: 50px; border: 2px solid #e0e0e0; padding: 12px 20px; }
        .form-control:focus { border-color: #81C784; box-shadow: 0 0 0 0.25rem rgba(129, 199, 132, 0.25); }
        
        .btn-entrar {
            background-color: #FFCA28; border: none; color: #333;
            font-weight: 900; border-radius: 50px; padding: 12px; transition: transform 0.2s;
        }
        .btn-entrar:hover { transform: scale(1.05); background-color: #FFB300; }
        
        .titulo-hola { color: #2E7D32; font-weight: 900; font-size: 2rem; }

        /* === TRUCO CSS: Ocultar el botón de daltonismo solo en el Login === */
        #btn-daltonico {
            display: none !important;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="bosque-card mx-auto p-5 text-center">
        <!-- Logo en el Login -->
<div class="mb-3">
    <img src="iconos/logo.png" alt="Logo del Bosque Mágico" style="max-width: 150px; height: auto;">
</div>
        <h2 class="titulo-hola mb-4" aria-label="Hola explorador">¡Hola explorador!</h2>
        
        <%
            String error = request.getParameter("error");
            if (error != null) {
                if (error.equals("credenciales")) {
        %>
                    <div class="alert alert-danger shadow-sm fw-bold rounded-4 mb-4" role="alert">
                        <i class="bi bi-x-circle-fill"></i> Correo o clave incorrectos.
                    </div>
        <%
                } else if (error.equals("bloqueado")) {
        %>
                    <div class="alert alert-warning shadow-sm fw-bold rounded-4 mb-4" role="alert">
                        <i class="bi bi-exclamation-triangle-fill"></i> El guardabosques ha bloqueado tu paso.
                    </div>
        <%
                }
            }
        %>
        <form action="procesar_login.jsp" method="POST">
            <div class="mb-3 text-start">
                <input type="email" name="correo" class="form-control" placeholder="Correo electrónico" aria-label="Ingresa tu correo electrónico" required>
            </div>
            <div class="mb-4 text-start">
                <input type="password" name="clave" class="form-control" placeholder="Clave secreta" aria-label="Ingresa tu clave secreta" required>
            </div>
            
            <button type="submit" class="btn btn-entrar w-100 shadow-sm" aria-label="Botón para entrar al sistema">ENTRAR</button>
        </form>
        
        <div class="mt-4 pt-3 border-top">
            <p class="text-muted mb-2 small">¿Aún no eres parte del bosque?</p>
            <a href="registro.jsp" class="btn btn-outline-success rounded-pill fw-bold w-100" aria-label="Botón para crear una cuenta nueva">¡Crear mi cuenta! 🌿</a>
        </div>
    </div>
</div>

<jsp:include page="accesibilidad.jsp" />

</body>
</html>