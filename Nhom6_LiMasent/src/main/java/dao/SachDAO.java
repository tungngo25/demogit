package dao;

import model.Sach;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SachDAO {

    private String safeAnhBia(String anh) {
        return (anh == null || anh.isEmpty())
                ? "default-book.jpg"
                : anh;
    }

    //============================
    // 1. Lấy tất cả sách
    //============================
    public List<Sach> getAllSach() {
        List<Sach> list = new ArrayList<>();
        Connection conn = DBConnection.getConnection();

        try {
            String sql = "SELECT s.*, l.TenLoai FROM Sach s LEFT JOIN LoaiSach l ON s.MaLoai = l.MaLoai";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Sach s = new Sach();
                s.setMaSach(rs.getInt("MaSach"));
                s.setMaLoai(rs.getInt("MaLoai"));
                s.setTenSach(rs.getString("TenSach"));
                s.setMoTa(rs.getString("MoTa"));
                s.setGiaThue(rs.getDouble("GiaThue"));
                s.setTenLoai(rs.getString("TenLoai"));

                s.setAnhBia(safeAnhBia(rs.getString("AnhBia")));

                list.add(s);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return list;
    }

    //============================
    // 2. Lấy sách theo ID
    //============================
    public Sach getSachById(int maSach) {
        Connection conn = DBConnection.getConnection();
        Sach s = null;

        try {
            String sql = "SELECT s.*, l.TenLoai FROM Sach s LEFT JOIN LoaiSach l ON s.MaLoai = l.MaLoai WHERE s.MaSach=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, maSach);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                s = new Sach();
                s.setMaSach(rs.getInt("MaSach"));
                s.setMaLoai(rs.getInt("MaLoai"));
                s.setTenSach(rs.getString("TenSach"));
                s.setMoTa(rs.getString("MoTa"));
                s.setGiaThue(rs.getDouble("GiaThue"));
                s.setTenLoai(rs.getString("TenLoai"));
                s.setAnhBia(safeAnhBia(rs.getString("AnhBia")));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }

        return s;
    }

    //============================
    // 3. Thêm sách
    //============================
    public boolean addSach(Sach sach) {
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "INSERT INTO Sach(MaLoai, TenSach, MoTa, GiaThue, AnhBia) VALUES(?,?,?,?,?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, sach.getMaLoai());
            ps.setString(2, sach.getTenSach());
            ps.setString(3, sach.getMoTa());
            ps.setDouble(4, sach.getGiaThue());
            ps.setString(5, sach.getAnhBia());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return false;
    }

    //============================
    // 4. Cập nhật sách
    //============================
    public boolean updateSach(Sach sach) {
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "UPDATE Sach SET MaLoai=?, TenSach=?, MoTa=?, GiaThue=?, AnhBia=? WHERE MaSach=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setInt(1, sach.getMaLoai());
            ps.setString(2, sach.getTenSach());
            ps.setString(3, sach.getMoTa());
            ps.setDouble(4, sach.getGiaThue());
            ps.setString(5, sach.getAnhBia());
            ps.setInt(6, sach.getMaSach());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return false;
    }

    //============================
    // 5. Xóa sách
    //============================
    public boolean deleteSach(int maSach) {
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "DELETE FROM Sach WHERE MaSach=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, maSach);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return false;
    }

    //============================
    // 6. Tìm kiếm theo tên
    //============================
    public List<Sach> searchSachByTen(String keyword) {
        List<Sach> list = new ArrayList<>();
        Connection conn = DBConnection.getConnection();

        try {
            String sql = "SELECT s.*, l.TenLoai FROM Sach s LEFT JOIN LoaiSach l ON s.MaLoai=l.MaLoai WHERE s.TenSach LIKE ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + keyword + "%");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Sach s = new Sach();
                s.setMaSach(rs.getInt("MaSach"));
                s.setMaLoai(rs.getInt("MaLoai"));
                s.setTenSach(rs.getString("TenSach"));
                s.setMoTa(rs.getString("MoTa"));
                s.setGiaThue(rs.getDouble("GiaThue"));
                s.setTenLoai(rs.getString("TenLoai"));
                s.setAnhBia(safeAnhBia(rs.getString("AnhBia")));

                list.add(s);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }

        return list;
    }

    //============================
    // 7. Tìm kiếm nâng cao
    //============================
    public List<Sach> searchSachAdvanced(String keyword, Integer maLoai) {
        List<Sach> list = new ArrayList<>();
        Connection conn = DBConnection.getConnection();

        try {
            StringBuilder sql = new StringBuilder(
                "SELECT s.*, l.TenLoai FROM Sach s LEFT JOIN LoaiSach l ON s.MaLoai = l.MaLoai WHERE 1=1"
            );

            if (keyword != null && !keyword.trim().isEmpty()) {
                sql.append(" AND s.TenSach LIKE ?");
            }
            if (maLoai != null && maLoai > 0) {
                sql.append(" AND s.MaLoai = ?");
            }

            sql.append(" ORDER BY s.TenSach");

            PreparedStatement ps = conn.prepareStatement(sql.toString());
            int index = 1;

            if (keyword != null && !keyword.trim().isEmpty()) {
                ps.setString(index++, "%" + keyword + "%");
            }
            if (maLoai != null && maLoai > 0) {
                ps.setInt(index++, maLoai);
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Sach s = new Sach();
                s.setMaSach(rs.getInt("MaSach"));
                s.setMaLoai(rs.getInt("MaLoai"));
                s.setTenSach(rs.getString("TenSach"));
                s.setMoTa(rs.getString("MoTa"));
                s.setGiaThue(rs.getDouble("GiaThue"));
                s.setTenLoai(rs.getString("TenLoai"));
                s.setAnhBia(safeAnhBia(rs.getString("AnhBia")));
                list.add(s);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }

        return list;
    }


    //============================
    // 8. Sách nổi bật (TOP 12)
    //============================
    public List<Sach> getSachNoiBat() {
        List<Sach> list = new ArrayList<>();
        Connection conn = DBConnection.getConnection();

        try {
            String sql = "SELECT s.*, l.TenLoai FROM Sach s LEFT JOIN LoaiSach l ON s.MaLoai=l.MaLoai ORDER BY s.MaSach DESC LIMIT 12";
            PreparedStatement ps = conn.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Sach s = new Sach();
                s.setMaSach(rs.getInt("MaSach"));
                s.setMaLoai(rs.getInt("MaLoai"));
                s.setTenSach(rs.getString("TenSach"));
                s.setMoTa(rs.getString("MoTa"));
                s.setGiaThue(rs.getDouble("GiaThue"));
                s.setTenLoai(rs.getString("TenLoai"));
                s.setAnhBia(safeAnhBia(rs.getString("AnhBia")));
                list.add(s);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}
