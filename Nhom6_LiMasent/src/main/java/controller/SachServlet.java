package controller;

import dao.SachDAO;
import dao.LoaiSachDAO;
import model.Sach;
import model.LoaiSach;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.util.List;

@WebServlet("/thuthu/sach")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
    maxFileSize = 1024 * 1024 * 100,       // 10MB
    maxRequestSize = 1024 * 1024 * 50     // 50MB
)
public class SachServlet extends HttpServlet {
    private SachDAO sachDAO = new SachDAO();
    private LoaiSachDAO loaiSachDAO = new LoaiSachDAO();
    
    private static final String UPLOAD_DIR = "uploads/book-covers";
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        
        String action = req.getParameter("action");
        
        if (action == null) {
            action = "list";
        }
        
        switch (action) {
            case "list":
                listSach(req, resp);
                break;
            case "search":
                searchSach(req, resp);
                break;
            case "delete":
                deleteSach(req, resp);
                break;
            case "edit":
                showEditForm(req, resp);
                break;
            default:
                listSach(req, resp);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        
        String action = req.getParameter("action");
        
        if ("add".equals(action)) {
            addSach(req, resp);
        } else if ("update".equals(action)) {
            updateSach(req, resp);
        }
    }
    
    private void listSach(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        List<Sach> listSach = sachDAO.getAllSach();
        List<LoaiSach> listLoai = loaiSachDAO.getAllLoaiSach();
        req.setAttribute("listSach", listSach);
        req.setAttribute("listLoai", listLoai);
        req.getRequestDispatcher("/thuthu/sach.jsp").forward(req, resp);
    }
    
    private void searchSach(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        String maLoaiStr = req.getParameter("maLoai");
        
        List<Sach> listSach;
        
        // Tìm kiếm nâng cao nếu có loại sách
        if (maLoaiStr != null && !maLoaiStr.isEmpty() && !maLoaiStr.equals("0")) {
            Integer maLoai = Integer.parseInt(maLoaiStr);
            listSach = sachDAO.searchSachAdvanced(keyword, maLoai);
        } else {
            // Tìm kiếm đơn giản theo tên
            if (keyword != null && !keyword.trim().isEmpty()) {
                listSach = sachDAO.searchSachByTen(keyword);
            } else {
                listSach = sachDAO.getAllSach();
            }
        }
        
        List<LoaiSach> listLoai = loaiSachDAO.getAllLoaiSach();
        req.setAttribute("listSach", listSach);
        req.setAttribute("listLoai", listLoai);
        req.setAttribute("keyword", keyword);
        req.setAttribute("selectedMaLoai", maLoaiStr);
        req.getRequestDispatcher("/thuthu/sach.jsp").forward(req, resp);
    }
    //Thêm sách
    private void addSach(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {

        String tenSach = req.getParameter("tenSach");
        int maLoai = Integer.parseInt(req.getParameter("maLoai"));
        String moTa = req.getParameter("moTa");
        double giaThue = Double.parseDouble(req.getParameter("giaThue"));

        // 👉 Lấy ảnh upload từ form
        Part filePart = req.getPart("anhBia");
        String fileName = null;

        if (filePart != null && filePart.getSize() > 0) {

            // thư mục uploads/book-covers
            String uploadPath = req.getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();
            String filePath = uploadPath + File.separator + fileName;

            filePart.write(filePath); // 👉 Lưu file vào thư mục
        }

        // 👉 Lưu vào DB
        Sach sach = new Sach();
        sach.setTenSach(tenSach);
        sach.setMaLoai(maLoai);
        sach.setMoTa(moTa);
        sach.setGiaThue(giaThue);
        sach.setAnhBia(fileName != null ? UPLOAD_DIR + "/" + fileName : null);

        if (sachDAO.addSach(sach)) {
            resp.sendRedirect(req.getContextPath() + "/thuthu/sach?success=add");
        } else {
            resp.sendRedirect(req.getContextPath() + "/thuthu/sach?error=add");
        }
    }

    
    private void updateSach(HttpServletRequest req, HttpServletResponse resp) 
            throws IOException {
        int maSach = Integer.parseInt(req.getParameter("maSach"));
        String tenSach = req.getParameter("tenSach");
        int maLoai = Integer.parseInt(req.getParameter("maLoai"));
        String moTa = req.getParameter("moTa");
        double giaThue = Double.parseDouble(req.getParameter("giaThue"));
        
        Sach sach = new Sach();
        sach.setMaSach(maSach);
        sach.setTenSach(tenSach);
        sach.setMaLoai(maLoai);
        sach.setMoTa(moTa);
        sach.setGiaThue(giaThue);
        
        if (sachDAO.updateSach(sach)) {
            resp.sendRedirect(req.getContextPath() + "/thuthu/sach?success=update");
        } else {
            resp.sendRedirect(req.getContextPath() + "/thuthu/sach?error=update");
        }
    }
    
    private void deleteSach(HttpServletRequest req, HttpServletResponse resp) 
            throws IOException {
        int maSach = Integer.parseInt(req.getParameter("id"));
        
        if (sachDAO.deleteSach(maSach)) {
            resp.sendRedirect(req.getContextPath() + "/thuthu/sach?success=delete");
        } else {
            resp.sendRedirect(req.getContextPath() + "/thuthu/sach?error=delete");
        }
    }
    
    private void showEditForm(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        int maSach = Integer.parseInt(req.getParameter("id"));
        Sach sach = sachDAO.getSachById(maSach);
        req.setAttribute("sach", sach);
        req.getRequestDispatcher("/thuthu/sach-edit.jsp").forward(req, resp);
    }
}