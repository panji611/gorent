/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

/**
 *
 * @author Panji
 */
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Pembayaran;
import model.Transaksi;
import util.DatabaseConnection;

public class PembayaranDAO {
    
    private TransaksiDAO transaksiDAO = new TransaksiDAO();
    
    public boolean create(Pembayaran p) {
        String sql = "INSERT INTO pembayaran (transaksi_id, metode_pembayaran, status, bukti_pembayaran) " +
                     "VALUES (?, ?, ?, ?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setLong(1, p.getTransaksi().getId());
            pstmt.setString(2, p.getMetodePembayaran());
            pstmt.setString(3, p.getStatus());
            pstmt.setString(4, p.getBuktiPembayaran());
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public List<Pembayaran> getAll() {
        List<Pembayaran> list = new ArrayList<>();
        String sql = "SELECT * FROM pembayaran ORDER BY id DESC";
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                list.add(mapResultSetToPembayaran(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public Pembayaran findByTransaksi(Long transaksiId) {
        String sql = "SELECT * FROM pembayaran WHERE transaksi_id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setLong(1, transaksiId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return mapResultSetToPembayaran(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public boolean konfirmasi(Long id) {
        String sql = "UPDATE pembayaran SET status = 'BERHASIL', waktu_konfirmasi = NOW() WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setLong(1, id);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    private Pembayaran mapResultSetToPembayaran(ResultSet rs) throws SQLException {
        Pembayaran p = new Pembayaran();
        p.setId(rs.getLong("id"));
        p.setTransaksi(transaksiDAO.findById(rs.getLong("transaksi_id")));
        p.setMetodePembayaran(rs.getString("metode_pembayaran"));
        p.setStatus(rs.getString("status"));
        p.setBuktiPembayaran(rs.getString("bukti_pembayaran"));
        p.setWaktuPembayaran(rs.getTimestamp("waktu_pembayaran").toLocalDateTime());
        if (rs.getTimestamp("waktu_konfirmasi") != null) {
            p.setWaktuKonfirmasi(rs.getTimestamp("waktu_konfirmasi").toLocalDateTime());
        }
        return p;
    }
}