package controller;

import dao.*;
import model.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/sinhvien/lichsu")
public class MuonSachServlet extends HttpServlet {
    private PhieuMuonDAO phieuMuonDAO = new PhieuMuonDAO();
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        SinhVien SinhVien = (SinhVien) session.getAttribute("user");
        
        if (SinhVien != null) {
            List<PhieuMuon> listPM = phieuMuonDAO.getPhieuMuonBySinhVien(SinhVien.getMaSV());
            req.setAttribute("listPM", listPM);
        }
        
        req.getRequestDispatcher("/sinhvien/LichSu.jsp").forward(req, resp);
    }
}