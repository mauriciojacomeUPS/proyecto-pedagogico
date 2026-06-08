<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.proyecto.datos.Conexion" %>
<%
    String correo = request.getParameter("correo");
    String clave = request.getParameter("clave");

    // 1. BLINDAJE: Limpiamos cualquier espacio en blanco accidental
    if (correo != null) correo = correo.trim();
    if (clave != null) clave = clave.trim();

    // 2. DEPILACIÓN: Esto imprimirá en la consola de Eclipse lo que realmente está llegando
    System.out.println("=== INTENTO DE LOGIN ===");
    System.out.println("Correo recibido: [" + correo + "]");
    System.out.println("Clave recibida: [" + clave + "]");

    Conexion cn = new Conexion();
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        con = cn.getConexion();
        
        // 3. Consulta a la base de datos
        String sql = "SELECT id_us, nombre_us, id_per, id_est_us FROM tb_usuario WHERE correo_us = ? AND clave_us = ?";
        ps = con.prepareStatement(sql);
        ps.setString(1, correo);
        ps.setString(2, clave);
        rs = ps.executeQuery();

        if (rs.next()) {
            System.out.println("✅ ¡Usuario encontrado en la BD!");
            int estado = rs.getInt("id_est_us");

            if (estado == 2) {
                response.sendRedirect("login.jsp?error=bloqueado");
            } else {
                int idUs = rs.getInt("id_us");
                String nombreUs = rs.getString("nombre_us");
                int idPer = rs.getInt("id_per");

                session.setAttribute("usuario_id", idUs);
                session.setAttribute("usuario_nombre", nombreUs);
                session.setAttribute("usuario_rol", idPer);

                // Escribir en la bitácora
                String sqlBitacora = "INSERT INTO tb_bitacora (id_us, accion_bit, fecha_bit) VALUES (?, 'Inició sesión en el bosque', CURRENT_TIMESTAMP)";
                PreparedStatement psBit = con.prepareStatement(sqlBitacora);
                psBit.setInt(1, idUs);
                psBit.executeUpdate();
                psBit.close();

                // 4. REDIRECCIÓN SEGÚN ROL
                if (idPer == 1) {
                    System.out.println("➡️ Redirigiendo a panel de ADMIN");
                    response.sendRedirect("perfil_admin/panel.jsp");
                } else {
                    System.out.println("➡️ Redirigiendo a aventura de ESTUDIANTE");
                    // OJO AQUÍ: Asegúrate de que tu carpeta se llame exactamente "perfil_estudiante"
                    response.sendRedirect("perfil_estudiante/aventura.jsp");
                }
            }
        } else {
            System.out.println("❌ Error: No hubo coincidencia. Las credenciales no son idénticas a la BD.");
            response.sendRedirect("login.jsp?error=credenciales");
        }
    } catch (Exception e) {
        System.out.println("⚠️ ERROR SQL: " + e.getMessage());
        out.println("<h3>Error: " + e.getMessage() + "</h3>");
    } finally {
        if(rs != null) try { rs.close(); } catch(SQLException e) {}
        if(ps != null) try { ps.close(); } catch(SQLException e) {}
        if(con != null) try { con.close(); } catch(SQLException e) {}
    }
%>