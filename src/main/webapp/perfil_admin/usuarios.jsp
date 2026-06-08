<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.proyecto.datos.Conexion" %>
<%
    Integer rol = (Integer) session.getAttribute("usuario_rol");
    if (rol == null || rol != 1) { response.sendRedirect("../login.jsp"); return; }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Usuarios | Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        .admin-header { background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%); color: white; padding: 40px 0 60px 0; border-bottom: 5px solid #ffca28; }
        .admin-card { background: white; border-radius: 15px; padding: 30px; box-shadow: 0 10px 30px rgba(0,0,0,0.08); margin-top: -50px; }
        .table-custom th { background-color: #343a40; color: white; text-transform: uppercase; font-size: 0.85rem; }
    </style>
</head>
<body class="bg-light">

    <header class="admin-header text-center">
        <h1 class="fw-bold"><i class="bi bi-shield-lock-fill text-warning"></i> Centro de Control de Exploradores</h1>
    </header>

    <div class="container mb-5">
        <div class="admin-card">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h3 class="text-secondary fw-bold"><i class="bi bi-people-fill me-2"></i>Directorio y Gestión</h3>
                <button class="btn btn-success rounded-pill px-4" data-bs-toggle="modal" data-bs-target="#userModal" onclick="limpiarForm()">
                    <i class="bi bi-plus-circle"></i> Nuevo Explorador
                </button>
            </div>

            <table class="table table-hover table-custom text-center align-middle">
                <thead>
                    <tr><th>ID</th><th>Nombre</th><th>Estado</th><th>Acciones</th></tr>
                </thead>
                <tbody>
                    <% 
                        Conexion cn = new Conexion();
                        Connection con = cn.getConexion();
                        ResultSet rs = con.createStatement().executeQuery("SELECT * FROM tb_usuario WHERE id_per=2 ORDER BY id_us ASC");
                        while(rs.next()){
                            int idUs = rs.getInt("id_us");
                            int estado = rs.getInt("id_est_us");
                    %>
                    <tr>
                        <td>#<%= idUs %></td>
                        <td class="text-start"><%= rs.getString("nombre_us") %></td>
                        <td>
                            <span class="badge <%= estado == 1 ? "bg-success" : "bg-danger" %>">
                                <%= estado == 1 ? "ACTIVO" : "BLOQUEADO" %>
                            </span>
                        </td>
                        <td>
                            <button class="btn btn-sm btn-primary" onclick="editar(<%=idUs%>, '<%=rs.getString("nombre_us")%>', '<%=rs.getString("correo_us")%>', '<%=rs.getString("cedula_us")%>')">
                                <i class="bi bi-pencil"></i>
                            </button>
                            <a href="procesar_estado.jsp?id_us=<%=idUs%>&estado=<%= estado == 1 ? 2 : 1 %>" 
                               class="btn btn-sm <%= estado == 1 ? "btn-warning" : "btn-success" %>">
                               <i class="bi <%= estado == 1 ? "bi-lock" : "bi-unlock" %>"></i>
                            </a>
                        </td>
                    </tr>
                    <% } con.close(); %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- MODAL DE GESTIÓN -->
    <div class="modal fade" id="userModal" tabindex="-1">
        <div class="modal-dialog">
            <form action="procesar_usuario.jsp" method="POST" class="modal-content">
                <div class="modal-header"><h5 class="modal-title">Gestionar Explorador</h5></div>
                <div class="modal-body">
                    <input type="hidden" name="id_us" id="id_us">
                    <input type="text" name="nombre" id="nombre" class="form-control mb-3" placeholder="Nombre completo" required>
                    <input type="email" name="correo" id="correo" class="form-control mb-3" placeholder="Correo electrónico" required>
                    <input type="text" name="cedula" id="cedula" class="form-control mb-3" placeholder="Cédula">
                    <input type="password" name="clave" class="form-control" placeholder="Nueva contraseña (opcional)">
                </div>
                <div class="modal-footer">
                    <button type="submit" class="btn btn-primary">Guardar Cambios</button>
                </div>
            </form>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function limpiarForm() {
            document.getElementById('id_us').value = '';
            document.getElementById('nombre').value = '';
            document.getElementById('correo').value = '';
            document.getElementById('cedula').value = '';
        }
        function editar(id, nombre, correo, cedula) {
            document.getElementById('id_us').value = id;
            document.getElementById('nombre').value = nombre;
            document.getElementById('correo').value = correo;
            document.getElementById('cedula').value = (cedula === 'null') ? '' : cedula;
            new bootstrap.Modal(document.getElementById('userModal')).show();
        }
    </script>
</body>
</html>