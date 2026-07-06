/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author Panji
 */
public class Mobil extends Kendaraan {
    private String transmisi;
    private int kapasitasPenumpang;
    private String jenisBahanBakar;
    private String kategori;
    
    public Mobil() {
        super();
        this.setTipe("Mobil");
    }
    
    public Mobil(String nama, String platNomor, Double hargaPerHari,
                 String transmisi, int kapasitasPenumpang, 
                 String jenisBahanBakar, String kategori) {
        super(nama, "Mobil", platNomor, hargaPerHari);
        this.transmisi = transmisi;
        this.kapasitasPenumpang = kapasitasPenumpang;
        this.jenisBahanBakar = jenisBahanBakar;
        this.kategori = kategori;
    }
    
    public String getTransmisi() { return transmisi; }
    public void setTransmisi(String transmisi) { this.transmisi = transmisi; }
    public int getKapasitasPenumpang() { return kapasitasPenumpang; }
    public void setKapasitasPenumpang(int kapasitasPenumpang) { 
        this.kapasitasPenumpang = kapasitasPenumpang; 
    }
    public String getJenisBahanBakar() { return jenisBahanBakar; }
    public void setJenisBahanBakar(String jenisBahanBakar) { 
        this.jenisBahanBakar = jenisBahanBakar; 
    }
    public String getKategori() { return kategori; }
    public void setKategori(String kategori) { this.kategori = kategori; }
    
    @Override
    public void toggleKetersediaan() {
        this.setTersedia(!this.getTersedia());
    }
    
    @Override
    public Double hitungHarga(int hari) {
        double total = this.getHargaPerHari() * hari;
        if (hari > 5) total = total * 0.9;
        return total;
    }
}
