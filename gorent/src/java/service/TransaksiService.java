/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

/**
 *
 * @author Panji
 */
import java.time.LocalDateTime;
import java.util.List;
import model.Transaksi;
import model.User;
import model.Kendaraan;
import dao.TransaksiDAO;
import dao.KendaraanDAO;

public class TransaksiService {
    
    private TransaksiDAO transaksiDAO = new TransaksiDAO();
    private KendaraanDAO kendaraanDAO = new KendaraanDAO();
    
    public Transaksi createTransaksi(User penyewa, Long kendaraanId, 
                                     LocalDateTime mulai, LocalDateTime selesai) {
        Kendaraan kendaraan = kendaraanDAO.findById(kendaraanId);
        if (kendaraan == null || !kendaraan.getTersedia()) return null;
        
        Transaksi t = new Transaksi(penyewa, kendaraan, mulai, selesai);
        boolean success = transaksiDAO.create(t);
        if (success) {
            kendaraan.setTersedia(false);
            kendaraanDAO.update(kendaraan);
            return t;
        }
        return null;
    }
    
    public List<Transaksi> getAllTransaksi() {
        return transaksiDAO.getAll();
    }

    public List<Transaksi> getTransaksiByPenyewa(User penyewa) {
        return transaksiDAO.findByPenyewa(penyewa.getId());
    }
    
    public Transaksi findById(Long id) {
        return transaksiDAO.findById(id);
    }
    
    public boolean updateStatus(Long id, String status) {
        Transaksi t = transaksiDAO.findById(id);
        if (t == null) return false;
        
        boolean success = transaksiDAO.updateStatus(id, status);
        if (success && status.equals(Transaksi.STATUS_SELESAI)) {
            Kendaraan k = t.getKendaraan();
            k.setTersedia(true);
            kendaraanDAO.update(k);
        }
        return success;
    }
    
    public int getTotalTransaksi() {
        return transaksiDAO.getAll().size();
    }
    
    public int getTransaksiPending() {
        int count = 0;
        for (Transaksi t : transaksiDAO.getAll()) {
            if (t.getStatus().equals(Transaksi.STATUS_PENDING)) count++;
        }
        return count;
    }
}