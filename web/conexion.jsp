<%-- 
    Document   : conexion
    Created on : 16 sept 2025, 19:00:08
    Author     : keite
--%>
package modelo;

import java.sql.*;

public class Conexion {
    private static final String URL = "jdbc:mysql://localhost:3306/umg";
    private static final String USER = "root";
    private static final String PASS = "tu_contraseña";

    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(URL, USER, PASS);
        } catch(Exception e) {
            e.printStackTrace();
        }
        return con;
    }
}
