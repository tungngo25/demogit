package dao;

import model.PhieuMuon;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PhieuMuonDAO {
    
    public List<PhieuMuon> getAllPhieuMuon() {
        List<PhieuMuon> list = new ArrayList<>();
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "SELECT pm.*, sv.HoTen as TenSV, s.TenSach, tt.HoTen as TenTT " +
                        "FROM PhieuMuon pm " +
                        "LEFT JOIN SinhVien sv ON pm.MaSV = sv.MaSV " +
                        "LEFT JOIN Sach s ON pm.MaSach = s.MaSach " +
                        "LEFT JOIN ThuThu tt ON pm.MaTT = tt.MaTT " +
                        "ORDER BY pm.Ngay DESC";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);
            
            while (rs.next()) {
                PhieuMuon pm = new PhieuMuon();
                pm.setMaPM(rs.getInt("MaPM"));
                pm.setMaSV(rs.getInt("MaSV"));
                pm.setMaSach(rs.getInt("MaSach"));
                pm.setMaTT(rs.getString("MaTT"));
                pm.setNgay(rs.getDate("Ngay"));
                pm.setTraSach(rs.getBoolean("TraSach"));
                pm.setTienThue(rs.getDouble("TienThue"));
                pm.setTenSinhVien(rs.getString("TenSV"));
                pm.setTenSach(rs.getString("TenSach"));
                pm.setTenThuThu(rs.getString("TenTT"));
                list.add(pm);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return list;
    }
    
    public List<PhieuMuon> getPhieuMuonBySinhVien(int maSV) {
        List<PhieuMuon> list = new ArrayList<>();
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "SELECT pm.*, s.TenSach, tt.HoTen as TenTT " +
                        "FROM PhieuMuon pm " +
                        "LEFT JOIN Sach s ON pm.MaSach = s.MaSach " +
                        "LEFT JOIN ThuThu tt ON pm.MaTT = tt.MaTT " +
                        "WHERE pm.MaSV = ? ORDER BY pm.Ngay DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, maSV);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                PhieuMuon pm = new PhieuMuon();
                pm.setMaPM(rs.getInt("MaPM"));
                pm.setMaSV(rs.getInt("MaSV"));
                pm.setMaSach(rs.getInt("MaSach"));
                pm.setMaTT(rs.getString("MaTT"));
                pm.setNgay(rs.getDate("Ngay"));
                pm.setTraSach(rs.getBoolean("TraSach"));
                pm.setTienThue(rs.getDouble("TienThue"));
                pm.setTenSach(rs.getString("TenSach"));
                pm.setTenThuThu(rs.getString("TenTT"));
                list.add(pm);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return list;
    }
    
    public boolean addPhieuMuon(PhieuMuon pm) {
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "INSERT INTO PhieuMuon(MaSV, MaSach, MaTT, Ngay, TraSach, TienThue) VALUES(?,?,?,?,?,?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, pm.getMaSV());
            ps.setInt(2, pm.getMaSach());
            ps.setString(3, pm.getMaTT());
            ps.setDate(4, pm.getNgay());
            ps.setBoolean(5, pm.isTraSach());
            ps.setDouble(6, pm.getTienThue());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            DBConnection.closeConnection(conn);
        }
    }
    
    public boolean updateTraSach(int maPM, boolean traSach) {
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "UPDATE PhieuMuon SET TraSach=? WHERE MaPM=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setBoolean(1, traSach);
            ps.setInt(2, maPM);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            DBConnection.closeConnection(conn);
        }
    }
    
    public boolean deletePhieuMuon(int maPM) {
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "DELETE FROM PhieuMuon WHERE MaPM=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, maPM);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            DBConnection.closeConnection(conn);
        }
    }
    
    public List<PhieuMuon> searchPhieuMuon(String keyword, String status) {
        List<PhieuMuon> list = new ArrayList<>();
        Connection conn = DBConnection.getConnection();
        try {
            StringBuilder sql = new StringBuilder(
                "SELECT pm.*, sv.HoTen as TenSV, s.TenSach, tt.HoTen as TenTT " +
                "FROM PhieuMuon pm " +
                "LEFT JOIN SinhVien sv ON pm.MaSV = sv.MaSV " +
                "LEFT JOIN Sach s ON pm.MaSach = s.MaSach " +
                "LEFT JOIN ThuThu tt ON pm.MaTT = tt.MaTT " +
                "WHERE 1=1 "
            );
            
            // Điều kiện tìm kiếm từ khóa
            if (keyword != null && !keyword.trim().isEmpty()) {
                sql.append("AND (sv.HoTen LIKE ? OR s.TenSach LIKE ?) ");
            }
            
            // Điều kiện lọc trạng thái
            if ("borrowing".equals(status)) {
                sql.append("AND pm.TraSach = 0 ");
            } else if ("returned".equals(status)) {
                sql.append("AND pm.TraSach = 1 ");
            }
            
            sql.append("ORDER BY pm.Ngay DESC");
            
            PreparedStatement ps = conn.prepareStatement(sql.toString());
            
            // Set tham số cho dấu ?
            int paramIndex = 1;
            if (keyword != null && !keyword.trim().isEmpty()) {
                String likeQuery = "%" + keyword + "%";
                ps.setString(paramIndex++, likeQuery);
                ps.setString(paramIndex++, likeQuery);
            }
            
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                PhieuMuon pm = new PhieuMuon();
                pm.setMaPM(rs.getInt("MaPM"));
                pm.setMaSV(rs.getInt("MaSV"));
                pm.setMaSach(rs.getInt("MaSach"));
                pm.setMaTT(rs.getString("MaTT"));
                pm.setNgay(rs.getDate("Ngay"));
                pm.setTraSach(rs.getBoolean("TraSach"));
                pm.setTienThue(rs.getDouble("TienThue"));
                pm.setTenSinhVien(rs.getString("TenSV"));
                pm.setTenSach(rs.getString("TenSach"));
                pm.setTenThuThu(rs.getString("TenTT"));
                list.add(pm);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return list;
    }
    
}