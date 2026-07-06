<%@page import="model.User"%>
<%@page import="service.UserService"%>
<%@page import="service.KendaraanService"%>
<%@page import="service.TransaksiService"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("index.jsp?error=Sesi telah berakhir!");
        return;
    }
    
    UserService userService = new UserService();
    KendaraanService kendaraanService = new KendaraanService();
    TransaksiService transaksiService = new TransaksiService();
%>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>GoRent - Dashboard</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f0f2f5; }
        
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .navbar-brand {
            color: white;
            font-size: 24px;
            font-weight: 700;
            text-decoration: none;
        }
        .navbar-brand span { color: #ffd700; }
        .navbar-right {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        .user-info {
            color: white;
            display: flex;
            align-items: center;
            gap: 15px;
        }
        .user-info .name { font-weight: 600; }
        .role-badge {
            padding: 4px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
        }
        .role-admin { background: #e74c3c; color: white; }
        .role-user { background: #2ecc71; color: white; }
        .btn-logout {
            padding: 8px 20px;
            background: rgba(255,255,255,0.2);
            color: white;
            border: 2px solid white;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
        }
        .btn-logout:hover { background: white; color: #667eea; }
        
        .container { max-width: 1200px; margin: 30px auto; padding: 0 20px; }
        
        .welcome-section {
            background: white;
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
        }
        .welcome-section h2 { color: #333; margin-bottom: 5px; }
        .welcome-section p { color: #666; }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        .stat-card {
            background: white;
            padding: 20px;
            border-radius: 12px;
            text-align: center;
        }
        .stat-card .number {
            font-size: 32px;
            font-weight: 700;
            color: #667eea;
        }
        .stat-card .label {
            color: #888;
            font-size: 14px;
            margin-top: 5px;
        }
        
        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
        }
        .menu-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            transition: transform 0.3s;
            cursor: pointer;
            text-decoration: none;
            display: block;
            border-left: 5px solid #667eea;
        }
        .menu-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        .menu-card .icon { font-size: 35px; margin-bottom: 10px; }
        .menu-card h3 { color: #333; margin-bottom: 5px; }
        .menu-card p { color: #888; font-size: 14px; }
        .menu-card.green { border-left-color: #2ecc71; }
        .menu-card.orange { border-left-color: #f39c12; }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="#" class="navbar-brand">Go<span>Rent</span></a>
        <div class="navbar-right">
            <div class="user-info">
                <span class="name">👋 Halo, <%= user.getNamaLengkap() %></span>
                <span class="role-badge <%= user.getRole().equals("ADMIN") ? "role-admin" : "role-user" %>">
                    <%= user.getRole() %>
                </span>
            </div>
            <form action="Logout" method="POST" style="display: inline;">
                <button type="submit" class="btn-logout">Logout</button>
            </form>
        </div>
    </nav>
    
    <div class="container">
        <div class="welcome-section">
            <h2>Selamat datang di GoRent Dashboard</h2>
            <p>Kelola rental kendaraan Anda dengan mudah dan cepat</p>
        </div>
        
        <div class="stats-grid">
            <div class="stat-card">
                <div class="number"><%= kendaraanService.getTotalKendaraan() %></div>
                <div class="label">Total Kendaraan</div>
            </div>
            <div class="stat-card">
                <div class="number"><%= kendaraanService.getTotalTersedia() %></div>
                <div class="label">Tersedia</div>
            </div>
            <div class="stat-card">
                <div class="number"><%= transaksiService.getTransaksiPending() %></div>
                <div class="label">Transaksi Pending</div>
            </div>
            <div class="stat-card">
                <div class="number"><%= userService.getTotalUsers() %></div>
                <div class="label">Total Pengguna</div>
            </div>
        </div>
        
        <div class="menu-grid">
            <% if (user.isAdmin()) { %>
                <a href="kendaraan" class="menu-card">
                    <div class="icon">🚗</div>
                    <h3>Kelola Kendaraan</h3>
                    <p>Tambah, edit, hapus, dan toggle ketersediaan</p>
                </a>

                <a href="transaksi" class="menu-card green">
                    <div class="icon">📋</div>
                    <h3>Semua Transaksi</h3>
                    <p>Lihat semua penyewaan dan selesaikan sewa</p>
                </a>
            <% } else { %>
                <a href="sewa" class="menu-card">
                    <div class="icon">🚗</div>
                    <h3>Sewa Kendaraan</h3>
                    <p>Lihat kendaraan tersedia dan sewa sekarang</p>
                </a>

                <a href="transaksi" class="menu-card green">
                    <div class="icon">📋</div>
                    <h3>Transaksi Saya</h3>
                    <p>Lihat riwayat sewa dan lakukan pembayaran</p>
                </a>
            <% } %>
        </div>
    </div>
</body>
</html>