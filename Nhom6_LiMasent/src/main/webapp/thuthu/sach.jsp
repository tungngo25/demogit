<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.*, java.util.List" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%
    // --- KIỂM TRA ĐĂNG NHẬP ---
    ThuThu thuThu = (ThuThu) session.getAttribute("user");
    if (thuThu == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Sách - LiMasent Admin</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --sidebar-width: 280px;
            --main-bg: #f4f7fc;
            --bs-blue-rgb: 13, 110, 253;
        }
        
        body { 
            background-color: var(--main-bg);
            font-family: 'Poppins', sans-serif;
        }

        /* Sidebar */
        .sidebar { position: fixed; top: 0; left: 0; bottom: 0; width: var(--sidebar-width); background-color: #ffffff; border-right: 1px solid #e7e7e7; padding: 20px; display: flex; flex-direction: column; z-index: 1000; }
        .sidebar-header { font-size: 1.8rem; font-weight: 700; color: #0d6efd; text-align: center; margin-bottom: 2rem; }
        .sidebar .nav-link { color: #555; font-weight: 500; padding: 12px 15px; border-radius: 8px; margin-bottom: 5px; transition: 0.2s; }
        .sidebar .nav-link.active { color: #0d6efd; background-color: #e6f0ff; font-weight: 600; }
        .sidebar .nav-link:hover:not(.active) { color: #333; background-color: #f8f9fa; }
        .sidebar .nav-link i { width: 25px; margin-right: 10px; }

        /* Main Layout */
        .main-wrapper { margin-left: var(--sidebar-width); padding: 0; }
        .main-content { padding: 30px; }

        /* Navbar */
        .top-navbar { background-color: #ffffff; border-bottom: 1px solid #e7e7e7; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; position: sticky; top: 0; z-index: 999; box-shadow: 0 2px 10px rgba(0,0,0,0.03); }
        .top-navbar .dropdown-toggle::after { display: none; }

        /* Custom Table */
        .table-custom { background-color: #ffffff; border-radius: 12px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        .table-custom thead { background-color: #f8f9fa; }
        .table-custom th { font-weight: 600; color: #333; }
        .table-action-btn { width: 35px; height: 35px; display: inline-flex; align-items: center; justify-content: center; border-radius: 8px; }
        
        .book-cover-sm {
            width: 45px; height: 65px; object-fit: cover; border-radius: 4px; border: 1px solid #eee;
        }
        .book-desc-truncate {
            max-width: 250px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; color: #666; font-size: 0.9rem;
        }
        
        /* Preview Image in Modal */
        #edit_preview_img {
            max-width: 100px; max-height: 140px; border-radius: 4px; display: none; margin-top: 10px; border: 1px solid #ddd;
        }
    </style>
</head>
<body>

    <nav class="sidebar">
        <div>
            <div class="sidebar-header"><i class="fa-solid fa-book-open-reader"></i>LiMasent</div>
            <ul class="nav flex-column">
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/thuthu/dashboard"><i class="fa-solid fa-house"></i> Trang chủ</a></li>
                <li class="nav-item"><a class="nav-link active" href="<%= request.getContextPath() %>/thuthu/sach"><i class="fa-solid fa-book"></i> Quản lý Sách</a></li>
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/thuthu/sinhvien"><i class="fa-solid fa-users"></i> Quản lý Sinh viên</a></li>
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/thuthu/phieumuon"><i class="fa-solid fa-right-left"></i> Quản lý Mượn/Trả</a></li>
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/thuthu/thongke"><i class="fa-solid fa-chart-pie"></i> Báo cáo Thống kê</a></li>
            </ul>
        </div>
    </nav>

    <div class="main-wrapper">
        <nav class="top-navbar">
            <h5 class="mb-0 text-muted d-none d-md-block">Hệ thống quản lý thư viện</h5>
            <ul class="navbar-nav ms-auto d-flex flex-row align-items-center">
                <li class="nav-item dropdown">
                    <a class="nav-link d-flex align-items-center dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="fa-regular fa-circle-user me-3"></i>
                        <div class="d-none d-lg-block">
                            <span class="fw-semibold"><%= thuThu.getHoTen() %></span>
                            <small class="d-block text-muted">Thủ thư</small>
                        </div>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end shadow-lg border-0">
                        <li><a class="dropdown-item text-danger" href="<%= request.getContextPath() %>/logout"><i class="fa-solid fa-arrow-right-from-bracket me-2"></i> Đăng xuất</a></li>
                    </ul>
                </li>
            </ul>
        </nav>
        
        <main class="main-content">
            
            <nav aria-label="breadcrumb" class="mb-3">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="#">Trang chủ</a></li>
                    <li class="breadcrumb-item active" aria-current="page">Quản lý Sách</li>
                </ol>
            </nav>

            <% if (request.getParameter("success") != null) { %>
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="fa-solid fa-check-circle me-2"></i>Thao tác thành công!
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>
            <% if (request.getParameter("error") != null) { %>
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="fa-solid fa-circle-exclamation me-2"></i>Có lỗi xảy ra. Vui lòng thử lại!
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>

            <div class="d-flex justify-content-between align-items-center mb-4">
                <h1 class="h2">Danh sách Sách</h1>
                <button class="btn btn-primary btn-lg shadow-sm" data-bs-toggle="modal" data-bs-target="#addBookModal">
                    <i class="fa-solid fa-plus me-2"></i>Thêm sách mới
                </button>
            </div>

            <div class="table-custom mb-4">
                <div class="p-3">
                    <form class="row g-3 align-items-center" method="get" action="<%= request.getContextPath() %>/thuthu/sach">
                        <input type="hidden" name="action" value="search">
                        <div class="col-md-4">
                            <div class="input-group">
                                <span class="input-group-text bg-white"><i class="fa-solid fa-magnifying-glass text-muted"></i></span>
                                <input type="text" class="form-control border-start-0 ps-0" name="keyword" placeholder="Nhập tên sách..." value="${keyword}">
                            </div>
                        </div>
                        <div class="col-md-3">
                            <select class="form-select" name="maLoai">
                                <option value="0">-- Tất cả thể loại --</option>
                                <c:forEach items="${listLoai}" var="loai">
                                    <option value="${loai.maLoai}" ${selectedMaLoai == loai.maLoai ? 'selected' : ''}>
                                        ${loai.tenLoai}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-md-auto">
                            <button type="submit" class="btn btn-primary">Tìm kiếm</button>
                            <a href="<%= request.getContextPath() %>/thuthu/sach" class="btn btn-outline-secondary">Làm mới</a>
                        </div>
                    </form>
                </div>
            </div>
			<!-- Render ra data of books -->
            <div class="table-custom">
                <table class="table table-hover table-borderless align-middle mb-0">
                    <thead class="table-light">
                        <tr>
                            <th scope="col" class="ps-4">Ảnh</th>
                            <th scope="col">Tên sách</th>
                            <th scope="col">Thể loại</th>
                            <th scope="col">Mô tả</th>
                            <th scope="col">Giá thuê</th>
                            <th scope="col" class="text-center">Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty listSach}">
                                <tr>
                                    <td colspan="6" class="text-center py-5">
                                        <div class="text-muted">
                                            <i class="fa-solid fa-box-open fa-3x mb-3"></i>
                                            <p>Không tìm thấy sách nào!</p>
                                        </div>
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach items="${listSach}" var="sach">
                                    <tr>
                                        <td class="ps-4">
                                            <c:choose>
                                                <c:when test="${not empty sach.anhBia}">
                                                    <img src="<%= request.getContextPath() %>/${sach.anhBia}" alt="Bìa" class="book-cover-sm shadow-sm">
                                                </c:when>
                                                <c:otherwise>
                                                    <div class="book-cover-sm bg-light d-flex align-items-center justify-content-center border text-muted">
                                                        <i class="fa-solid fa-image"></i>
                                                    </div>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <div class="fw-bold text-dark">${sach.tenSach}</div>
                                            <small class="text-muted">Mã: #${sach.maSach}</small>
                                        </td>
                                        <td><span class="badge bg-light text-dark border">${sach.tenLoai}</span></td>
                                        <td><div class="book-desc-truncate" title="${sach.moTa}">${sach.moTa}</div></td>
                                        <td class="fw-bold text-primary">
                                            <fmt:formatNumber value="${sach.giaThue}" type="currency" currencySymbol="₫"/>
                                        </td>
                                        <td class="text-center">
                                            <button class="btn btn-warning btn-sm table-action-btn text-white me-1" 
                                                    title="Sửa"
                                                    data-bs-toggle="modal" 
                                                    data-bs-target="#editBookModal"
                                                    data-id="${sach.maSach}"
                                                    data-ten="${sach.tenSach}"
                                                    data-maloai="${sach.maLoai}"
                                                    data-mota="${sach.moTa}"
                                                    data-gia="${sach.giaThue}"
                                                    data-anh="${sach.anhBia}"
                                                    onclick="fillEditData(this)">
                                                <i class="fa-solid fa-pen"></i>
                                            </button>
                                            
                                            <button class="btn btn-danger btn-sm table-action-btn" 
                                                    title="Xóa"
                                                    data-bs-toggle="modal" 
                                                    data-bs-target="#deleteBookModal"
                                                    onclick="setDeleteUrl('${sach.maSach}')">
                                                <i class="fa-solid fa-trash"></i>
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
            
            <nav aria-label="Page navigation" class="mt-4">
                <ul class="pagination justify-content-center">
                    <li class="page-item disabled"><a class="page-link" href="#">Trước</a></li>
                    <li class="page-item active"><a class="page-link" href="#">1</a></li>
                    <li class="page-item"><a class="page-link" href="#">2</a></li>
                    <li class="page-item"><a class="page-link" href="#">Sau</a></li>
                </ul>
            </nav>
            
        </main>
    </div>
    
    <div class="modal fade" id="addBookModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fa-solid fa-book-medical text-primary me-2"></i>Thêm Sách Mới</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form method="post" action="<%= request.getContextPath() %>/thuthu/sach" enctype="multipart/form-data">
                    <div class="modal-body">
                        <input type="hidden" name="action" value="add">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Tên sách <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="tenSach" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Thể loại <span class="text-danger">*</span></label>
                                <select class="form-select" name="maLoai" required>
                                    <option value="" selected disabled>-- Chọn thể loại --</option>
                                    <c:forEach items="${listLoai}" var="loai">
                                        <option value="${loai.maLoai}">${loai.tenLoai}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-12">
                                <label class="form-label fw-bold">Mô tả</label>
                                <textarea class="form-control" name="moTa" rows="3"></textarea>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Giá thuê <span class="text-danger">*</span></label>
                                <div class="input-group">
                                    <input type="number" class="form-control" name="giaThue" step="1000" required>
                                    <span class="input-group-text">₫</span>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Ảnh bìa</label>
                                <input type="file" class="form-control" name="anhBia" accept="image/*">
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-primary">Lưu sách</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <div class="modal fade" id="editBookModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fa-solid fa-pen-to-square text-warning me-2"></i>Cập nhật Thông tin Sách</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form method="post" action="<%= request.getContextPath() %>/thuthu/sach" enctype="multipart/form-data">
                    <div class="modal-body">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="maSach" id="edit_maSach">
                        
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Tên sách <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="tenSach" id="edit_tenSach" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Thể loại <span class="text-danger">*</span></label>
                                <select class="form-select" name="maLoai" id="edit_maLoai" required>
                                    <option value="" disabled>-- Chọn thể loại --</option>
                                    <c:forEach items="${listLoai}" var="loai">
                                        <option value="${loai.maLoai}">${loai.tenLoai}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            
                            <div class="col-12">
                                <label class="form-label fw-bold">Mô tả</label>
                                <textarea class="form-control" name="moTa" id="edit_moTa" rows="3"></textarea>
                            </div>
                            
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Giá thuê (VNĐ/ngày) <span class="text-danger">*</span></label>
                                <div class="input-group">
                                    <input type="number" class="form-control" name="giaThue" id="edit_giaThue" step="1000" required>
                                    <span class="input-group-text">₫</span>
                                </div>
                            </div>
                            
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Thay đổi ảnh bìa</label>
                                <input type="file" class="form-control" name="anhBia" accept="image/*">
                                <div class="form-text">Để trống nếu muốn giữ ảnh cũ.</div>
                                <img src="" id="edit_preview_img" alt="Ảnh hiện tại">
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-warning text-white">Cập nhật</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <div class="modal fade" id="deleteBookModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title text-danger"><i class="fa-solid fa-triangle-exclamation me-2"></i>Xác nhận xóa</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <p>Bạn có chắc chắn muốn xóa cuốn sách này không?</p>
                    <p class="small text-muted mb-0">Hành động này không thể hoàn tác.</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                    <a href="#" id="confirmDeleteBtn" class="btn btn-danger">Xóa ngay</a>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // 1. Script gán URL xóa
        function setDeleteUrl(maSach) {
            const deleteUrl = '<%= request.getContextPath() %>/thuthu/sach?action=delete&id=' + maSach;
            document.getElementById('confirmDeleteBtn').href = deleteUrl;
        }

        // 2. Script điền dữ liệu vào Modal Sửa
        function fillEditData(button) {
            // Lấy dữ liệu từ thuộc tính data- của nút bấm
            var id = button.getAttribute("data-id");
            var ten = button.getAttribute("data-ten");
            var maLoai = button.getAttribute("data-maloai");
            var moTa = button.getAttribute("data-mota");
            var gia = button.getAttribute("data-gia");
            var anh = button.getAttribute("data-anh");

            // Gán dữ liệu vào các input trong Modal
            document.getElementById("edit_maSach").value = id;
            document.getElementById("edit_tenSach").value = ten;
            document.getElementById("edit_moTa").value = moTa;
            document.getElementById("edit_giaThue").value = gia;
            
            // Xử lý Select box (Chọn đúng loại sách)
            var selectLoai = document.getElementById("edit_maLoai");
            selectLoai.value = maLoai; 

            // Xử lý hiển thị ảnh cũ
            var imgPreview = document.getElementById("edit_preview_img");
            if (anh && anh.trim() !== "") {
                imgPreview.src = anh;
                imgPreview.style.display = "block";
            } else {
                imgPreview.style.display = "none";
            }
        }
    </script>
</body>
</html>