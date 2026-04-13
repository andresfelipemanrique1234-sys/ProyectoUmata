package com.mycompany.umataventaquemada.dao;

import com.mycompany.umataventaquemada.modelo.Productor;
import com.mycompany.umataventaquemada.util.ConexionDB;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * Clase DAO (Data Access Object) para gestionar las operaciones
 * CRUD de la tabla productores en la base de datos.
 * Programa ADSO · SENA Centro CIMM Boyacá · 2026
 */
public class ProductorDAO {

    // ── Mapear fila del ResultSet a objeto Productor ───────────────────────
    private Productor mapearFila(ResultSet rs) throws SQLException {
        Productor p = new Productor();
        p.setId(rs.getInt("id"));
        p.setNombres(rs.getString("nombres"));
        p.setApellidos(rs.getString("apellidos"));
        p.setCedula(rs.getString("cedula"));
        p.setVereda(rs.getString("vereda"));
        p.setTelefono(rs.getString("telefono"));
        p.setCorreo(rs.getString("correo"));
        p.setProductoPrincipal(rs.getString("producto_principal"));
        p.setHectareas(rs.getDouble("hectareas"));
        p.setTieneRiego(rs.getBoolean("tiene_riego"));
        p.setObservaciones(rs.getString("observaciones"));
        p.setFechaRegistro(rs.getString("fecha_registro"));
        return p;
    }

    // ── 1. INSERTAR ────────────────────────────────────────────────────────
    /**
     * Registra un nuevo productor en la base de datos.
     * @param p objeto Productor con los datos a insertar
     * @return true si se insertó correctamente
     */
    public boolean insertar(Productor p) {
        String sql = "INSERT INTO productores "
                + "(nombres, apellidos, cedula, vereda, telefono, correo, "
                + "producto_principal, hectareas, tiene_riego, observaciones) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = ConexionDB.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1,  p.getNombres());
            ps.setString(2,  p.getApellidos());
            ps.setString(3,  p.getCedula());
            ps.setString(4,  p.getVereda());
            ps.setString(5,  p.getTelefono());
            ps.setString(6,  p.getCorreo());
            ps.setString(7,  p.getProductoPrincipal());
            ps.setDouble(8,  p.getHectareas());
            ps.setBoolean(9, p.isTieneRiego());
            ps.setString(10, p.getObservaciones());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al insertar productor: " + e.getMessage());
            return false;
        }
    }

    // ── 2. LISTAR TODOS ────────────────────────────────────────────────────
    /**
     * Retorna la lista completa de productores registrados.
     * @return List<Productor> con todos los registros
     */
    public List<Productor> listarTodos() {
        List<Productor> lista = new ArrayList<>();
        String sql = "SELECT * FROM productores ORDER BY apellidos, nombres";

        try (Connection con = ConexionDB.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                lista.add(mapearFila(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error al listar productores: " + e.getMessage());
        }
        return lista;
    }

    // ── 3. BUSCAR POR CÉDULA ───────────────────────────────────────────────
    /**
     * Busca un productor por su número de cédula.
     * @param cedula número de cédula a buscar
     * @return Productor encontrado o null si no existe
     */
    public Productor buscarPorCedula(String cedula) {
        String sql = "SELECT * FROM productores WHERE cedula = ?";

        try (Connection con = ConexionDB.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, cedula);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapearFila(rs);
                }
            }

        } catch (SQLException e) {
            System.err.println("Error al buscar por cédula: " + e.getMessage());
        }
        return null;
    }

    // ── 4. BUSCAR POR NOMBRE ───────────────────────────────────────────────
    /**
     * Busca productores cuyo nombre o apellido contenga el texto indicado.
     * @param nombre texto a buscar (búsqueda parcial)
     * @return List<Productor> con los resultados encontrados
     */
    public List<Productor> buscarPorNombre(String nombre) {
        List<Productor> lista = new ArrayList<>();
        String sql = "SELECT * FROM productores "
                + "WHERE nombres LIKE ? OR apellidos LIKE ? "
                + "ORDER BY apellidos, nombres";

        try (Connection con = ConexionDB.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            String filtro = "%" + nombre + "%";
            ps.setString(1, filtro);
            ps.setString(2, filtro);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapearFila(rs));
                }
            }

        } catch (SQLException e) {
            System.err.println("Error al buscar por nombre: " + e.getMessage());
        }
        return lista;
    }

    // ── 5. ACTUALIZAR ──────────────────────────────────────────────────────
    /**
     * Actualiza los datos de un productor existente.
     * @param p objeto Productor con los datos actualizados (debe tener id)
     * @return true si se actualizó correctamente
     */
    public boolean actualizar(Productor p) {
        String sql = "UPDATE productores SET "
                + "nombres = ?, apellidos = ?, cedula = ?, vereda = ?, "
                + "telefono = ?, correo = ?, producto_principal = ?, "
                + "hectareas = ?, tiene_riego = ?, observaciones = ? "
                + "WHERE id = ?";

        try (Connection con = ConexionDB.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1,  p.getNombres());
            ps.setString(2,  p.getApellidos());
            ps.setString(3,  p.getCedula());
            ps.setString(4,  p.getVereda());
            ps.setString(5,  p.getTelefono());
            ps.setString(6,  p.getCorreo());
            ps.setString(7,  p.getProductoPrincipal());
            ps.setDouble(8,  p.getHectareas());
            ps.setBoolean(9, p.isTieneRiego());
            ps.setString(10, p.getObservaciones());
            ps.setInt(11,    p.getId());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al actualizar productor: " + e.getMessage());
            return false;
        }
    }

    // ── 6. ELIMINAR ────────────────────────────────────────────────────────
    /**
     * Elimina un productor de la base de datos por su id.
     * @param id identificador del productor a eliminar
     * @return true si se eliminó correctamente
     */
    public boolean eliminar(int id) {
        String sql = "DELETE FROM productores WHERE id = ?";

        try (Connection con = ConexionDB.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al eliminar productor: " + e.getMessage());
            return false;
        }
    }
}