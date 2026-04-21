package controller;

import dao.ThongKeDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/thuthu/thongke")
public class ThongKeServlet extends HttpServlet {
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
        
        // Lấy dữ liệu thống kê chi tiết
        List<Map<String, Object>> top5Sach = thongKeDAO.getTop5SachMuonNhieu();
        List<Map<String, Object>> top5SinhVien = thongKeDAO.getTop5SinhVienMuonNhieu();
        List<Map<String, Object>> thongKeLoaiSach = thongKeDAO.getThongKeTheoLoaiSach();
        List<Map<String, Object>> thongKeThang = thongKeDAO.getThongKeTheoThang();
        List<Map<String, Object>> sachChuaMuon = thongKeDAO.getSachChuaDuocMuon();
        
        // Set attributes
        req.setAttribute("tongSoSach", tongSoSach);
        req.setAttribute("tongSoSinhVien", tongSoSinhVien);
        req.setAttribute("tongSoPhieuMuon", tongSoPhieuMuon);
        req.setAttribute("soSachDangMuon", soSachDangMuon);
        req.setAttribute("tongDoanhThu", tongDoanhThu);
        
        req.setAttribute("top5Sach", top5Sach);
        req.setAttribute("top5SinhVien", top5SinhVien);
        req.setAttribute("thongKeLoaiSach", thongKeLoaiSach);
        req.setAttribute("thongKeThang", thongKeThang);
        req.setAttribute("sachChuaMuon", sachChuaMuon);
        
        req.getRequestDispatcher("/thuthu/thongke.jsp").forward(req, resp);
    }
}