<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Nuevo Explorador | Aventura Botánica</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        body { 
            background-image: url('iconos/fondo.png');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            background-attachment: fixed;
            min-height: 100vh; 
            display: flex; 
            align-items: center; 
            padding: 20px 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .bosque-card {
            background: rgba(255, 255, 255, 0.92);
            border: 4px solid #81C784; 
            border-radius: 30px;
            box-shadow: 0 15px 40px rgba(0,0,0,0.3);
            max-width: 550px;
            width: 100%;
            transition: all 0.3s ease;
        }
        .form-control, .form-select {
            border-radius: 50px;
            border: 2px solid #e0e0e0;
            padding: 10px 20px;
        }
        .form-control:focus, .form-select:focus {
            border-color: #81C784;
            box-shadow: 0 0 0 0.25rem rgba(129, 199, 132, 0.25);
        }
        .form-label { font-weight: bold; color: #555; margin-left: 10px; margin-bottom: 2px; font-size: 0.95rem;}
        
        .btn-registro {
            background-color: #81C784;
            border: none;
            color: white;
            font-weight: 900;
            border-radius: 50px;
            padding: 12px;
            transition: transform 0.2s;
        }
        .btn-registro:hover { transform: scale(1.05); background-color: #66BB6A; }
        
        #btn-daltonico { display: none !important; }
    </style>
</head>
<body>

<div class="container">
    <div class="bosque-card mx-auto p-4 p-md-5">
        <div class="text-center mb-4">
            <!-- LOGO INTEGRADO -->
            <img src="iconos/logo.png" alt="Logo del Bosque Mágico" style="max-width: 150px; height: auto;" class="mb-3">
            
            <h2 class="text-success fw-bold mt-2" aria-label="Únete a la Aventura">¡Únete a la Aventura!</h2>
            <p class="text-muted small" aria-label="Pídele ayuda a un adulto si lo necesitas">Pídele ayuda a un adulto si lo necesitas.</p>
        </div>
        
        <form action="procesar_registro.jsp" method="POST" class="needs-validation" novalidate>
            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label">Tu Nombre</label>
                    <input type="text" name="nombre" class="form-control" required placeholder="Ej: Leo" aria-label="Escribe tu nombre">
                    <div class="invalid-feedback ms-3 small">Falta tu nombre.</div>
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Tu Apellido</label>
                    <input type="text" name="apellido" class="form-control" required placeholder="Ej: Silva" aria-label="Escribe tu apellido">
                    <div class="invalid-feedback ms-3 small">Falta tu apellido.</div>
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label">Elige tu planta compañera</label>
                <select name="planta_favorita" class="form-select" required aria-label="Elige tu planta compañera">
                    <option value="" disabled selected>Selecciona una...</option>
                    <option value="girasol">🌻 Girasol Feliz</option>
                    <option value="manzano">🍎 Árbol de Manzanas</option>
                    <option value="helecho">🌿 Helecho Mágico</option>
                </select>
                <div class="invalid-feedback ms-3 small">Debes elegir una planta.</div>
            </div>

            <div class="mb-3">
                <label class="form-label">Correo (Para guardar tu partida)</label>
                <input type="email" name="correo" class="form-control" required placeholder="correo@ejemplo.com" aria-label="Escribe un correo electrónico válido">
                <div class="invalid-feedback ms-3 small">Escribe un correo válido.</div>
            </div>
            
            <div class="mb-4">
                <label class="form-label">Clave Secreta (Mínimo 8 caracteres)</label>
                <input type="password" name="clave" class="form-control" required minlength="8" placeholder="********" aria-label="Escribe una clave secreta de al menos 8 letras o números">
                <div class="invalid-feedback ms-3 small">La clave debe tener al menos 8 caracteres.</div>
                <div class="form-text text-muted small ms-3">¡No se la digas a nadie!</div>
            </div>
            
            <button type="submit" class="btn btn-registro w-100 shadow-sm" aria-label="Botón para completar el registro">¡ESTOY LISTO!</button>
        </form>
        
        <div class="text-center mt-4 pt-3 border-top">
            <a href="login.jsp" class="text-success text-decoration-none fw-bold" aria-label="Regresar a la pantalla para entrar con mi cuenta">⬅️ Ya tengo una cuenta, quiero entrar</a>
        </div>
    </div>
</div>

<jsp:include page="accesibilidad.jsp" />

<script>
    (function () {
        'use strict'
        var forms = document.querySelectorAll('.needs-validation')
        Array.prototype.slice.call(forms).forEach(function (form) {
            form.addEventListener('submit', function (event) {
                if (!form.checkValidity()) {
                    event.preventDefault()
                    event.stopPropagation()
                }
                form.classList.add('was-validated')
            }, false)
        })
    })()
</script>

</body>
</html>