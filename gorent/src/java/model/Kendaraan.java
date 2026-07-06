/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author Panji
 */
public abstract class Kendaraan {
    private Long id;
    private String nama;
    private String tipe;
    private String platNomor;
    private Double hargaPerHari;
    private Boolean tersedia = true;
    
    public Kendaraan() {}
    
    public Kendaraan(String nama, String tipe, String platNomor, Double hargaPerHari) {
        this.nama = nama;
        this.tipe = tipe;
        this.platNomor = platNomor;
        this.hargaPerHari = hargaPerHari;
        this.tersedia = true;
    }
    
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getNama() { return nama; }
    public void setNama(String nama) { this.nama = nama; }
    public String getTipe() { return tipe; }
    public void setTipe(String tipe) { this.tipe = tipe; }
    public String getPlatNomor() { return platNomor; }
    public void setPlatNomor(String platNomor) { this.platNomor = platNomor; }
    public Double getHargaPerHari() { return hargaPerHari; }
    public void setHargaPerHari(Double hargaPerHari) { this.hargaPerHari = hargaPerHari; }
    public Boolean getTersedia() { return tersedia; }
    public void setTersedia(Boolean tersedia) { this.tersedia = tersedia; }
    
    public abstract void toggleKetersediaan();
    public abstract Double hitungHarga(int hari);
}