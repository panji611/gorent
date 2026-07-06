/*
 * Servlet daftar transaksi. Penyewa melihat transaksinya sendiri,
 * admin melihat semua transaksi dan bisa menyelesaikan sewa.
 */
package servlet;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.Transaksi;
import model.User;
import service.TransaksiService;

@WebServlet(name = "TransaksiServlet", urlPatterns = {"/transaksi"})
public class TransaksiServlet extends HttpServlet {

    private TransaksiService transaksiService = new TransaksiService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;
        if (user == null) {
            response.sendRedirect("index.jsp?error=Sesi telah berakhir, silakan login kembali");
            return;
        }

        String action = request.getParameter("action");

        // Admin: tandai sewa selesai (kendaraan kembali tersedia)
        if ("selesai".equals(action) && user.isAdmin()) {
            Long id = Long.parseLong(request.getParameter("id"));
            transaksiService.updateStatus(id, Transaksi.STATUS_SELESAI);
            response.sendRedirect("transaksi?success=Transaksi ditandai selesai");
            return;
        }

        List<Transaksi> transaksis = user.isAdmin()
                ? transaksiService.getAllTransaksi()
                : transaksiService.getTransaksiByPenyewa(user);

        request.setAttribute("transaksis", transaksis);
        request.getRequestDispatcher("transaksi.jsp").forward(request, response);
    }
}
