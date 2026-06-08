<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.proyecto.datos.Conexion" %>
<%
    // VALIDACIÓN DE SEGURIDAD
    Integer rol = (Integer) session.getAttribute("usuario_rol");
    if (rol == null || rol != 1) { 
        response.sendRedirect("../login.jsp"); 
        return; 
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Bitácora de Seguridad | Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        body { background-color: #f0f2f5; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .admin-header { background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%); color: white; padding: 40px 0 60px 0; border-bottom: 5px solid #ffca28; }
        .admin-card { background: white; border-radius: 15px; padding: 30px; box-shadow: 0 10px 30px rgba(0,0,0,0.08); margin-top: -50px; }
        .table-custom th { background-color: #343a40; color: white; text-transform: uppercase; font-size: 0.85rem; letter-spacing: 1px; }
    </style>
</head>
<body>

    <header class="admin-header text-center">
        <h1 class="fw-bold"><i class="bi bi-journal-check text-warning"></i> Registro de Bitácora</h1>
        <p class="lead text-light opacity-75">Historial de accesos y movimientos de seguridad</p>
    </header>

    <div class="container mb-5">
        <div class="admin-card mx-auto">
            <div class="d-flex justify-content-between align-items-center mb-4 border-bottom pb-3">
                <h3 class="text-secondary fw-bold m-0"><i class="bi bi-clock-history text-primary me-2"></i>Movimientos Recientes</h3>
                <a href="panel.jsp" class="btn btn-outline-secondary shadow-sm rounded-pill px-4 fw-bold"><i class="bi bi-arrow-left"></i> Volver al Panel</a>
            </div>
            
            <div class="table-responsive">
                <table class="table table-hover table-custom align-middle text-center border">
                    <thead>
                        <tr>
                            <th>Usuario</th>
                            <th class="text-start">Acción Realizada</th>
                            <th>Fecha y Hora</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        try {
                            Conexion cn = new Conexion();
                            Connection con = cn.getConexion();
                            // Hacemos JOIN entre bitacora y usuario para traer el nombre
                            String sql = "SELECT b.*, u.nombre_us, u.apellido_us FROM tb_bitacora b " +
                                         "JOIN tb_usuario u ON b.id_us = u.id_us " +
                                         "ORDER BY b.fecha_bit DESC";
                            ResultSet rs = con.createStatement().executeQuery(sql);
                            
                            while(rs.next()){
                    %>
                        <tr>
                            <td class="fw-bold text-muted">
                                <i class="bi bi-person-fill"></i> <%= rs.getString("nombre_us") %> <%= rs.getString("apellido_us") %>
                            </td>
                            <td class="text-start fw-semibold text-secondary">
                                <i class="bi bi-caret-right-fill text-primary"></i> <%= rs.getString("accion_bit") %>
                            </td>
                            <td class="text-muted"><i class="bi bi-calendar-event me-1"></i> <%= rs.getTimestamp("fecha_bit") %></td>
                        </tr>
                    <% 
                            } 
                            rs.close();
                            con.close();
                        } catch (Exception e) {
                            out.println("<tr><td colspan='3' class='text-danger fw-bold'>Error: " + e.getMessage() + "</td></tr>");
                        }
                    %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <jsp:include page="../accesibilidad.jsp" />
</body>
</html>