/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package util;

/**
 *
 * @author Panji
 */
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConnection {
    
    private static final String URL = "jdbc:mysql://localhost:3306/gorent_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
    private static final String USERNAME = "root";
    private static final String PASSWORD = ""; // Sesuaikan dengan password MySQL Anda

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new ExceptionInInitializerError(
                "MySQL JDBC Driver tidak ditemukan. Pastikan mysql-connector-java ada di WEB-INF/lib. " + e);
        }
    }

    /**
     * Mengembalikan koneksi BARU setiap kali dipanggil. Setiap caller (DAO)
     * bertanggung jawab menutup koneksinya, biasanya lewat try-with-resources.
     * Jangan dibuat singleton: koneksi yang dibagi akan ditutup oleh
     * try-with-resources pertama dan menyebabkan semua query berikutnya gagal.
     */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }
}
