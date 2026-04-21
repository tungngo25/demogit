package dao;

import model.LoaiSach;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LoaiSachDAO {
    
    public List<LoaiSach> getAllLoaiSach() {
        List<LoaiSach> list = new ArrayList<>();
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "SELECT * FROM LoaiSach";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);
            
            while (rs.next()) {
                LoaiSach ls = new LoaiSach();
                ls.setMaLoai(rs.getInt("MaLoai"));
                ls.setTenLoai(rs.getString("TenLoai"));
                list.add(ls);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return list;
    }
    
    public boolean addLoaiSach(LoaiSach loaiSach) {
        Connection conn = DBConnection.getConnection();
        try {
            String sql = "INSERT INTO LoaiSach(TenLoai) VALUES(?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, loaiSach.getTenLoai());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            DBConnection.closeConnection(conn);
        }
    }
}