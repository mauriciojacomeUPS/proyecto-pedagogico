package com.proyecto.datos;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {
    // Conexion a la base PostgreSQL del datacenter.
    private final String url = "jdbc:postgresql://172.17.42.121:5432/BD_bosque";
    private final String usuario = "postgres";
    private final String clave = "1234";

    public Connection getConexion() {
        Connection link = null;
        try {
            Class.forName("org.postgresql.Driver");
            link = DriverManager.getConnection(this.url, this.usuario, this.clave);
            System.out.println("Conexion establecida con exito a BD_bosque.");
        } catch (ClassNotFoundException | SQLException e) {
            System.err.println("Error critico al conectar a BD_bosque: " + e.getMessage());
        }
        return link;
    }
}
