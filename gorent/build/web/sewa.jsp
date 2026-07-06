<%@page import="java.util.List"%>
<%@page import="model.Kendaraan"%>
<%@page import="model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("index.jsp?error=Sesi telah berakhir!");
        return;
    }
    List<Kendaraan> kendaraans = (List<Kendaraan>) request.getAttribute("kendaraans");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>GoRent - Sewa Kendaraan</title>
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
        .container { max-width: 1200px; margin: 30px auto; padding: 0 20px; }
        .header-section { margin-bottom: 25px; }
        .header-section h2 { color: #333; }
        .alert { padding: 12px 18px; border-radius: 8px; margin-bottom: 20px; background: #f8d7da; color: #721c24; }
        .grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 20px; }
        .card { background: white; border-radius: 12px; padding: 20px; border-top: 4px solid #667eea; }
        .card .tipe { display: inline-block; background: #eef0ff; color: #667eea; padding: 3px 12px; border-radius: 12px; font-size: 12px; font-weight: 600; margin-bottom: 10px; }
        .card h3 { color: #333; margin-bottom: 5px; }
        .card .plat { color: #888; font-size: 13px; margin-bottom: 12px; }
        .card .harga { font-size: 22px; font-weight: 700; color: #2ecc71; margin-bottom: 15px; }
        .card .harga small { font-size: 13px; color: #888; font-weight: 400; }
        .btn-sewa { display: block; text-align: center; padding: 10px; background: #667eea; color: white; text-decoration: none; border-radius: 8px; font-weight: 600; }
        .btn-sewa:hover { background: #5a67d8; }
        .btn-back { display: inline-block; margin-top: 25px; padding: 10px 25px; background: #667eea; color: white; text-decoration: none; border-radius: 8px; }
        .no-data { background: white; padding: 40px; border-radius: 12px; text-align: center; color: #888; }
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
            <h2>🚗 Sewa Kendaraan</h2>
            <p style="color:#666;">Pilih kendaraan yang tersedia untuk disewa</p>
        </div>

        <% if (error != null) { %>
            <div class="alert"><%= error %></div>
        <% } %>

        <% if (kendaraans == null || kendaraans.isEmpty()) { %>
            <div class="no-data">Tidak ada kendaraan yang tersedia saat ini.</div>
        <% } else { %>
            <div class="grid">
                <% for (Kendaraan k : kendaraans) { %>
                    <div class="card">
                        <span class="tipe"><%= k.getTipe() %></span>
                        <h3><%= k.getNama() %></h3>
                        <div class="plat">Plat: <%= k.getPlatNomor() %></div>
                        <div class="harga">Rp <%= String.format("%,d", k.getHargaPerHari().intValue()) %> <small>/ hari</small></div>
                        <a href="sewa?action=form&id=<%= k.getId() %>" class="btn-sewa">Sewa Sekarang</a>
                    </div>
                <% } %>
            </div>
        <% } %>

        <a href="dashboard.jsp" class="btn-back">← Kembali ke Dashboard</a>
    </div>
</body>
</html>
