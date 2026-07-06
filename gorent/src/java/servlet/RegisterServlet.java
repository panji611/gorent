/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package servlet;

/**
 *
 * @author Panji
 */
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.User;
import service.UserService;

@WebServlet(name = "RegisterServlet", urlPatterns = {"/Register"})
public class RegisterServlet extends HttpServlet {
    
    private UserService userService = new UserService();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        String namaLengkap = request.getParameter("namaLengkap");
        String role = request.getParameter("role");
        
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            namaLengkap == null || namaLengkap.trim().isEmpty() ||
            role == null || role.trim().isEmpty()) {
            
            response.sendRedirect("register.jsp?error=Semua field harus diisi!");
            return;
        }
        
        if (userService.isUsernameExists(username)) {
            response.sendRedirect("register.jsp?error=Username sudah digunakan!");
            return;
        }
        
        User newUser = new User(username, password, email, namaLengkap, role);
        boolean success = userService.register(newUser);
        
        if (success) {
            response.sendRedirect("register.jsp?success=Registrasi berhasil! Silakan login.");
        } else {
            response.sendRedirect("register.jsp?error=Registrasi gagal, silakan coba lagi!");
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("register.jsp");
    }
}
