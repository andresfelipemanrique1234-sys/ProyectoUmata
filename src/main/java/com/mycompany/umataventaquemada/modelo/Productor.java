package com.mycompany.umataventaquemada.modelo;

/**
 * Clase modelo (POJO) que representa un productor agropecuario
 * registrado en la UMATA del municipio de Ventaquemada, Boyacá.
 * Programa ADSO · SENA Centro CIMM Boyacá · 2026
 */
public class Productor {

    // ── Atributos (corresponden a las columnas de la tabla productores) ─────
    private int     id;
    private String  nombres;
    private String  apellidos;
    private String  cedula;
    private String  vereda;
    private String  telefono;
    private String  correo;
    private String  productoPrincipal;
    private double  hectareas;
    private boolean tieneRiego;
    private String  observaciones;
    private String  fechaRegistro;

    // ── Constructor vacío (requerido por el patrón DAO) ────────────────────
    public Productor() {}

    // ── Constructor completo (sin id ni fecha, para INSERT) ────────────────
    public Productor(String nombres, String apellidos, String cedula,
                     String vereda, String telefono, String correo,
                     String productoPrincipal, double hectareas,
                     boolean tieneRiego, String observaciones) {
        this.nombres           = nombres;
        this.apellidos         = apellidos;
        this.cedula            = cedula;
        this.vereda            = vereda;
        this.telefono          = telefono;
        this.correo            = correo;
        this.productoPrincipal = productoPrincipal;
        this.hectareas         = hectareas;
        this.tieneRiego        = tieneRiego;
        this.observaciones     = observaciones;
    }

    // ── Getters y Setters ──────────────────────────────────────────────────

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNombres() {
        return nombres;
    }

    public void setNombres(String nombres) {
        this.nombres = nombres;
    }

    public String getApellidos() {
        return apellidos;
    }

    public void setApellidos(String apellidos) {
        this.apellidos = apellidos;
    }

    public String getCedula() {
        return cedula;
    }

    public void setCedula(String cedula) {
        this.cedula = cedula;
    }

    public String getVereda() {
        return vereda;
    }

    public void setVereda(String vereda) {
        this.vereda = vereda;
    }

    public String getTelefono() {
        return telefono;
    }

    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }

    public String getCorreo() {
        return correo;
    }

    public void setCorreo(String correo) {
        this.correo = correo;
    }

    public String getProductoPrincipal() {
        return productoPrincipal;
    }

    public void setProductoPrincipal(String productoPrincipal) {
        this.productoPrincipal = productoPrincipal;
    }

    public double getHectareas() {
        return hectareas;
    }

    public void setHectareas(double hectareas) {
        this.hectareas = hectareas;
    }

    public boolean isTieneRiego() {
        return tieneRiego;
    }

    public void setTieneRiego(boolean tieneRiego) {
        this.tieneRiego = tieneRiego;
    }

    public String getObservaciones() {
        return observaciones;
    }

    public void setObservaciones(String observaciones) {
        this.observaciones = observaciones;
    }

    public String getFechaRegistro() {
        return fechaRegistro;
    }

    public void setFechaRegistro(String fechaRegistro) {
        this.fechaRegistro = fechaRegistro;
    }

    // ── toString (útil para depuración) ───────────────────────────────────
    @Override
    public String toString() {
        return "Productor{"
                + "id=" + id
                + ", nombres='" + nombres + '\''
                + ", apellidos='" + apellidos + '\''
                + ", cedula='" + cedula + '\''
                + ", vereda='" + vereda + '\''
                + ", producto='" + productoPrincipal + '\''
                + ", hectareas=" + hectareas
                + ", tieneRiego=" + tieneRiego
                + '}';
    }
}