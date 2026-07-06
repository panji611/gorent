<%-- 
    Document   : register
    Created on : Jun 19, 2026, 10:54:07 AM
    Author     : Panji
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>GoRent - Registrasi</title>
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
            padding: 35px 45px;
            width: 450px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        }
        .logo { text-align: center; margin-bottom: 25px; }
        .logo h1 { font-size: 28px; color: #4a4a4a; }
        .logo span { color: #667eea; }
        .logo p { color: #999; font-size: 14px; }
        .form-group { margin-bottom: 15px; }
        .form-group label {
            display: block;
            margin-bottom: 6px;
            color: #333;
            font-weight: 600;
            font-size: 13px;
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
        .btn-register {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #00b894 0%, #00cec9 100%);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            margin-top: 10px;
        }
        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(0, 206, 201, 0.4);
        }
        .login-link {
            text-align: center;
            margin-top: 15px;
            color: #666;
            font-size: 14px;
        }
        .login-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
        }
        .login-link a:hover { text-decoration: underline; }
        .success-message, .error-message {
            padding: 10px 15px;
            border-radius: 8px;
            margin-bottom: 15px;
            display: none;
            font-size: 14px;
        }
        .success-message { background: #d4edda; color: #155724; }
        .error-message { background: #ffe0e0; color: #d63031; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">
            <h1>Go<span>Rent</span></h1>
            <p>Buat Akun Baru</p>
        </div>
        
        <div id="successMessage" class="success-message"></div>
        <div id="errorMessage" class="error-message"></div>
        
        <form action="Register" method="POST">
            <div class="form-group">
                <label>Username</label>
                <input type="text" name="username" placeholder="Pilih username" required>
            </div>
            
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="Buat password" required minlength="6">
            </div>
            
            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" placeholder="Masukkan email" required>
            </div>
            
            <div class="form-group">
                <label>Nama Lengkap</label>
                <input type="text" name="namaLengkap" placeholder="Masukkan nama lengkap" required>
            </div>
            
            <div class="form-group">
                <label>Daftar Sebagai</label>
                <select name="role" required>
                    <option value="PENYEWA">Penyewa</option>
                    <option value="ADMIN">Admin</option>
                </select>
            </div>
            
            <button type="submit" class="btn-register">Daftar Sekarang</button>
        </form>
        
        <div class="login-link">
            Sudah punya akun? <a href="index.jsp">Login</a>
        </div>
    </div>
    
    <script>
        window.onload = function() {
            const urlParams = new URLSearchParams(window.location.search);
            const success = urlParams.get('success');
            const error = urlParams.get('error');
            
            if (success) {
                const div = document.getElementById('successMessage');
                div.textContent = success;
                div.style.display = 'block';
                setTimeout(() => { div.style.display = 'none'; }, 5000);
            }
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