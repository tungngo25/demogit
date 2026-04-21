package controller;

import dao.SinhVienDAO;
import model.SinhVien;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/thuthu/sinhvien")
public class SinhVienServlet extends HttpServlet {
    private SinhVienDAO sinhVienDAO = new SinhVienDAO();
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        
        String action = req.getParameter("action");
        if (action == null) action = "list";
        
        switch (action) {
            case "list":
                listSinhVien(req, resp);
                break;
            case "delete":
                deleteSinhVien(req, resp);
                break;
            case "search":
                searchSinhVien(req, resp);
                break;
            default:
                listSinhVien(req, resp);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        
        String action = req.getParameter("action");
        
        if ("add".equals(action)) {
            addSinhVien(req, resp);
        } else if ("update".equals(action)) {
            updateSinhVien(req, resp);
        } else if ("search".equals(action)) {
            searchSinhVien(req, resp);
        }
    }
    
    private void listSinhVien(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        List<SinhVien> listSV = sinhVienDAO.getAllSinhVien();
        req.setAttribute("listSV", listSV);
        req.getRequestDispatcher("/thuthu/sinhvien.jsp").forward(req, resp);
    }

    private void searchSinhVien(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        String keyword = req.getParameter("keyword");

        List<SinhVien> result = sinhVienDAO.searchSinhVien(keyword);

        req.setAttribute("listSV", result);
        req.setAttribute("keyword", keyword);

        req.getRequestDispatcher("/thuthu/sinhvien.jsp").forward(req, resp);
    }
    
    private void addSinhVien(HttpServletRequest req, HttpServletResponse resp) 
            throws IOException {
        String hoTen = req.getParameter("hoTen");
        int namSinh = Integer.parseInt(req.getParameter("namSinh"));
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        
        SinhVien sv = new SinhVien();
        sv.setHoTen(hoTen);
        sv.setNamSinh(namSinh);
        sv.setUsername(username);
        sv.setPassword(password);
        
        if (sinhVienDAO.addSinhVien(sv)) {
            resp.sendRedirect(req.getContextPath() + "/thuthu/sinhvien?success=add");
        } else {
            resp.sendRedirect(req.getContextPath() + "/thuthu/sinhvien?error=add");
        }
    }
    
    private void updateSinhVien(HttpServletRequest req, HttpServletResponse resp) 
            throws IOException {
        int maSV = Integer.parseInt(req.getParameter("maSV"));
        String hoTen = req.getParameter("hoTen");
        int namSinh = Integer.parseInt(req.getParameter("namSinh"));
        String username = req.getParameter("username");
        
        SinhVien sv = new SinhVien();
        sv.setMaSV(maSV);
        sv.setHoTen(hoTen);
        sv.setNamSinh(namSinh);
        sv.setUsername(username);
        
        if (sinhVienDAO.updateSinhVien(sv)) {
            resp.sendRedirect(req.getContextPath() + "/thuthu/sinhvien?success=update");
        } else {
            resp.sendRedirect(req.getContextPath() + "/thuthu/sinhvien?error=update");
        }
    }
    
    private void deleteSinhVien(HttpServletRequest req, HttpServletResponse resp) 
            throws IOException {
        int maSV = Integer.parseInt(req.getParameter("id"));
        
        if (sinhVienDAO.deleteSinhVien(maSV)) {
            resp.sendRedirect(req.getContextPath() + "/thuthu/sinhvien?success=delete");
        } else {
            resp.sendRedirect(req.getContextPath() + "/thuthu/sinhvien?error=delete");
        }
    }
}
