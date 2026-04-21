package dao;

import model.ThuThu;
import java.sql.*;

public class ThuThuDAO {
    
    public ThuThu login(String username, String password) {
        Connection conn = DBConnection.getConnection();
        ThuThu tt = null;
        try {
            String sql = "SELECT * FROM ThuThu WHERE Username=? AND Password=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                tt = new ThuThu();
                tt.setMaTT(rs.getString("MaTT"));
                tt.setHoTen(rs.getString("HoTen"));
                tt.setUsername(rs.getString("Username"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return tt;
    }
    
    public ThuThu getThuThuByUsername(String username) {
        Connection conn = DBConnection.getConnection();
        ThuThu tt = null;
        try {
            String sql = "SELECT * FROM ThuThu WHERE Username=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                tt = new ThuThu();
                tt.setMaTT(rs.getString("MaTT"));
                tt.setHoTen(rs.getString("HoTen"));
                tt.setUsername(rs.getString("Username"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        return tt;
    }
}