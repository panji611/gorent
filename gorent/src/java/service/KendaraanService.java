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
import model.Kendaraan;
import dao.KendaraanDAO;

public class KendaraanService {
    
    private KendaraanDAO kendaraanDAO = new KendaraanDAO();
    
    public List<Kendaraan> getAllKendaraan() {
        return kendaraanDAO.getAll();
    }
    
    public Kendaraan findById(Long id) {
        return kendaraanDAO.findById(id);
    }
    
    public boolean addKendaraan(Kendaraan k) {
        return kendaraanDAO.add(k);
    }
    
    public boolean updateKendaraan(Kendaraan k) {
        return kendaraanDAO.update(k);
    }
    
    public boolean deleteKendaraan(Long id) {
        return kendaraanDAO.delete(id);
    }
    
    public boolean toggleKetersediaan(Long id) {
        return kendaraanDAO.toggleKetersediaan(id);
    }
    
    public int getTotalKendaraan() {
        return kendaraanDAO.getAll().size();
    }
    
    public int getTotalTersedia() {
        int count = 0;
        for (Kendaraan k : kendaraanDAO.getAll()) {
            if (k.getTersedia()) count++;
        }
        return count;
    }
}