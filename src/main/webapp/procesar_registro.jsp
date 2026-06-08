<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.proyecto.datos.Conexion" %>
<%
    // 1. Recibimos TODOS los datos del formulario de registro
    String nombre = request.getParameter("nombre");
    String apellido = request.getParameter("apellido");
    String planta = request.getParameter("planta_favorita");
    String correo = request.getParameter("correo");
    String clave = request.getParameter("clave");

    // 2. TRUCO DE SEGURIDAD: Limpiamos espacios en blanco al inicio y al final
    // Esto evita que un niño ponga "juan@correo.com " (con un espacio al final) y luego no pueda entrar.
    if (correo != null) correo = correo.trim();
    if (clave != null) clave = clave.trim();

    Conexion cn = new Conexion();
    Connection con = null;
    PreparedStatement ps = null;

    try {
        con = cn.getConexion();
        
        // 3. Preparamos la consulta incluyendo el apellido y la planta
        // id_est_us = 1 (Activo), id_per = 2 (Estudiante)
        String sql = "INSERT INTO tb_usuario (nombre_us, apellido_us, correo_us, clave_us, planta_favorita, id_est_us, id_per) VALUES (?, ?, ?, ?, ?, 1, 2)";
        ps = con.prepareStatement(sql);
        
        ps.setString(1, nombre);
        ps.setString(2, apellido);
        ps.setString(3, correo);
        ps.setString(4, clave);
        ps.setString(5, planta);
        
        // 4. Ejecutamos la orden
        int filasAfectadas = ps.executeUpdate();
        
        if (filasAfectadas > 0) {
            // ¡Éxito! Lo mandamos a la pantalla bonita de confirmación
            response.sendRedirect("respuesta.jsp");
        } else {
            out.println("<h3 class='text-danger'>Error: No se guardó nada en la base de datos.</h3>");
        }

    } catch (Exception e) {
        // Si hay un error de SQL (como que el correo ya existe), lo mostramos en grande para que lo veas
        out.println("<div style='background-color:#ffdddd; padding:20px; border:2px solid red; font-family:sans-serif;'>");
        out.println("<h2 style='color:red;'>⚠️ Error en la Base de Datos</h2>");
        out.println("<p><strong>Detalle:</strong> " + e.getMessage() + "</p>");
        out.println("<a href='registro.jsp'>Volver al registro</a>");
        out.println("</div>");
    } finally {
        if(ps != null) try { ps.close(); } catch(SQLException e) {}
        if(con != null) try { con.close(); } catch(SQLException e) {}
    }
%>