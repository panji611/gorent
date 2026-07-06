/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package servlet;

/**
 *
 * @author Panji
 */
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.Mobil;
import model.Motor;
import service.KendaraanService;

@WebServlet(name = "KendaraanServlet", urlPatterns = {"/kendaraan"})
public class KendaraanServlet extends HttpServlet {
    
    private KendaraanService kendaraanService = new KendaraanService();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("edit".equals(action)) {
            Long id = Long.parseLong(request.getParameter("id"));
            request.setAttribute("kendaraan", kendaraanService.findById(id));
            request.getRequestDispatcher("kendaraan-form.jsp").forward(request, response);
            
        } else if ("delete".equals(action)) {
            Long id = Long.parseLong(request.getParameter("id"));
            kendaraanService.deleteKendaraan(id);
            response.sendRedirect("kendaraan");
            
        } else if ("toggle".equals(action)) {
            Long id = Long.parseLong(request.getParameter("id"));
            kendaraanService.toggleKetersediaan(id);
            response.sendRedirect("kendaraan");
            
        } else {
            request.setAttribute("kendaraans", kendaraanService.getAllKendaraan());
            request.getRequestDispatcher("kendaraan.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        String tipe = request.getParameter("tipe");
        String nama = request.getParameter("nama");
        String platNomor = request.getParameter("platNomor");
        Double hargaPerHari = Double.parseDouble(request.getParameter("hargaPerHari"));
        Boolean tersedia = "true".equals(request.getParameter("tersedia"));
        
        if ("Mobil".equals(tipe)) {
            Mobil mobil = new Mobil();
            mobil.setNama(nama);
            mobil.setPlatNomor(platNomor);
            mobil.setHargaPerHari(hargaPerHari);
            mobil.setTersedia(tersedia);
            mobil.setTransmisi(request.getParameter("transmisi"));
            mobil.setKapasitasPenumpang(Integer.parseInt(request.getParameter("kapasitasPenumpang")));
            mobil.setKategori(request.getParameter("kategori"));
            mobil.setJenisBahanBakar(request.getParameter("jenisBahanBakar"));
            
            if (idParam != null && !idParam.isEmpty()) {
                mobil.setId(Long.parseLong(idParam));
                kendaraanService.updateKendaraan(mobil);
            } else {
                kendaraanService.addKendaraan(mobil);
            }
            
        } else if ("Motor".equals(tipe)) {
            Motor motor = new Motor();
            motor.setNama(nama);
            motor.setPlatNomor(platNomor);
            motor.setHargaPerHari(hargaPerHari);
            motor.setTersedia(tersedia);
            motor.setJenisMotor(request.getParameter("jenisMotor"));
            motor.setKapasitasMesin(Integer.parseInt(request.getParameter("kapasitasMesin")));
            motor.setJenisBahanBakar(request.getParameter("jenisBahanBakar"));
            
            if (idParam != null && !idParam.isEmpty()) {
                motor.setId(Long.parseLong(idParam));
                kendaraanService.updateKendaraan(motor);
            } else {
                kendaraanService.addKendaraan(motor);
            }
        }
        
        response.sendRedirect("kendaraan");
    }
}
