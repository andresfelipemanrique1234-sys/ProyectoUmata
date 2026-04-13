package com.mycompany.umataventaquemada.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Clase utilitaria para gestionar la conexión JDBC con MySQL (XAMPP).
 * Programa ADSO · SENA Centro CIMM Boyacá · 2026
 */
public class ConexionDB {

    // ── Parámetros de conexión ──────────────────────────────────────────────
    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";
    private static final String HOST   = "localhost";
    private static final String PUERTO = "3306";
    private static final String BD     = "umata_ventaquemada";
    private static final String USUARIO = "root";
    private static final String CLAVE   = "";          // XAMPP: vacía por defecto

    // URL JDBC con parámetros de codificación y zona horaria
    private static final String URL =
            "jdbc:mysql://" + HOST + ":" + PUERTO + "/" + BD
            + "?useSSL=false"
            + "&useUnicode=true"
            + "&characterEncoding=UTF-8"
            + "&serverTimezone=America/Bogota"
            + "&allowPublicKeyRetrieval=true";

    public static ConexionDB getInstancia() {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

    // ── Constructor privado: clase de utilidad, no se instancia ────────────
    private ConexionDB() {}

    // ── Método principal: retorna una conexión activa ──────────────────────
    /**
     * Carga el driver JDBC y devuelve una conexión abierta a MySQL.
     * El llamador es responsable de cerrarla (usar try-with-resources).
     *
     * @return Connection activa con la base de datos umata_ventaquemada
     * @throws SQLException si no se puede establecer la conexión
     */
    public static Connection obtenerConexion() throws SQLException {
        try {
            Class.forName(DRIVER);
        } catch (ClassNotFoundException e) {
            throw new SQLException(
                "Driver MySQL no encontrado. Verifica que mysql-connector-java.jar "
                + "esté en WEB-INF/lib/", e);
        }
        return DriverManager.getConnection(URL, USUARIO, CLAVE);
    }

    // ── Método de prueba (ejecutar como Java Application para verificar) ───
    public static void main(String[] args) {
        System.out.println("Probando conexión a MySQL (XAMPP)...");
        try (Connection con = obtenerConexion()) {
            if (con != null && !con.isClosed()) {
                System.out.println("✔ Conexión exitosa a: " + BD);
                System.out.println("  URL : " + URL);
                System.out.println("  User: " + USUARIO);
            }
        } catch (SQLException e) {
            System.err.println("✘ Error de conexión: " + e.getMessage());
            System.err.println("  Verifica que XAMPP/MySQL esté corriendo.");
        }
    }
}