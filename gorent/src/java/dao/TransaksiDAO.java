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
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import model.Transaksi;
import model.User;
import model.Kendaraan;
import util.DatabaseConnection;

public class TransaksiDAO {
    
    private UserDAO userDAO = new UserDAO();
    private KendaraanDAO kendaraanDAO = new KendaraanDAO();
    
    public boolean create(Transaksi t) {
        String sql = "INSERT INTO transaksi (penyewa_id, kendaraan_id, tanggal_mulai, " +
                     "tanggal_selesai, total_harga, status) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            pstmt.setLong(1, t.getPenyewa().getId());
            pstmt.setLong(2, t.getKendaraan().getId());
            pstmt.setTimestamp(3, Timestamp.valueOf(t.getTanggalMulai()));
            pstmt.setTimestamp(4, Timestamp.valueOf(t.getTanggalSelesai()));
            pstmt.setDouble(5, t.getTotalHarga());
            pstmt.setString(6, t.getStatus());
            int affected = pstmt.executeUpdate();
            if (affected > 0) {
                try (ResultSet keys = pstmt.getGeneratedKeys()) {
                    if (keys.next()) {
                        t.setId(keys.getLong(1));
                    }
                }
                return true;
            }
            return false;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Transaksi> findByPenyewa(Long penyewaId) {
        List<Transaksi> list = new ArrayList<>();
        String sql = "SELECT * FROM transaksi WHERE penyewa_id = ? ORDER BY id DESC";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setLong(1, penyewaId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                list.add(mapResultSetToTransaksi(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public List<Transaksi> getAll() {
        List<Transaksi> list = new ArrayList<>();
        String sql = "SELECT * FROM transaksi ORDER BY id DESC";
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                list.add(mapResultSetToTransaksi(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public Transaksi findById(Long id) {
        String sql = "SELECT * FROM transaksi WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setLong(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return mapResultSetToTransaksi(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public boolean updateStatus(Long id, String status) {
        String sql = "UPDATE transaksi SET status = ? WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, status);
            pstmt.setLong(2, id);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    private Transaksi mapResultSetToTransaksi(ResultSet rs) throws SQLException {
        Transaksi t = new Transaksi();
        t.setId(rs.getLong("id"));
        t.setPenyewa(userDAO.findById(rs.getLong("penyewa_id")));
        t.setKendaraan(kendaraanDAO.findById(rs.getLong("kendaraan_id")));
        t.setTanggalMulai(rs.getTimestamp("tanggal_mulai").toLocalDateTime());
        t.setTanggalSelesai(rs.getTimestamp("tanggal_selesai").toLocalDateTime());
        t.setTotalHarga(rs.getDouble("total_harga"));
        t.setStatus(rs.getString("status"));
        t.setWaktuTransaksi(rs.getTimestamp("waktu_transaksi").toLocalDateTime());
        return t;
    }
}
