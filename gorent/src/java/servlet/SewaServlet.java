/*
 * Servlet untuk fitur penyewaan kendaraan oleh penyewa.
 */
package servlet;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.Kendaraan;
import model.Transaksi;
import model.User;
import service.KendaraanService;
import service.TransaksiService;

@WebServlet(name = "SewaServlet", urlPatterns = {"/sewa"})
public class SewaServlet extends HttpServlet {

    private KendaraanService kendaraanService = new KendaraanService();
    private TransaksiService transaksiService = new TransaksiService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("form".equals(action)) {
            // Tampilkan form penyewaan untuk satu kendaraan
            Long id = Long.parseLong(request.getParameter("id"));
            Kendaraan kendaraan = kendaraanService.findById(id);
            if (kendaraan == null || !kendaraan.getTersedia()) {
                response.sendRedirect("sewa?error=Kendaraan tidak tersedia");
                return;
            }
            request.setAttribute("kendaraan", kendaraan);
            request.getRequestDispatcher("sewa-form.jsp").forward(request, response);

        } else {
            // Daftar kendaraan yang tersedia untuk disewa
            List<Kendaraan> tersedia = new ArrayList<>();
            for (Kendaraan k : kendaraanService.getAllKendaraan()) {
                if (Boolean.TRUE.equals(k.getTersedia())) {
                    tersedia.add(k);
                }
            }
            request.setAttribute("kendaraans", tersedia);
            request.getRequestDispatcher("sewa.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;
        if (user == null) {
            response.sendRedirect("index.jsp?error=Sesi telah berakhir, silakan login kembali");
            return;
        }

        try {
            Long kendaraanId = Long.parseLong(request.getParameter("kendaraanId"));
            LocalDateTime mulai = LocalDate.parse(request.getParameter("tanggalMulai")).atStartOfDay();
            LocalDateTime selesai = LocalDate.parse(request.getParameter("tanggalSelesai")).atStartOfDay();

            if (selesai.isBefore(mulai)) {
                response.sendRedirect("sewa?action=form&id=" + kendaraanId
                        + "&error=Tanggal selesai tidak boleh sebelum tanggal mulai");
                return;
            }

            Transaksi t = transaksiService.createTransaksi(user, kendaraanId, mulai, selesai);
            if (t != null) {
                // Lanjut ke halaman pembayaran (dummy)
                response.sendRedirect("pembayaran?transaksiId=" + t.getId());
            } else {
                response.sendRedirect("sewa?error=Gagal membuat transaksi, kendaraan mungkin sudah disewa");
            }
        } catch (NumberFormatException | java.time.format.DateTimeParseException e) {
            response.sendRedirect("sewa?error=Data penyewaan tidak valid");
        }
    }
}
