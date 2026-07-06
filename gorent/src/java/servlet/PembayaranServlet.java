/*
 * Servlet pembayaran (dummy) untuk transaksi penyewaan.
 */
package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.Pembayaran;
import model.Transaksi;
import service.PembayaranService;
import service.TransaksiService;

@WebServlet(name = "PembayaranServlet", urlPatterns = {"/pembayaran"})
public class PembayaranServlet extends HttpServlet {

    private TransaksiService transaksiService = new TransaksiService();
    private PembayaranService pembayaranService = new PembayaranService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Long transaksiId = Long.parseLong(request.getParameter("transaksiId"));
        Transaksi transaksi = transaksiService.findById(transaksiId);
        if (transaksi == null) {
            response.sendRedirect("transaksi?error=Transaksi tidak ditemukan");
            return;
        }
        Pembayaran pembayaran = pembayaranService.findByTransaksi(transaksiId);

        request.setAttribute("transaksi", transaksi);
        request.setAttribute("pembayaran", pembayaran);
        request.getRequestDispatcher("pembayaran.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Long transaksiId = Long.parseLong(request.getParameter("transaksiId"));
        String metode = request.getParameter("metodePembayaran");

        Transaksi transaksi = transaksiService.findById(transaksiId);
        if (transaksi == null) {
            response.sendRedirect("transaksi?error=Transaksi tidak ditemukan");
            return;
        }

        // Cegah pembayaran ganda
        if (pembayaranService.findByTransaksi(transaksiId) != null) {
            response.sendRedirect("transaksi?error=Transaksi ini sudah dibayar");
            return;
        }

        boolean ok = pembayaranService.prosesPembayaranDummy(transaksi, metode);
        if (ok) {
            // Pembayaran berhasil -> sewa berjalan
            transaksiService.updateStatus(transaksiId, Transaksi.STATUS_BERLANGSUNG);
            response.sendRedirect("transaksi?success=Pembayaran berhasil! Selamat menikmati sewa Anda.");
        } else {
            response.sendRedirect("pembayaran?transaksiId=" + transaksiId + "&error=Pembayaran gagal");
        }
    }
}
