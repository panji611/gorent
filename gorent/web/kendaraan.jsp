<%-- 
    Document   : kendaraan
    Created on : Jun 19, 2026, 10:55:42 AM
    Author     : Panji
--%>

<%@page import="java.util.List"%>
<%@page import="model.Kendaraan"%>
<%@page import="model.User"%>
<%@page import="service.KendaraanService"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("index.jsp?error=Sesi telah berakhir!");
        return;
    }
    
    KendaraanService service = new KendaraanService();
    List<Kendaraan> kendaraans = service.getAllKendaraan();
%>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>GoRent - Kelola Kendaraan</title>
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
        
        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }
        .header-section h2 { color: #333; }
        .btn-add {
            padding: 10px 25px;
            background: #2ecc71;
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
        }
        .btn-add:hover { background: #27ae60; }
        
        .table-container {
            background: white;
            border-radius: 12px;
            padding: 20px;
            overflow-x: auto;
        }
        table { width: 100%; border-collapse: collapse; }
        thead { background: #f8f9fa; }
        th { padding: 12px 15px; text-align: left; font-weight: 600; color: #555; border-bottom: 2px solid #e1e5ea; }
        td { padding: 12px 15px; border-bottom: 1px solid #e1e5ea; }
        tr:hover { background: #f8f9fa; }
        
        .status-badge {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        .status-tersedia { background: #d4edda; color: #155724; }
        .status-tidak { background: #f8d7da; color: #721c24; }
        
        .btn-group { display: flex; gap: 5px; }
        .btn-edit {
            padding: 5px 15px;
            background: #667eea;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            font-size: 13px;
        }
        .btn-delete {
            padding: 5px 15px;
            background: #e74c3c;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            font-size: 13px;
        }
        .btn-toggle {
            padding: 5px 15px;
            background: #f39c12;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            font-size: 13px;
        }
        .btn-back {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 25px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }
        .btn-back:hover { background: #5a67d8; }
        .no-data { text-align: center; padding: 40px; color: #888; }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="dashboard.jsp" class="navbar-brand">Go<span>Rent</span></a>
        <div class="navbar-right">
            <div class="user-info">
                <span class="name">👋 Halo, <%= user.getNamaLengkap() %></span>
                <span class="role-badge role-admin">ADMIN</span>
            </div>
            <form action="Logout" method="POST" style="display: inline;">
                <button type="submit" class="btn-logout">Logout</button>
            </form>
        </div>
    </nav>
    
    <div class="container">
        <div class="header-section">
            <h2>🚗 Kelola Kendaraan</h2>
            <a href="kendaraan-form.jsp" class="btn-add">+ Tambah Kendaraan</a>
        </div>
        
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>No</th>
                        <th>Nama</th>
                        <th>Plat</th>
                        <th>Tipe</th>
                        <th>Harga/Hari</th>
                        <th>Status</th>
                        <th>Aksi</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        int no = 1;
                        for (Kendaraan k : kendaraans) {
                    %>
                    <tr>
                        <td><%= no++ %></td>
                        <td><%= k.getNama() %></td>
                        <td><%= k.getPlatNomor() %></td>
                        <td><%= k.getTipe() %></td>
                        <td>Rp <%= String.format("%,d", k.getHargaPerHari().intValue()) %></td>
                        <td>
                            <span class="status-badge <%= k.getTersedia() ? "status-tersedia" : "status-tidak" %>">
                                <%= k.getTersedia() ? "✅ Tersedia" : "❌ Tidak Tersedia" %>
                            </span>
                        </td>
                        <td>
                            <div class="btn-group">
                                <a href="kendaraan?action=edit&id=<%= k.getId() %>" class="btn-edit">Edit</a>
                                <a href="kendaraan?action=toggle&id=<%= k.getId() %>" class="btn-toggle">Toggle</a>
                                <a href="kendaraan?action=delete&id=<%= k.getId() %>" 
                                   class="btn-delete" 
                                   onclick="return confirm('Yakin hapus data ini?')">Hapus</a>
                            </div>
                        </td>
                    </tr>
                    <%
                        }
                        if (kendaraans.isEmpty()) {
                    %>
                    <tr>
                        <td colspan="7" class="no-data">Belum ada data kendaraan</td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
            
            <a href="dashboard.jsp" class="btn-back">← Kembali ke Dashboard</a>
        </div>
    </div>
</body>
</html>
