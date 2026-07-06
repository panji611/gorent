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

public class Pembayaran {
    private Long id;
    private Transaksi transaksi;
    private String metodePembayaran;
    private String status;
    private String buktiPembayaran;
    private LocalDateTime waktuPembayaran;
    private LocalDateTime waktuKonfirmasi;
    
    public static final String STATUS_MENUNGGU = "MENUNGGU";
    public static final String STATUS_BERHASIL = "BERHASIL";
    
    public Pembayaran() {
        this.status = STATUS_MENUNGGU;
        this.waktuPembayaran = LocalDateTime.now();
    }
    
    public Pembayaran(Transaksi transaksi, String metodePembayaran) {
        this();
        this.transaksi = transaksi;
        this.metodePembayaran = metodePembayaran;
    }
    
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public Transaksi getTransaksi() { return transaksi; }
    public void setTransaksi(Transaksi transaksi) { this.transaksi = transaksi; }
    public String getMetodePembayaran() { return metodePembayaran; }
    public void setMetodePembayaran(String metodePembayaran) { 
        this.metodePembayaran = metodePembayaran; 
    }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public String getBuktiPembayaran() { return buktiPembayaran; }
    public void setBuktiPembayaran(String buktiPembayaran) { 
        this.buktiPembayaran = buktiPembayaran; 
    }
    public LocalDateTime getWaktuPembayaran() { return waktuPembayaran; }
    public void setWaktuPembayaran(LocalDateTime waktuPembayaran) { 
        this.waktuPembayaran = waktuPembayaran; 
    }
    public LocalDateTime getWaktuKonfirmasi() { return waktuKonfirmasi; }
    public void setWaktuKonfirmasi(LocalDateTime waktuKonfirmasi) { 
        this.waktuKonfirmasi = waktuKonfirmasi; 
    }
    public void setBerhasil() {
        this.status = STATUS_BERHASIL;
        this.waktuKonfirmasi = LocalDateTime.now();
    }
}
