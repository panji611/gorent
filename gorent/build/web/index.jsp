<%-- 
    Document   : index
    Created on : Jun 19, 2026, 10:31:21 AM
    Author     : Panji
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>GoRent - Login</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .container {
            background: white;
            border-radius: 20px;
            padding: 40px 50px;
            width: 420px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        }
        .logo { text-align: center; margin-bottom: 30px; }
        .logo h1 { font-size: 32px; color: #4a4a4a; }
        .logo span { color: #667eea; }
        .logo p { color: #999; font-size: 14px; margin-top: 5px; }
        .form-group { margin-bottom: 20px; }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 600;
            font-size: 14px;
        }
        .form-group input, .form-group select {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid #e1e5ea;
            border-radius: 10px;
            font-size: 14px;
        }
        .form-group input:focus, .form-group select:focus {
            outline: none;
            border-color: #667eea;
        }
        .btn-login {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
        }
        .error-message {
            background: #ffe0e0;
            color: #d63031;
            padding: 10px 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: none;
            font-size: 14px;
        }
        .register-link {
            text-align: center;
            margin-top: 20px;
            color: #666;
            font-size: 14px;
        }
        .register-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
        }
        .register-link a:hover { text-decoration: underline; }
        .info-box {
            background: #e8f4fd;
            border: 1px solid #b3d9f5;
            border-radius: 8px;
            padding: 12px 15px;
            margin-bottom: 20px;
            font-size: 13px;
            color: #2c7fb8;
        }
        .info-box strong { display: block; margin-bottom: 5px; }
        .info-box table { width: 100%; font-size: 12px; }
        .info-box td { padding: 2px 8px; }
        .badge {
            display: inline-block;
            padding: 2px 10px;
            border-radius: 12px;
            font-size: 10px;
            font-weight: 600;
        }
        .badge-admin { background: #e74c3c; color: white; }
        .badge-user { background: #2ecc71; color: white; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">
            <h1>Go<span>Rent</span></h1>
            <p>Sistem Rental Kendaraan</p>
        </div>
        
        <div class="info-box">
            <strong>📋 Data Dummy Login:</strong>
            <table>
                <tr><td><span class="badge badge-admin">ADMIN</span></td><td>admin</td><td>admin123</td></tr>
                <tr><td><span class="badge badge-user">PENYEWA</span></td><td>penyewa</td><td>user123</td></tr>
                <tr><td><span class="badge badge-user">PENYEWA</span></td><td>budi</td><td>budi123</td></tr>
                <tr><td><span class="badge badge-user">PENYEWA</span></td><td>siti</td><td>siti123</td></tr>
            </table>
        </div>
        
        <div id="errorMessage" class="error-message"></div>
        
        <form action="Login" method="POST">
            <div class="form-group">
                <label>Username</label>
                <input type="text" name="username" placeholder="Masukkan username" required>
            </div>
            
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="Masukkan password" required>
            </div>
            
            <div class="form-group">
                <label>Pilih Role</label>
                <select name="role" required>
                    <option value="">-- Pilih Role --</option>
                    <option value="ADMIN">Admin</option>
                    <option value="PENYEWA">Penyewa</option>
                </select>
            </div>
            
            <button type="submit" class="btn-login">Login</button>
        </form>
        
        <div class="register-link">
            Belum punya akun? <a href="register.jsp">Daftar Sekarang</a>
        </div>
    </div>
    
    <script>
        window.onload = function() {
            const urlParams = new URLSearchParams(window.location.search);
            const error = urlParams.get('error');
            if (error) {
                const div = document.getElementById('errorMessage');
                div.textContent = error;
                div.style.display = 'block';
                setTimeout(() => { div.style.display = 'none'; }, 5000);
            }
        };
    </script>
</body>
</html>
