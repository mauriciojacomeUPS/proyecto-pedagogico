<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.proyecto.datos.Conexion" %>
<%
    // 1. Validar que el usuario sea administrador
    Integer rol = (Integer) session.getAttribute("usuario_rol");
    if (rol == null || rol != 1) { response.sendRedirect("../login.jsp"); return; }

    // 2. Recibir los datos del botón
    String id_us = request.getParameter("id_us");
    String estado = request.getParameter("estado");

    try {
        Conexion cn = new Conexion();
        Connection con = cn.getConexion();
        
        // 3. Actualizar el estado en la tabla de usuarios
        PreparedStatement ps = con.prepareStatement("UPDATE tb_usuario SET id_est_us = ? WHERE id_us = ?");
        ps.setString(1, estado);
        ps.setString(2, id_us);
        ps.executeUpdate();
        ps.close();

        // 4. Registrar la acción en la bitácora
        int idAdmin = (Integer) session.getAttribute("usuario_id");
        String accion = (estado.equals("2")) ? "Bloqueó al usuario ID: " + id_us : "Activó al usuario ID: " + id_us;
        
        PreparedStatement psBit = con.prepareStatement("INSERT INTO tb_bitacora (id_us, accion_bit, fecha_bit) VALUES (?, ?, CURRENT_TIMESTAMP)");
        psBit.setInt(1, idAdmin);
        psBit.setString(2, accion);
        psBit.executeUpdate();
        psBit.close();

        con.close();
        response.sendRedirect("usuarios.jsp");
    } catch (Exception e) {
        System.out.println("Error en procesar_estado: " + e.getMessage());
        response.sendRedirect("usuarios.jsp?error=true");
    }
%>