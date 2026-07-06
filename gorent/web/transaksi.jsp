<%@page import="java.util.List"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="model.Transaksi"%>
<%@page import="model.Pembayaran"%>
<%@page import="model.User"%>
<%@page import="service.PembayaranService"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("index.jsp?error=Sesi telah berakhir!");
        return;
    }
    List<Transaksi> transaksis = (List<Transaksi>) request.getAttribute("transaksis");
    PembayaranService pembayaranService = new PembayaranService();
    DateTimeFormatter fmt = DateTimeFormatter.ofPattern("dd MMM yyyy");
    String success = request.getParameter("success");
    String error = request.getParameter("error");
    boolean isAdmin = user.isAdmin();
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>GoRent - Transaksi</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f0f2f5; }
        .navbar { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        .navbar-brand { color: white; font-size: 24px; font-weight: 700; text-decoration: none; }
        .navbar-brand span { color: #ffd700; }
        .navbar-right { display: flex; align-items: center; gap: 20px; }
        .user-info { color: white; font-weight: 600; }
        .btn-logout { padding: 8px 20px; background: rgba(255,255,255,0.2); color: white; border: 2px solid white; border-radius: 8px; cursor: pointer; font-weight: 600; }
        .btn-logout:hover { background: white; color: #667eea; }
        .container { max-width: 1100px; margin: 30px auto; padding: 0 20px; }
        .header-section h2 { color: #333; margin-bottom: 20px; }
        .alert { padding: 12px 18px; border-radius: 8px; margin-bottom: 20px; }
        .alert-success { background: #d4edda; color: #155724; }
        .alert-error { background: #f8d7da; color: #721c24; }
        .table-container { background: white; border-radius: 12px; padding: 20px; overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; }
        thead { background: #f8f9fa; }
        th { padding: 12px 15px; text-align: left; font-weight: 600; color: #555; border-bottom: 2px solid #e1e5ea; }
        td { padding: 12px 15px; border-bottom: 1px solid #e1e5ea; }
        .badge { padding: 4px 12px; border-radius: 20px; font-size: 12px; font-weight: 600; }
        .st-pending { background: #fff3cd; color: #856404; }
        .st-berlangsung { background: #cce5ff; color: #004085; }
        .st-selesai { background: #d4edda; color: #155724; }
        .pay-yes { background: #d4edda; color: #155724; }
        .pay-no { background: #f8d7da; color: #721c24; }
        .btn-sm { padding: 6px 14px; border-radius: 6px; text-decoration: none; font-size: 13px; font-weight: 600; color: white; }
        .btn-pay { background: #2ecc71; }
        .btn-done { background: #f39c12; }
        .btn-back { display: inline-block; margin-top: 20px; padding: 10px 25px; background: #667eea; color: white; text-decoration: none; border-radius: 8px; }
        .no-data { text-align: center; padding: 40px; color: #888; }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="dashboard.jsp" class="navbar-brand">Go<span>Rent</span></a>
        <div class="navbar-right">
            <span class="user-info">👋 Halo, <%= user.getNamaLengkap() %></span>
            <form action="Logout" method="POST" style="display:inline;">
                <button type="submit" class="btn-logout">Logout</button>
            </form>
        </div>
    </nav>

    <div class="container">
        <div class="header-section">
            <h2>📋 <%= isAdmin ? "Semua Transaksi" : "Transaksi Saya" %></h2>
        </div>

        <% if (success != null) { %><div class="alert alert-success"><%= success %></div><% } %>
        <% if (error != null) { %><div class="alert alert-error"><%= error %></div><% } %>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>No</th>
                        <% if (isAdmin) { %><th>Penyewa</th><% } %>
                        <th>Kendaraan</th>
                        <th>Mulai</th>
                        <th>Selesai</th>
                        <th>Total</th>
                        <th>Status</th>
                        <th>Pembayaran</th>
                        <th>Aksi</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        int no = 1;
                        if (transaksis != null) {
                            for (Transaksi t : transaksis) {
                                Pembayaran bayar = pembayaranService.findByTransaksi(t.getId());
                                boolean sudahBayar = bayar != null;
                                String st = t.getStatus();
                                String stClass = "PENDING".equals(st) ? "st-pending"
                                        : "BERLANGSUNG".equals(st) ? "st-berlangsung" : "st-selesai";
                    %>
                    <tr>
                        <td><%= no++ %></td>
                        <% if (isAdmin) { %><td><%= t.getPenyewa() != null ? t.getPenyewa().getNamaLengkap() : "-" %></td><% } %>
                        <td><%= t.getKendaraan() != null ? t.getKendaraan().getNama() : "-" %></td>
                        <td><%= t.getTanggalMulai().format(fmt) %></td>
                        <td><%= t.getTanggalSelesai().format(fmt) %></td>
                        <td>Rp <%= String.format("%,d", t.getTotalHarga().intValue()) %></td>
                        <td><span class="badge <%= stClass %>"><%= st %></span></td>
                        <td>
                            <% if (sudahBayar) { %>
                                <span class="badge pay-yes"><%= bayar.getStatus() %> (<%= bayar.getMetodePembayaran() %>)</span>
                            <% } else { %>
                                <span class="badge pay-no">BELUM BAYAR</span>
                            <% } %>
                        </td>
                        <td>
                            <% if (!sudahBayar && !isAdmin) { %>
                                <a href="pembayaran?transaksiId=<%= t.getId() %>" class="btn-sm btn-pay">Bayar</a>
                            <% } else if (isAdmin && "BERLANGSUNG".equals(st)) { %>
                                <a href="transaksi?action=selesai&id=<%= t.getId() %>" class="btn-sm btn-done"
                                   onclick="return confirm('Tandai sewa ini selesai? Kendaraan akan tersedia kembali.')">Selesaikan</a>
                            <% } else { %>
                                <span style="color:#aaa;">-</span>
                            <% } %>
                        </td>
                    </tr>
                    <%
                            }
                        }
                        if (transaksis == null || transaksis.isEmpty()) {
                    %>
                    <tr><td colspan="<%= isAdmin ? 9 : 8 %>" class="no-data">Belum ada transaksi</td></tr>
                    <% } %>
                </tbody>
            </table>
            <a href="dashboard.jsp" class="btn-back">← Kembali ke Dashboard</a>
        </div>
    </div>
</body>
</html>
