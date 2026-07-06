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
import model.Kendaraan;
import model.Mobil;
import model.Motor;
import util.DatabaseConnection;

public class KendaraanDAO {
    
    public List<Kendaraan> getAll() {
        List<Kendaraan> list = new ArrayList<>();
        String sql = "SELECT * FROM kendaraan ORDER BY id";
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                list.add(mapResultSetToKendaraan(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public Kendaraan findById(Long id) {
        String sql = "SELECT * FROM kendaraan WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setLong(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return mapResultSetToKendaraan(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public boolean add(Kendaraan k) {
        if (k instanceof Mobil) {
            Mobil m = (Mobil) k;
            String sql = "INSERT INTO kendaraan (nama, tipe, plat_nomor, harga_per_hari, tersedia, " +
                         "transmisi, kapasitas_penumpang, kategori, jenis_bahan_bakar) " +
                         "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
            try (Connection conn = DatabaseConnection.getConnection();
                 PreparedStatement pstmt = conn.prepareStatement(sql)) {
                int idx = 1;
                pstmt.setString(idx++, m.getNama());
                pstmt.setString(idx++, m.getTipe());
                pstmt.setString(idx++, m.getPlatNomor());
                pstmt.setDouble(idx++, m.getHargaPerHari());
                pstmt.setBoolean(idx++, m.getTersedia());
                pstmt.setString(idx++, m.getTransmisi());
                pstmt.setInt(idx++, m.getKapasitasPenumpang());
                pstmt.setString(idx++, m.getKategori());
                pstmt.setString(idx++, m.getJenisBahanBakar());
                return pstmt.executeUpdate() > 0;
            } catch (SQLException e) {
                e.printStackTrace();
                return false;
            }
        } else if (k instanceof Motor) {
            Motor m = (Motor) k;
            String sql = "INSERT INTO kendaraan (nama, tipe, plat_nomor, harga_per_hari, tersedia, " +
                         "jenis_motor, kapasitas_mesin, jenis_bahan_bakar) " +
                         "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            try (Connection conn = DatabaseConnection.getConnection();
                 PreparedStatement pstmt = conn.prepareStatement(sql)) {
                int idx = 1;
                pstmt.setString(idx++, m.getNama());
                pstmt.setString(idx++, m.getTipe());
                pstmt.setString(idx++, m.getPlatNomor());
                pstmt.setDouble(idx++, m.getHargaPerHari());
                pstmt.setBoolean(idx++, m.getTersedia());
                pstmt.setString(idx++, m.getJenisMotor());
                pstmt.setInt(idx++, m.getKapasitasMesin());
                pstmt.setString(idx++, m.getJenisBahanBakar());
                return pstmt.executeUpdate() > 0;
            } catch (SQLException e) {
                e.printStackTrace();
                return false;
            }
        }
        return false;
    }
    
    public boolean update(Kendaraan k) {
        String sql = "UPDATE kendaraan SET nama = ?, plat_nomor = ?, harga_per_hari = ?, " +
                     "tersedia = ?, transmisi = ?, kapasitas_penumpang = ?, " +
                     "kategori = ?, jenis_bahan_bakar = ?, jenis_motor = ?, kapasitas_mesin = ? " +
                     "WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, k.getNama());
            pstmt.setString(2, k.getPlatNomor());
            pstmt.setDouble(3, k.getHargaPerHari());
            pstmt.setBoolean(4, k.getTersedia());
            
            if (k instanceof Mobil) {
                Mobil m = (Mobil) k;
                pstmt.setString(5, m.getTransmisi());
                pstmt.setInt(6, m.getKapasitasPenumpang());
                pstmt.setString(7, m.getKategori());
                pstmt.setString(8, m.getJenisBahanBakar());
                pstmt.setNull(9, Types.VARCHAR);
                pstmt.setNull(10, Types.INTEGER);
            } else if (k instanceof Motor) {
                Motor m = (Motor) k;
                pstmt.setNull(5, Types.VARCHAR);
                pstmt.setNull(6, Types.INTEGER);
                pstmt.setNull(7, Types.VARCHAR);
                pstmt.setString(8, m.getJenisBahanBakar());
                pstmt.setString(9, m.getJenisMotor());
                pstmt.setInt(10, m.getKapasitasMesin());
            } else {
                return false;
            }
            
            pstmt.setLong(11, k.getId());
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean delete(Long id) {
        String sql = "DELETE FROM kendaraan WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setLong(1, id);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean toggleKetersediaan(Long id) {
        String sql = "UPDATE kendaraan SET tersedia = NOT tersedia WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setLong(1, id);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    private Kendaraan mapResultSetToKendaraan(ResultSet rs) throws SQLException {
        String tipe = rs.getString("tipe");
        Kendaraan k;
        
        if ("Mobil".equals(tipe)) {
            Mobil m = new Mobil();
            m.setTransmisi(rs.getString("transmisi"));
            m.setKapasitasPenumpang(rs.getInt("kapasitas_penumpang"));
            m.setKategori(rs.getString("kategori"));
            m.setJenisBahanBakar(rs.getString("jenis_bahan_bakar"));
            k = m;
        } else {
            Motor m = new Motor();
            m.setJenisMotor(rs.getString("jenis_motor"));
            m.setKapasitasMesin(rs.getInt("kapasitas_mesin"));
            m.setJenisBahanBakar(rs.getString("jenis_bahan_bakar"));
            k = m;
        }
        
        k.setId(rs.getLong("id"));
        k.setNama(rs.getString("nama"));
        k.setTipe(tipe);
        k.setPlatNomor(rs.getString("plat_nomor"));
        k.setHargaPerHari(rs.getDouble("harga_per_hari"));
        k.setTersedia(rs.getBoolean("tersedia"));
        
        return k;
    }
}
