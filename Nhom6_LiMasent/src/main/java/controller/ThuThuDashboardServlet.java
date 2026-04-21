package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import java.util.Map;

import dao.ThongKeDAO;

@WebServlet("/thuthu/dashboard")
public class ThuThuDashboardServlet extends HttpServlet {
	 private ThongKeDAO thongKeDAO = new ThongKeDAO();
	    
	    @Override
	    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
	            throws ServletException, IOException {
	        req.setCharacterEncoding("UTF-8");
	        resp.setCharacterEncoding("UTF-8");
	        
	        // Lấy các số liệu tổng quan
	        int tongSoSach = thongKeDAO.getTongSoSach();
	        int tongSoSinhVien = thongKeDAO.getTongSoSinhVien();
	        int tongSoPhieuMuon = thongKeDAO.getTongSoPhieuMuon();
	        int soSachDangMuon = thongKeDAO.getSoSachDangMuon();
	        double tongDoanhThu = thongKeDAO.getTongDoanhThu();
	       
	        
	        // Set attributes
	        req.setAttribute("tongSoSach", tongSoSach);
	        req.setAttribute("tongSoSinhVien", tongSoSinhVien);
	        req.setAttribute("tongSoPhieuMuon", tongSoPhieuMuon);
	        req.setAttribute("soSachDangMuon", soSachDangMuon);
	        req.setAttribute("tongDoanhThu", tongDoanhThu);
	        
	     
	        
	        req.getRequestDispatcher("/thuthu/dashboard.jsp").forward(req, resp);

	    }
	
}