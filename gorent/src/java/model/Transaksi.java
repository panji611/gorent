/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author Panji
 */
import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;

public class Transaksi {
    private Long id;
    private User penyewa;
    private Kendaraan kendaraan;
    private LocalDateTime tanggalMulai;
    private LocalDateTime tanggalSelesai;
    private Double totalHarga;
    private String status;
    private LocalDateTime waktuTransaksi;
    
    public static final String STATUS_PENDING = "PENDING";
    public static final String STATUS_BERLANGSUNG = "BERLANGSUNG";
    public static final String STATUS_SELESAI = "SELESAI";
    
    public Transaksi() {
        this.waktuTransaksi = LocalDateTime.now();
        this.status = STATUS_PENDING;
    }
    
    public Transaksi(User penyewa, Kendaraan kendaraan, 
                     LocalDateTime tanggalMulai, LocalDateTime tanggalSelesai) {
        this();
        this.penyewa = penyewa;
        this.kendaraan = kendaraan;
        this.tanggalMulai = tanggalMulai;
        this.tanggalSelesai = tanggalSelesai;
        this.totalHarga = hitungTotalHarga();
    }
    
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public User getPenyewa() { return penyewa; }
    public void setPenyewa(User penyewa) { this.penyewa = penyewa; }
    public Kendaraan getKendaraan() { return kendaraan; }
    public void setKendaraan(Kendaraan kendaraan) { this.kendaraan = kendaraan; }
    public LocalDateTime getTanggalMulai() { return tanggalMulai; }
    public void setTanggalMulai(LocalDateTime tanggalMulai) { 
        this.tanggalMulai = tanggalMulai; 
    }
    public LocalDateTime getTanggalSelesai() { return tanggalSelesai; }
    public void setTanggalSelesai(LocalDateTime tanggalSelesai) { 
        this.tanggalSelesai = tanggalSelesai; 
    }
    public Double getTotalHarga() { return totalHarga; }
    public void setTotalHarga(Double totalHarga) { this.totalHarga = totalHarga; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public LocalDateTime getWaktuTransaksi() { return waktuTransaksi; }
    public void setWaktuTransaksi(LocalDateTime waktuTransaksi) { 
        this.waktuTransaksi = waktuTransaksi; 
    }
    
    public Double hitungTotalHarga() {
        if (tanggalMulai == null || tanggalSelesai == null || kendaraan == null) {
            return 0.0;
        }
        long hari = ChronoUnit.DAYS.between(tanggalMulai, tanggalSelesai);
        if (hari <= 0) hari = 1;
        return kendaraan.hitungHarga((int) hari);
    }
}
