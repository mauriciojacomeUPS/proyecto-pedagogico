<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.proyecto.datos.Conexion" %>
<%
    // 1. Validar sesión admin
    Integer rol = (Integer) session.getAttribute("usuario_rol");
    if (rol == null || rol != 1) { response.sendRedirect("../login.jsp"); return; }

    // 2. Recibir datos del formulario (incluyendo apellido)
    String id_us = request.getParameter("id_us");
    String nombre = request.getParameter("nombre");
    String apellido = request.getParameter("apellido"); 
    String correo = request.getParameter("correo");
    String cedula = request.getParameter("cedula");
    String clave = request.getParameter("clave"); 

    try {
        Conexion cn = new Conexion();
        Connection con = cn.getConexion();
        String sql = "";
        
        if (id_us == null || id_us.isEmpty()) {
            // INSERTAR NUEVO
            sql = "INSERT INTO tb_usuario (nombre_us, apellido_us, correo_us, cedula_us, clave_us, id_per, id_est_us) VALUES (?, ?, ?, ?, ?, 2, 1)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, nombre);
            ps.setString(2, apellido);
            ps.setString(3, correo);
            ps.setString(4, cedula);
            ps.setString(5, clave);
            ps.executeUpdate();
            ps.close();
        } else {
            // ACTUALIZAR EXISTENTE
            sql = "UPDATE tb_usuario SET nombre_us=?, apellido_us=?, correo_us=?, cedula_us=? " + 
                  (!clave.isEmpty() ? ", clave_us=? " : "") + "WHERE id_us=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, nombre);
            ps.setString(2, apellido);
            ps.setString(3, correo);
            ps.setString(4, cedula);
            
            if (!clave.isEmpty()) {
                ps.setString(5, clave);
                ps.setInt(6, Integer.parseInt(id_us));
            } else {
                ps.setInt(5, Integer.parseInt(id_us));
            }
            ps.executeUpdate();
            ps.close();
        }

        // 3. Registrar en bitácora
        int idAdmin = (Integer) session.getAttribute("usuario_id");
        
        // Texto más detallado para la bitácora
        String accion = "";
        if (id_us == null || id_us.isEmpty()) {
            accion = "Creó al nuevo explorador: " + nombre + " " + apellido;
        } else {
            accion = "Actualizó datos del explorador: " + nombre + " " + apellido + " (ID: " + id_us + ")";
        }
        
        PreparedStatement psBit = con.prepareStatement("INSERT INTO tb_bitacora (id_us, accion_bit, fecha_bit) VALUES (?, ?, CURRENT_TIMESTAMP)");
        psBit.setInt(1, idAdmin);
        psBit.setString(2, accion);
        psBit.executeUpdate();
        psBit.close();
        
        con.close();
        response.sendRedirect("panel.jsp?mensaje=exito");
    } catch (Exception e) {
        response.sendRedirect("panel.jsp?mensaje=error");
    }
%>