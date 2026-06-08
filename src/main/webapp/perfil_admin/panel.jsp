<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.proyecto.datos.Conexion" %>
<%
    // 1. VALIDACIÓN DE SEGURIDAD
    Integer rol = (Integer) session.getAttribute("usuario_rol");
    if (rol == null || rol != 1) { 
        response.sendRedirect("../login.jsp"); 
        return; 
    }

    // 2. Lógica de Bloqueo/Activación con Bitácora
    if (request.getParameter("id_us") != null && request.getParameter("estado") != null) {
        try {
            Conexion cn = new Conexion();
            Connection con = cn.getConexion();
            int nuevoEstado = Integer.parseInt(request.getParameter("estado"));
            int idObjetivo = Integer.parseInt(request.getParameter("id_us"));
            int idAdmin = (Integer) session.getAttribute("usuario_id");

            PreparedStatement ps = con.prepareStatement("UPDATE tb_usuario SET id_est_us = ? WHERE id_us = ?");
            ps.setInt(1, nuevoEstado);
            ps.setInt(2, idObjetivo);
            ps.executeUpdate();
            ps.close();

            String accion = (nuevoEstado == 2) ? "Bloqueó al usuario ID: " + idObjetivo : "Activó al usuario ID: " + idObjetivo;
            PreparedStatement psBit = con.prepareStatement("INSERT INTO tb_bitacora (id_us, accion_bit, fecha_bit) VALUES (?, ?, CURRENT_TIMESTAMP)");
            psBit.setInt(1, idAdmin);
            psBit.setString(2, accion);
            psBit.executeUpdate();
            psBit.close();
            con.close();
            response.sendRedirect("panel.jsp");
            return;
        } catch (Exception e) { System.out.println("Error: " + e.getMessage()); }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panel de Administración | Aventura Botánica</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;800&display=swap" rel="stylesheet">
    
    <style>
        /* Paleta de alto contraste y diseño moderno */
        :root {
            --bg-body: #F4F7F6;
            --text-main: #0F172A;
            --primary-dark: #1E3A8A;
            --primary-light: #2563EB;
            --success-dark: #166534;
            --danger-dark: #991B1B;
            --info-dark: #075985;
            --white: #FFFFFF;
        }

        body { 
            background-color: var(--bg-body); 
            font-family: 'Inter', sans-serif; 
            color: var(--text-main);
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        /* Header tipo Dashboard */
        .admin-header { 
            background: linear-gradient(135deg, var(--primary-dark) 0%, var(--primary-light) 100%); 
            color: var(--white); 
            padding: 50px 20px 80px 20px; 
            border-bottom: 5px solid #F59E0B; 
        }

        .admin-card { 
            background: var(--white); 
            border-radius: 20px; 
            padding: 35px; 
            box-shadow: 0 10px 40px rgba(0,0,0,0.08); 
            margin-top: -60px; 
            border: 1px solid rgba(0,0,0,0.05);
        }

        /* Botones personalizados para aprobar WAVE (Contraste) */
        .btn-custom {
            border-radius: 12px;
            font-weight: 600;
            transition: all 0.2s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-custom:hover { transform: translateY(-2px); }

        .btn-nuevo { background-color: var(--success-dark); color: var(--white); border: none; }
        .btn-nuevo:hover { background-color: #14532D; color: var(--white); }

        .btn-editar { background-color: var(--info-dark); color: var(--white); border: none; }
        .btn-editar:hover { background-color: #0c4a6e; color: var(--white); }

        .btn-estado-bloquear { background-color: var(--white); color: var(--danger-dark); border: 2px solid var(--danger-dark); }
        .btn-estado-bloquear:hover { background-color: var(--danger-dark); color: var(--white); }

        .btn-estado-activar { background-color: var(--success-dark); color: var(--white); border: none; }
        .btn-estado-activar:hover { background-color: #14532D; color: var(--white); }

        /* Estilos de Tabla */
        .table-custom th { 
            background-color: #F8FAFC; 
            color: #334155; 
            text-transform: uppercase; 
            font-size: 0.8rem; 
            letter-spacing: 1px; 
            border-bottom: 2px solid #E2E8F0;
        }
        
        .table-custom td { vertical-align: middle; }
        .badge-estado { font-size: 0.85rem; padding: 8px 15px; border-radius: 20px; font-weight: 600; }
        .bg-estado-activo { background-color: #DCFCE7; color: var(--success-dark); border: 1px solid #BBF7D0; }
        .bg-estado-bloqueado { background-color: #FEE2E2; color: var(--danger-dark); border: 1px solid #FECACA; }
    </style>
</head>
<body>

    <header class="admin-header text-center">
        <h1 class="fw-bold fs-2"><i class="bi bi-shield-lock-fill text-warning" aria-hidden="true"></i> Centro de Control Maestro</h1>
        <p class="lead opacity-75 mb-0">Gestión de Exploradores y Seguridad del Sistema</p>
    </header>

    <main class="container mb-5 flex-grow-1">
        <div class="admin-card mx-auto">
            
            <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 border-bottom pb-3 gap-3">
                <h2 class="text-secondary fw-bold m-0 fs-4"><i class="bi bi-people-fill text-primary me-2" aria-hidden="true"></i>Lista de Estudiantes</h2>
                <div class="d-flex flex-wrap gap-2">
                    <button class="btn btn-custom btn-nuevo shadow-sm px-3" data-bs-toggle="modal" data-bs-target="#modalUsuario" onclick="limpiarForm()">
                        <i class="bi bi-person-plus-fill" aria-hidden="true"></i> Nuevo
                    </button>
                    <a href="bitacora.jsp" class="btn btn-custom btn-primary shadow-sm px-3 text-white"><i class="bi bi-journal-text" aria-hidden="true"></i> Bitácora</a>
                    <a href="../perfil_estudiante/aventura.jsp" class="btn btn-custom btn-info text-white shadow-sm px-3"><i class="bi bi-house-door-fill" aria-hidden="true"></i> Ver Sitio</a>
                    <a href="../login.jsp" class="btn btn-custom btn-outline-danger shadow-sm px-3"><i class="bi bi-box-arrow-right" aria-hidden="true"></i> Salir</a>
                </div>
            </div>

            <form action="panel.jsp" method="GET" class="mb-4">
                <div class="input-group shadow-sm">
                    <label for="inputBusqueda" class="visually-hidden">Buscar usuario por nombre o apellido</label>
                    <span class="input-group-text bg-white border-end-0"><i class="bi bi-search text-primary" aria-hidden="true"></i></span>
                    <input type="text" id="inputBusqueda" name="q" class="form-control border-start-0 py-2" placeholder="Buscar por nombre o apellido..." 
                           value="<%= request.getParameter("q") != null ? request.getParameter("q") : "" %>">
                    <button class="btn btn-primary fw-bold px-4" type="submit">Buscar</button>
                    <% if(request.getParameter("q") != null && !request.getParameter("q").trim().isEmpty()) { %>
                        <a href="panel.jsp" class="btn btn-outline-secondary fw-bold px-4">Limpiar</a>
                    <% } %>
                </div>
            </form>
            
            <div class="table-responsive">
                <table class="table table-hover table-custom align-middle text-center">
                    <caption class="visually-hidden">Lista de usuarios registrados en el sistema</caption>
                    <thead>
                        <tr>
                            <th scope="col">ID</th>
                            <th scope="col" class="text-start">Nombre Completo</th>
                            <th scope="col">Estado Actual</th>
                            <th scope="col">Gestión de Acceso</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        try {
                            Conexion cn = new Conexion();
                            Connection con = cn.getConexion();
                            
                            String busqueda = request.getParameter("q");
                            String consultaSql = "SELECT * FROM tb_usuario WHERE id_per=2";
                            boolean tieneBusqueda = (busqueda != null && !busqueda.trim().isEmpty());
                            
                            if (tieneBusqueda) {
                                consultaSql += " AND (LOWER(nombre_us) LIKE LOWER(?) OR LOWER(apellido_us) LIKE LOWER(?))";
                            }
                            consultaSql += " ORDER BY id_us ASC";
                            
                            PreparedStatement pstmt = con.prepareStatement(consultaSql);
                            
                            if (tieneBusqueda) {
                                String parametroLike = "%" + busqueda.trim() + "%";
                                pstmt.setString(1, parametroLike);
                                pstmt.setString(2, parametroLike);
                            }
                            
                            ResultSet rs = pstmt.executeQuery();
                            
                            boolean hayRegistros = false;
                            while(rs.next()){
                                hayRegistros = true;
                                int idEstado = rs.getInt("id_est_us");
                    %>
                        <tr>
                            <td class="fw-bold text-muted">#<%= rs.getInt("id_us") %></td>
                            <td class="text-start fw-bold" style="color: var(--primary-dark);">
                                <i class="bi bi-person-circle text-secondary me-2" aria-hidden="true"></i><%= rs.getString("nombre_us") %> <%= rs.getString("apellido_us") %>
                            </td>
                            <td>
                                <span class="badge <%= idEstado == 1 ? "bg-estado-activo" : "bg-estado-bloqueado" %> badge-estado shadow-sm">
                                    <i class="bi <%= idEstado == 1 ? "bi-check-circle-fill" : "bi-x-circle-fill" %> me-1" aria-hidden="true"></i> 
                                    <%= idEstado == 1 ? "ACTIVO" : "BLOQUEADO" %>
                                </span>
                            </td>
                            <td>
                                <button type="button" class="btn btn-custom btn-editar btn-sm mb-1 px-3" 
                                    onclick="editarUsuario(<%= rs.getInt("id_us") %>, '<%= rs.getString("nombre_us") %>', '<%= rs.getString("apellido_us") %>', '<%= rs.getString("correo_us") %>', '<%= rs.getString("cedula_us") %>')"
                                    aria-label="Editar datos de <%= rs.getString("nombre_us") %>">
                                    <i class="bi bi-pencil-square" aria-hidden="true"></i> Editar
                                </button>
                                <a href="panel.jsp?id_us=<%= rs.getInt("id_us") %>&estado=<%= idEstado == 1 ? 2 : 1 %>" 
                                   class="btn btn-custom btn-sm mb-1 px-3 <%= idEstado == 1 ? "btn-estado-bloquear" : "btn-estado-activar" %>"
                                   aria-label="<%= idEstado == 1 ? "Bloquear" : "Activar" %> acceso a <%= rs.getString("nombre_us") %>">
                                    <i class="bi <%= idEstado == 1 ? "bi-lock-fill" : "bi-unlock-fill" %>" aria-hidden="true"></i> <%= idEstado == 1 ? "Bloquear" : "Activar" %>
                                </a>
                            </td>
                        </tr>
                    <% 
                            } 
                            if (!hayRegistros) {
                                out.println("<tr><td colspan='4' class='py-4 text-muted'>No se encontraron exploradores con ese criterio de búsqueda.</td></tr>");
                            }
                            rs.close(); 
                            pstmt.close();
                            con.close(); 
                        } catch (Exception e) { 
                            out.println("<tr><td colspan='4'>Error en base de datos. Verifique la conexión.</td></tr>"); 
                        } 
                    %>
                    </tbody>
                </table>
            </div>
        </div>
    </main>

    <div class="modal fade" id="modalUsuario" tabindex="-1" aria-labelledby="modalTitulo" aria-hidden="true">
        <div class="modal-dialog">
            <form action="procesar_usuario.jsp" method="POST" class="modal-content">
                <div class="modal-header bg-light">
                    <h2 class="modal-title h5 fw-bold" id="modalTitulo">Gestión de Explorador</h2>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="id_us" id="id_us">
                    
                    <div class="mb-3 text-start">
                        <label for="nombre" class="form-label fw-semibold">Nombre del estudiante <span class="text-danger">*</span></label>
                        <input type="text" name="nombre" id="nombre" class="form-control" placeholder="Ej. Juan" required>
                    </div>
                    
                    <div class="mb-3 text-start">
                        <label for="apellido" class="form-label fw-semibold">Apellido <span class="text-danger">*</span></label>
                        <input type="text" name="apellido" id="apellido" class="form-control" placeholder="Ej. Pérez" required>
                    </div>
                    
                    <div class="mb-3 text-start">
                        <label for="correo" class="form-label fw-semibold">Correo electrónico <span class="text-danger">*</span></label>
                        <input type="email" name="correo" id="correo" class="form-control" placeholder="correo@ejemplo.com" required>
                    </div>
                    
                    <div class="mb-3 text-start">
                        <label for="cedula" class="form-label fw-semibold">Cédula (Opcional)</label>
                        <input type="text" name="cedula" id="cedula" class="form-control" placeholder="10 dígitos">
                    </div>
                    
                    <div class="mb-3 text-start">
                        <label for="clave" class="form-label fw-semibold">Nueva contraseña (Opcional al editar)</label>
                        <input type="password" name="clave" id="clave" class="form-control" placeholder="Escriba aquí la clave">
                    </div>
                </div>
                <div class="modal-footer bg-light">
                    <button type="button" class="btn btn-outline-secondary fw-bold" data-bs-dismiss="modal">Cancelar</button>
                    <button type="submit" class="btn btn-primary fw-bold px-4">Guardar Datos</button>
                </div>
            </form>
        </div>
    </div>

    <jsp:include page="../accesibilidad.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function limpiarForm() { 
            document.getElementById('id_us').value = ''; 
            document.getElementById('nombre').value = ''; 
            document.getElementById('apellido').value = ''; 
            document.getElementById('correo').value = ''; 
            document.getElementById('cedula').value = ''; 
            document.getElementById('clave').required = true; // La clave es obligatoria al crear uno nuevo
        }
        function editarUsuario(id, nombre, apellido, correo, cedula) {
            document.getElementById('id_us').value = id;
            document.getElementById('nombre').value = nombre;
            document.getElementById('apellido').value = apellido;
            document.getElementById('correo').value = correo;
            document.getElementById('cedula').value = (cedula === 'null') ? '' : cedula;
            document.getElementById('clave').required = false; // La clave no es obligatoria al editar
            new bootstrap.Modal(document.getElementById('modalUsuario')).show();
        }
        window.onload = function() {
            const urlParams = new URLSearchParams(window.location.search);
            if (urlParams.has('mensaje')) {
                const modal = bootstrap.Modal.getInstance(document.getElementById('modalUsuario'));
                if (modal) modal.hide();
                window.history.replaceState({}, document.title, window.location.pathname);
            }
        };
    </script>
</body>
</html>