	package dao;
	
	import model.SinhVien;
	import java.sql.*;
	import java.util.ArrayList;
	import java.util.List;
	
	public class SinhVienDAO {
	    
	    // Đăng nhập sinh viên
	    public SinhVien login(String username, String password) {
	        Connection conn = DBConnection.getConnection();
	        SinhVien sv = null;
	        try {
	            String sql = "SELECT * FROM SinhVien WHERE Username=? AND Password=?";
	            PreparedStatement ps = conn.prepareStatement(sql);
	            ps.setString(1, username);
	            ps.setString(2, password);
	            ResultSet rs = ps.executeQuery();
	            
	            if (rs.next()) {
	                sv = new SinhVien();
	                sv.setMaSV(rs.getInt("MaSV"));
	                sv.setHoTen(rs.getString("HoTen"));
	                sv.setNamSinh(rs.getInt("NamSinh"));
	                sv.setUsername(rs.getString("Username"));
	            }
	        } catch (SQLException e) {
	            e.printStackTrace();
	        } finally {
	            DBConnection.closeConnection(conn);
	        }
	        return sv;
	    }
	    
	    // Lấy tất cả sinh viên
	    public List<SinhVien> getAllSinhVien() {
	        List<SinhVien> list = new ArrayList<>();
	        Connection conn = DBConnection.getConnection();
	        try {
	            String sql = "SELECT * FROM SinhVien";
	            Statement stmt = conn.createStatement();
	            ResultSet rs = stmt.executeQuery(sql);
	            
	            while (rs.next()) {
	                SinhVien sv = new SinhVien();
	                sv.setMaSV(rs.getInt("MaSV"));
	                sv.setHoTen(rs.getString("HoTen"));
	                sv.setNamSinh(rs.getInt("NamSinh"));
	                sv.setUsername(rs.getString("Username"));
	                list.add(sv);
	            }
	        } catch (SQLException e) {
	            e.printStackTrace();
	        } finally {
	            DBConnection.closeConnection(conn);
	        }
	        return list;
	    }
	    
	    // Thêm sinh viên mới
	    public boolean addSinhVien(SinhVien sv) {
	        Connection conn = DBConnection.getConnection();
	        try {
	            String sql = "INSERT INTO SinhVien(HoTen, NamSinh, Username, Password) VALUES(?,?,?,?)";
	            PreparedStatement ps = conn.prepareStatement(sql);
	            ps.setString(1, sv.getHoTen());
	            ps.setInt(2, sv.getNamSinh());
	            ps.setString(3, sv.getUsername());
	            ps.setString(4, sv.getPassword());
	            return ps.executeUpdate() > 0;
	        } catch (SQLException e) {
	            e.printStackTrace();
	            return false;
	        } finally {
	            DBConnection.closeConnection(conn);
	        }
	    }
	    
	    // Cập nhật sinh viên
	    public boolean updateSinhVien(SinhVien sv) {
	        Connection conn = DBConnection.getConnection();
	        try {
	            String sql = "UPDATE SinhVien SET HoTen=?, NamSinh=?, Username=? WHERE MaSV=?";
	            PreparedStatement ps = conn.prepareStatement(sql);
	            ps.setString(1, sv.getHoTen());
	            ps.setInt(2, sv.getNamSinh());
	            ps.setString(3, sv.getUsername());
	            ps.setInt(4, sv.getMaSV());
	            return ps.executeUpdate() > 0;
	        } catch (SQLException e) {
	            e.printStackTrace();
	            return false;
	        } finally {
	            DBConnection.closeConnection(conn);
	        }
	    }
	    
	    // Lấy sinh viên theo ID
	    public SinhVien getSinhVienById(int maSV) {
	        Connection conn = DBConnection.getConnection();
	        SinhVien sv = null;
	        try {
	            String sql = "SELECT * FROM SinhVien WHERE MaSV=?";
	            PreparedStatement ps = conn.prepareStatement(sql);
	            ps.setInt(1, maSV);
	            ResultSet rs = ps.executeQuery();
	            
	            if (rs.next()) {
	                sv = new SinhVien();
	                sv.setMaSV(rs.getInt("MaSV"));
	                sv.setHoTen(rs.getString("HoTen"));
	                sv.setNamSinh(rs.getInt("NamSinh"));
	                sv.setUsername(rs.getString("Username"));
	            }
	        } catch (SQLException e) {
	            e.printStackTrace();
	        } finally {
	            DBConnection.closeConnection(conn);
	        }
	        return sv;
	    }
	    
	    // Xóa sinh viên
	    public boolean deleteSinhVien(int maSV) {
	        Connection conn = DBConnection.getConnection();
	        try {
	            String sql = "DELETE FROM SinhVien WHERE MaSV=?";
	            PreparedStatement ps = conn.prepareStatement(sql);
	            ps.setInt(1, maSV);
	            return ps.executeUpdate() > 0;
	        } catch (SQLException e) {
	            e.printStackTrace();
	            return false;
	        } finally {
	            DBConnection.closeConnection(conn);
	        }
	    }
	 // Tìm kiếm sinh viên theo tên hoặc username
	    public List<SinhVien> searchSinhVien(String keyword) {
	        List<SinhVien> list = new ArrayList<>();
	        Connection conn = DBConnection.getConnection();
	        
	        try {
	            String sql = "SELECT * FROM SinhVien WHERE HoTen LIKE ? OR Username LIKE ?";
	            PreparedStatement ps = conn.prepareStatement(sql);
	            ps.setString(1, "%" + keyword + "%");
	            ps.setString(2, "%" + keyword + "%");

	            ResultSet rs = ps.executeQuery();

	            while (rs.next()) {
	                SinhVien sv = new SinhVien();
	                sv.setMaSV(rs.getInt("MaSV"));
	                sv.setHoTen(rs.getString("HoTen"));
	                sv.setNamSinh(rs.getInt("NamSinh"));
	                sv.setUsername(rs.getString("Username"));
	                list.add(sv);
	            }

	        } catch (SQLException e) {
	            e.printStackTrace();
	        } finally {
	            DBConnection.closeConnection(conn);
	        }

	        return list;
	    }

	}