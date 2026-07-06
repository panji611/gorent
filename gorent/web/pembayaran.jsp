<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="model.Transaksi"%>
<%@page import="model.Pembayaran"%>
<%@page import="model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("index.jsp?error=Sesi telah berakhir!");
        return;
    }
    Transaksi t = (Transaksi) request.getAttribute("transaksi");
    if (t == null) {
        response.sendRedirect("transaksi");
        return;
    }
    Pembayaran bayar = (Pembayaran) request.getAttribute("pembayaran");
    DateTimeFormatter fmt = DateTimeFormatter.ofPattern("dd MMM yyyy");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>GoRent - Pembayaran</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f0f2f5; }
        .navbar { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        .navbar-brand { color: white; font-size: 24px; font-weight: 700; text-decoration: none; }
        .navbar-brand span { color: #ffd700; }
        .user-info { color: white; font-weight: 600; }
        .container { max-width: 560px; margin: 40px auto; padding: 0 20px; }
        .card { background: white; border-radius: 15px; padding: 30px; }
        .card h2 { color: #333; margin-bottom: 5px; }
        .summary { background: #f8f9fa; border-radius: 10px; padding: 18px; margin: 20px 0; }
        .summary .row { display: flex; justify-content: space-between; padding: 6px 0; color: #555; }
        .summary .row .v { font-weight: 600; color: #333; }
        .summary .total { border-top: 2px dashed #ddd; margin-top: 8px; padding-top: 12px; font-size: 18px; }
        .summary .total .v { color: #2ecc71; }
        .alert { padding: 12px 18px; border-radius: 8px; margin-bottom: 20px; }
        .alert-error { background: #f8d7da; color: #721c24; }
        .alert-info { background: #d4edda; color: #155724; }
        .note { background: #fff3cd; color: #856404; padding: 10px 14px; border-radius: 8px; font-size: 13px; margin-bottom: 18px; }
        .form-group { margin-bottom: 18px; }
        .form-group label { display: block; margin-bottom: 6px; color: #555; font-weight: 600; }
        .form-group select { width: 100%; padding: 12px; border: 2px solid #e1e5ea; border-radius: 8px; font-size: 15px; }
        .btn { width: 100%; padding: 13px; border: none; border-radius: 8px; font-size: 16px; font-weight: 600; cursor: pointer; }
        .btn-primary { background: #2ecc71; color: white; }
        .btn-primary:hover { background: #27ae60; }
        .btn-back { display: inline-block; margin-top: 15px; color: #667eea; text-decoration: none; }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="dashboard.jsp" class="navbar-brand">Go<span>Rent</span></a>
        <span class="user-info">👋 <%= user.getNamaLengkap() %></span>
    </nav>

    <div class="container">
        <div class="card">
            <h2>💰 Pembayaran</h2>
            <p style="color:#666;">Transaksi #<%= t.getId() %></p>

            <div class="summary">
                <div class="row"><span>Kendaraan</span><span class="v"><%= t.getKendaraan() != null ? t.getKendaraan().getNama() : "-" %></span></div>
                <div class="row"><span>Periode</span><span class="v"><%= t.getTanggalMulai().format(fmt) %> → <%= t.getTanggalSelesai().format(fmt) %></span></div>
                <div class="row total"><span>Total Bayar</span><span class="v">Rp <%= String.format("%,d", t.getTotalHarga().intValue()) %></span></div>
            </div>

            <% if (error != null) { %><div class="alert alert-error"><%= error %></div><% } %>

            <% if (bayar != null) { %>
                <div class="alert alert-info">
                    ✅ Transaksi ini sudah dibayar (<%= bayar.getStatus() %> via <%= bayar.getMetodePembayaran() %>).
                </div>
                <a href="transaksi" class="btn-back">← Lihat transaksi saya</a>
            <% } else { %>
                <div class="note">⚠️ Ini pembayaran <b>dummy</b> untuk testing — tidak ada transaksi uang sungguhan. Klik tombol untuk menandai lunas.</div>
                <form action="pembayaran" method="POST">
                    <input type="hidden" name="transaksiId" value="<%= t.getId() %>">
                    <div class="form-group">
                        <label>Metode Pembayaran</label>
                        <select name="metodePembayaran" required>
                            <option value="Transfer Bank">Transfer Bank</option>
                            <option value="E-Wallet">E-Wallet (OVO/GoPay/Dana)</option>
                            <option value="Tunai">Tunai (Cash)</option>
                        </select>
                    </div>
                    <button type="submit" class="btn btn-primary">Bayar Sekarang</button>
                </form>
                <a href="sewa" class="btn-back">← Batal</a>
            <% } %>
        </div>
    </div>
</body>
</html>
