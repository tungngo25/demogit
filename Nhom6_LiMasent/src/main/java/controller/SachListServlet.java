package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import dao.SachDAO;
import model.Sach;

@WebServlet("/sinhvien/listsach")
public class SachListServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private SachDAO sachDao = new SachDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        List<Sach> newBooks = sachDao.getSachNoiBat();
        request.setAttribute("newBooks", newBooks);

        // Tất cả sách
        List<Sach> hotBooks = sachDao.getAllSach();
        request.setAttribute("hotBooks", hotBooks);

        // Chuyển đến JSP hiển thị
        request.getRequestDispatcher("/sinhvien/books.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
