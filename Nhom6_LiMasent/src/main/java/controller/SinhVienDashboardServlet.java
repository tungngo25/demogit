package controller;

import dao.SachDAO;
import dao.LoaiSachDAO;
import model.Sach;
import model.LoaiSach;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/sinhvien/dashboard")
public class SinhVienDashboardServlet extends HttpServlet {
    private SachDAO sachDAO = new SachDAO();
    private LoaiSachDAO loaiSachDAO = new LoaiSachDAO();
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        
        String action = req.getParameter("action");
        String keyword = req.getParameter("keyword");
        String maLoaiStr = req.getParameter("maLoai");
        
        List<Sach> listSach;
        
        // Xử lý tìm kiếm
        if ("search".equals(action)) {
            if (maLoaiStr != null && !maLoaiStr.isEmpty() && !maLoaiStr.equals("0")) {
                Integer maLoai = Integer.parseInt(maLoaiStr);
                listSach = sachDAO.searchSachAdvanced(keyword, maLoai);
            } else {
                if (keyword != null && !keyword.trim().isEmpty()) {
                    listSach = sachDAO.searchSachByTen(keyword);
                } else {
                    listSach = sachDAO.getAllSach();
                }
            }
            req.setAttribute("keyword", keyword);
            req.setAttribute("selectedMaLoai", maLoaiStr);
        } else {
            listSach = sachDAO.getAllSach();
        }
        
        List<LoaiSach> listLoai = loaiSachDAO.getAllLoaiSach();
        req.setAttribute("listSach", listSach);
        req.setAttribute("listLoai", listLoai);
        req.getRequestDispatcher("/sinhvien/index.jsp").forward(req, resp);
    }
}