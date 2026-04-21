package controller;

import dao.*;
import model.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/thuthu/phieumuon")
public class PhieuMuonServlet extends HttpServlet {
    private PhieuMuonDAO phieuMuonDAO = new PhieuMuonDAO();
    private SinhVienDAO SinhVienDAO = new SinhVienDAO();
    private SachDAO sachDAO = new SachDAO();
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        
        String action = req.getParameter("action");
        if (action == null) action = "list";
        
        switch (action) {
            case "list":
                listPhieuMuon(req, resp);
                break;
            case "trasach":
                traSach(req, resp);
                break;
            case "delete":
                deletePhieuMuon(req, resp);
                break;
            case "search":
                searchPhieuMuon(req, resp);
                break;     
            default:
                listPhieuMuon(req, resp);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        
        addPhieuMuon(req, resp);
    }
    
    private void listPhieuMuon(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        List<PhieuMuon> listPM = phieuMuonDAO.getAllPhieuMuon();
        List<SinhVien> listSV = SinhVienDAO.getAllSinhVien();
        List<Sach> listSach = sachDAO.getAllSach();
        
        req.setAttribute("listPM", listPM);
        req.setAttribute("listSV", listSV);
        req.setAttribute("listSach", listSach);
        req.getRequestDispatcher("/thuthu/phieumuon.jsp").forward(req, resp);
    }
    
    private void addPhieuMuon(HttpServletRequest req, HttpServletResponse resp) 
            throws IOException {
        HttpSession session = req.getSession();
        ThuThu thuThu = (ThuThu) session.getAttribute("user");
        
        int maSV = Integer.parseInt(req.getParameter("maSV"));
        int maSach = Integer.parseInt(req.getParameter("maSach"));
        
        // Lấy giá thuê từ sách
        Sach sach = sachDAO.getSachById(maSach);
        
        PhieuMuon pm = new PhieuMuon();
        pm.setMaSV(maSV);
        pm.setMaSach(maSach);
        pm.setMaTT(thuThu.getMaTT());
        pm.setNgay(new Date(System.currentTimeMillis()));
        pm.setTraSach(false);
        pm.setTienThue(sach.getGiaThue());
        
        if (phieuMuonDAO.addPhieuMuon(pm)) {
            resp.sendRedirect(req.getContextPath() + "/thuthu/phieumuon?success=add");
        } else {
            resp.sendRedirect(req.getContextPath() + "/thuthu/phieumuon?error=add");
        }
    }
    
    private void traSach(HttpServletRequest req, HttpServletResponse resp) 
            throws IOException {
        int maPM = Integer.parseInt(req.getParameter("id"));
        
        if (phieuMuonDAO.updateTraSach(maPM, true)) {
            resp.sendRedirect(req.getContextPath() + "/thuthu/phieumuon?success=return");
        } else {
            resp.sendRedirect(req.getContextPath() + "/thuthu/phieumuon?error=return");
        }
    }
    
    private void deletePhieuMuon(HttpServletRequest req, HttpServletResponse resp) 
            throws IOException {
        int maPM = Integer.parseInt(req.getParameter("id"));
        
        if (phieuMuonDAO.deletePhieuMuon(maPM)) {
            resp.sendRedirect(req.getContextPath() + "/thuthu/phieumuon?success=delete");
        } else {
            resp.sendRedirect(req.getContextPath() + "/thuthu/phieumuon?error=delete");
        }
    }

    // Thêm hàm xử lý search bên dưới
    private void searchPhieuMuon(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        String status = req.getParameter("status");
        
        List<PhieuMuon> listPM = phieuMuonDAO.searchPhieuMuon(keyword, status);
        List<SinhVien> listSV = SinhVienDAO.getAllSinhVien();
        List<Sach> listSach = sachDAO.getAllSach();
        
        req.setAttribute("listPM", listPM);
        req.setAttribute("listSV", listSV);
        req.setAttribute("listSach", listSach);
        
        // Giữ lại giá trị đã nhập để hiển thị trên form
        req.setAttribute("keyword", keyword);
        req.setAttribute("status", status);
        
        req.getRequestDispatcher("/thuthu/phieumuon.jsp").forward(req, resp);
    }
    
}