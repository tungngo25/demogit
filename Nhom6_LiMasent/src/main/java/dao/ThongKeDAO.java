package dao;

import java.sql.*;
import java.util.*;

public class ThongKeDAO {
    
    // Tổng số sách
    public int getTongSoSach() {
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "SELECT COUNT(*) as total FROM Sach";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);
            if (rs.next()) {
                return rs.getInt("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return 0;
    }
    
    // Tổng số sinh viên
    public int getTongSoSinhVien() {
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "SELECT COUNT(*) as total FROM SinhVien";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);
            if (rs.next()) {
                return rs.getInt("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return 0;
    }
    
    // Tổng số phiếu mượn
    public int getTongSoPhieuMuon() {
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "SELECT COUNT(*) as total FROM PhieuMuon";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);
            if (rs.next()) {
                return rs.getInt("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return 0;
    }
    
    // Số sách đang được mượn
    public int getSoSachDangMuon() {
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "SELECT COUNT(*) as total FROM PhieuMuon WHERE TraSach = FALSE";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);
            if (rs.next()) {
                return rs.getInt("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return 0;
    }
    
    // Tổng doanh thu
    public double getTongDoanhThu() {
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "SELECT SUM(TienThue) as total FROM PhieuMuon WHERE TraSach = TRUE";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);
            if (rs.next()) {
                return rs.getDouble("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return 0;
    }
    
    // Top 5 sách được mượn nhiều nhất
    public List<Map<String, Object>> getTop5SachMuonNhieu() {
        List<Map<String, Object>> list = new ArrayList<>();
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "SELECT s.TenSach, COUNT(pm.MaSach) as SoLanMuon, s.GiaThue " +
                        "FROM PhieuMuon pm " +
                        "JOIN Sach s ON pm.MaSach = s.MaSach " +
                        "GROUP BY pm.MaSach, s.TenSach, s.GiaThue " +
                        "ORDER BY SoLanMuon DESC LIMIT 5";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);
            
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("tenSach", rs.getString("TenSach"));
                map.put("soLanMuon", rs.getInt("SoLanMuon"));
                map.put("giaThue", rs.getDouble("GiaThue"));
                list.add(map);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return list;
    }
    
    // Top 5 sinh viên mượn nhiều nhất
    public List<Map<String, Object>> getTop5SinhVienMuonNhieu() {
        List<Map<String, Object>> list = new ArrayList<>();
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "SELECT sv.HoTen, sv.NamSinh, COUNT(pm.MaSV) as SoLanMuon, " +
                        "SUM(pm.TienThue) as TongTien " +
                        "FROM PhieuMuon pm " +
                        "JOIN SinhVien sv ON pm.MaSV = sv.MaSV " +
                        "GROUP BY pm.MaSV, sv.HoTen, sv.NamSinh " +
                        "ORDER BY SoLanMuon DESC LIMIT 5";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);
            
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("hoTen", rs.getString("HoTen"));
                map.put("namSinh", rs.getInt("NamSinh"));
                map.put("soLanMuon", rs.getInt("SoLanMuon"));
                map.put("tongTien", rs.getDouble("TongTien"));
                list.add(map);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return list;
    }
    
    // Thống kê theo loại sách
    public List<Map<String, Object>> getThongKeTheoLoaiSach() {
        List<Map<String, Object>> list = new ArrayList<>();
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "SELECT ls.TenLoai, COUNT(s.MaSach) as SoLuongSach, " +
                        "COUNT(pm.MaPM) as SoLanMuon " +
                        "FROM LoaiSach ls " +
                        "LEFT JOIN Sach s ON ls.MaLoai = s.MaLoai " +
                        "LEFT JOIN PhieuMuon pm ON s.MaSach = pm.MaSach " +
                        "GROUP BY ls.MaLoai, ls.TenLoai " +
                        "ORDER BY SoLuongSach DESC";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);
            
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("tenLoai", rs.getString("TenLoai"));
                map.put("soLuongSach", rs.getInt("SoLuongSach"));
                map.put("soLanMuon", rs.getInt("SoLanMuon"));
                list.add(map);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return list;
    }
    
    // Thống kê theo tháng (12 tháng gần nhất)
    public List<Map<String, Object>> getThongKeTheoThang() {
        List<Map<String, Object>> list = new ArrayList<>();
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "SELECT " +
                        "DATE_FORMAT(Ngay, '%Y-%m') as Thang, " +
                        "COUNT(*) as SoLuongMuon, " +
                        "SUM(TienThue) as DoanhThu " +
                        "FROM PhieuMuon " +
                        "WHERE Ngay >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH) " +
                        "GROUP BY DATE_FORMAT(Ngay, '%Y-%m') " +
                        "ORDER BY Thang DESC";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);
            
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("thang", rs.getString("Thang"));
                map.put("soLuongMuon", rs.getInt("SoLuongMuon"));
                map.put("doanhThu", rs.getDouble("DoanhThu"));
                list.add(map);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return list;
    }
    
    // Sách chưa được mượn lần nào
    public List<Map<String, Object>> getSachChuaDuocMuon() {
        List<Map<String, Object>> list = new ArrayList<>();
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "SELECT s.TenSach, ls.TenLoai, s.GiaThue " +
                        "FROM Sach s " +
                        "LEFT JOIN LoaiSach ls ON s.MaLoai = ls.MaLoai " +
                        "LEFT JOIN PhieuMuon pm ON s.MaSach = pm.MaSach " +
                        "WHERE pm.MaSach IS NULL";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);
            
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("tenSach", rs.getString("TenSach"));
                map.put("tenLoai", rs.getString("TenLoai"));
                map.put("giaThue", rs.getDouble("GiaThue"));
                list.add(map);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return list;
    }
}