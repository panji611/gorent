<%-- 
    Document   : kendaraan-form
    Created on : Jun 19, 2026, 10:56:32 AM
    Author     : Panji
--%>

<%@page import="model.Kendaraan"%>
<%@page import="model.Mobil"%>
<%@page import="model.Motor"%>
<%@page import="model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.isAdmin()) {
        response.sendRedirect("dashboard.jsp?error=Anda tidak memiliki akses!");
        return;
    }
    
    Kendaraan k = (Kendaraan) request.getAttribute("kendaraan");
    boolean isEdit = (k != null);
    String tipe = isEdit ? k.getTipe() : "";
%>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>GoRent - <%= isEdit ? "Edit" : "Tambah" %> Kendaraan</title>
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
        
        .container { max-width: 700px; margin: 30px auto; padding: 0 20px; }
        .card {
            background: white;
            border-radius: 15px;
            padding: 30px;
        }
        .card h2 { color: #333; margin-bottom: 5px; }
        .card .subtitle { color: #888; font-size: 14px; margin-bottom: 25px; }
        
        .form-group { margin-bottom: 18px; }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #333;
            font-weight: 600;
            font-size: 14px;
        }
        .form-group input, .form-group select {
            width: 100%;
            padding: 10px 14px;
            border: 2px solid #e1e5ea;
            border-radius: 8px;
            font-size: 14px;
        }
        .form-group input:focus, .form-group select:focus {
            outline: none;
            border-color: #667eea;
        }
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }
        .btn-submit {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            margin-top: 10px;
        }
        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.3);
        }
        .btn-back {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 25px;
            background: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }
        .btn-back:hover { background: #5a6268; }
        .checkbox-group {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .checkbox-group input { width: auto; }
        .checkbox-group label { margin-bottom: 0; }
    </style>
    <script>
        function toggleFields() {
            var tipe = document.getElementById('tipe').value;
            document.getElementById('mobilFields').style.display = (tipe === 'Mobil') ? 'block' : 'none';
            document.getElementById('motorFields').style.display = (tipe === 'Motor') ? 'block' : 'none';
        }
    </script>
</head>
<body onload="toggleFields()">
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
        <div class="card">
            <h2><%= isEdit ? "✏️ Edit" : "➕ Tambah" %> Kendaraan</h2>
            <p class="subtitle"><%= isEdit ? "Perbarui data kendaraan" : "Masukkan data kendaraan baru" %></p>
            
            <form action="kendaraan" method="POST">
                <% if (isEdit) { %>
                    <input type="hidden" name="id" value="<%= k.getId() %>">
                <% } %>
                
                <div class="form-group">
                    <label>Tipe Kendaraan *</label>
                    <select id="tipe" name="tipe" required onchange="toggleFields()">
                        <option value="">-- Pilih Tipe --</option>
                        <option value="Mobil" <%= "Mobil".equals(tipe) ? "selected" : "" %>>Mobil</option>
                        <option value="Motor" <%= "Motor".equals(tipe) ? "selected" : "" %>>Motor</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label>Nama Kendaraan *</label>
                    <input type="text" name="nama" value="<%= isEdit ? k.getNama() : "" %>" required>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label>Plat Nomor *</label>
                        <input type="text" name="platNomor" value="<%= isEdit ? k.getPlatNomor() : "" %>" required>
                    </div>
                    <div class="form-group">
                        <label>Harga Per Hari *</label>
                        <input type="number" name="hargaPerHari" value="<%= isEdit ? k.getHargaPerHari().intValue() : "" %>" required>
                    </div>
                </div>
                
                <!-- Mobil Fields -->
                <div id="mobilFields" style="display: none;">
                    <div class="form-row">
                        <div class="form-group">
                            <label>Transmisi</label>
                            <select name="transmisi">
                                <option value="Manual">Manual</option>
                                <option value="Automatic">Automatic</option>
                                <option value="CVT">CVT</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Kapasitas Penumpang</label>
                            <input type="number" name="kapasitasPenumpang" value="<%= isEdit && k instanceof Mobil ? ((Mobil)k).getKapasitasPenumpang() : "" %>">
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label>Kategori</label>
                            <select name="kategori">
                                <option value="SUV">SUV</option>
                                <option value="Sedan">Sedan</option>
                                <option value="MPV">MPV</option>
                                <option value="Hatchback">Hatchback</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Jenis Bahan Bakar</label>
                            <input type="text" name="jenisBahanBakar" value="<%= isEdit && k instanceof Mobil ? ((Mobil)k).getJenisBahanBakar() : "" %>">
                        </div>
                    </div>
                </div>
                
                <!-- Motor Fields -->
                <div id="motorFields" style="display: none;">
                    <div class="form-row">
                        <div class="form-group">
                            <label>Jenis Motor</label>
                            <select name="jenisMotor">
                                <option value="Matic">Matic</option>
                                <option value="Manual">Manual</option>
                                <option value="Sport">Sport</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Kapasitas Mesin (cc)</label>
                            <input type="number" name="kapasitasMesin" value="<%= isEdit && k instanceof Motor ? ((Motor)k).getKapasitasMesin() : "" %>">
                        </div>
                    </div>
                    <div class="form-group">
                        <label>Jenis Bahan Bakar</label>
                        <input type="text" name="jenisBahanBakar" value="<%= isEdit && k instanceof Motor ? ((Motor)k).getJenisBahanBakar() : "" %>">
                    </div>
                </div>
                
                <div class="form-group checkbox-group">
                    <input type="checkbox" name="tersedia" value="true" <%= isEdit && k.getTersedia() ? "checked" : "" %>>
                    <label>Tersedia</label>
                </div>
                
                <button type="submit" class="btn-submit">
                    <%= isEdit ? "Update" : "Simpan" %>
                </button>
            </form>
            
            <a href="kendaraan" class="btn-back">← Kembali ke Daftar Kendaraan</a>
        </div>
    </div>
</body>
</html>