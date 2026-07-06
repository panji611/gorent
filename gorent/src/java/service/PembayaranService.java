/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

/**
 *
 * @author Panji
 */
import java.util.List;
import model.Pembayaran;
import model.Transaksi;
import dao.PembayaranDAO;

public class PembayaranService {

    private PembayaranDAO pembayaranDAO = new PembayaranDAO();

    public boolean createPembayaran(Pembayaran p) {
        return pembayaranDAO.create(p);
    }

    /**
     * Pembayaran dummy: langsung dianggap BERHASIL tanpa proses bayar nyata.
     * Dipakai untuk testing fitur penyewaan.
     */
    public boolean prosesPembayaranDummy(Transaksi transaksi, String metode) {
        Pembayaran p = new Pembayaran(transaksi, metode);
        p.setBerhasil();
        return pembayaranDAO.create(p);
    }
    
    public List<Pembayaran> getAllPembayaran() {
        return pembayaranDAO.getAll();
    }
    
    public Pembayaran findByTransaksi(Long transaksiId) {
        return pembayaranDAO.findByTransaksi(transaksiId);
    }
    
    public boolean konfirmasiPembayaran(Long id) {
        return pembayaranDAO.konfirmasi(id);
    }
    
    public int getTotalPembayaran() {
        return pembayaranDAO.getAll().size();
    }
}
