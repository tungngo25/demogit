package controller;

import dao.SinhVienDAO;
import dao.ThuThuDAO;
import model.SinhVien;
import model.ThuThu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        req.getRequestDispatcher("sinhvien/index.jsp").forward(req, resp);
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
    	req.setCharacterEncoding("UTF-8");

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        HttpSession session = req.getSession();

        // 1️⃣ Thử đăng nhập thủ thư trước
        ThuThuDAO thuThuDAO = new ThuThuDAO();
        ThuThu thuThu = thuThuDAO.login(username, password);

        if (thuThu != null) {
            session.setAttribute("user", thuThu);
            session.setAttribute("fullName", thuThu.getHoTen());
            session.setAttribute("userType", "thuthu");
            resp.sendRedirect(req.getContextPath() + "/thuthu/dashboard");
            return;
        }

        // 2️⃣ Không phải thủ thư → thử đăng nhập sinh viên
        SinhVienDAO sinhVienDAO = new SinhVienDAO();
        SinhVien sinhVien = sinhVienDAO.login(username, password);

        if (sinhVien != null) {
            session.setAttribute("user", sinhVien);
            session.setAttribute("userType", "sinhVien");
            session.setAttribute("fullName", sinhVien.getHoTen());
            resp.sendRedirect(req.getContextPath() + "/sinhvien/dashboard");
            return;
        }

        // 3️⃣ Sai cả hai → trả về login.jsp với message
        req.setAttribute("errorMessage", "Sai tên đăng nhập hoặc mật khẩu!");
        req.getRequestDispatcher("Login.jsp").forward(req, resp);
    }
}