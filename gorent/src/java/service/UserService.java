/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

/**
 *
 * @author Panji
 */
import java.util.List;
import model.User;
import dao.UserDAO;

public class UserService {
    
    private UserDAO userDAO = new UserDAO();
    
    public User authenticate(String username, String password, String role) {
        return userDAO.authenticate(username, password, role);
    }
    
    public boolean register(User user) {
        return userDAO.register(user);
    }
    
    public boolean isUsernameExists(String username) {
        return userDAO.isUsernameExists(username);
    }
    
    public List<User> getAllUsers() {
        return userDAO.getAllUsers();
    }
    
    public User findById(Long id) {
        return userDAO.findById(id);
    }
    
    public int getTotalUsers() {
        return userDAO.getAllUsers().size();
    }
    
    public int getTotalAdmins() {
        int count = 0;
        for (User u : userDAO.getAllUsers()) {
            if (u.getRole().equals("ADMIN")) count++;
        }
        return count;
    }
    
    public int getTotalPenyewa() {
        int count = 0;
        for (User u : userDAO.getAllUsers()) {
            if (u.getRole().equals("PENYEWA")) count++;
        }
        return count;
    }
}
