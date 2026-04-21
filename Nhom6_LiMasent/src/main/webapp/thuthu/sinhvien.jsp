<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.*, java.util.List" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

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
    <title>Quản lý Sinh viên - LiMasent Admin</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        /* --- Common Styles --- */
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
        
        .avatar-sm {
            width: 40px; height: 40px; background-color: #e9ecef; color: #495057; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: 600; font-size: 14px;
        }
    </style>
</head>
<body>

    <nav class="sidebar">
        <div>
            <div class="sidebar-header"><i class="fa-solid fa-book-open-reader"></i>LiMasent</div>
            <ul class="nav flex-column">
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/thuthu/dashboard"><i class="fa-solid fa-house"></i> Trang chủ</a></li>
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/thuthu/sach"><i class="fa-solid fa-book"></i> Quản lý Sách</a></li>
                <li class="nav-item"><a class="nav-link active" href="<%= request.getContextPath() %>/thuthu/sinhvien"><i class="fa-solid fa-users"></i> Quản lý Sinh viên</a></li>
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/thuthu/phieumuon"><i class="fa-solid fa-right-left"></i> Quản lý Mượn/Trả</a></li>
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/thuthu/thongke"><i class="fa-solid fa-chart-pie"></i> Báo cáo Thống kê</a></li>
            </ul>
        </div>
    </nav>

    <div class="main-wrapper">
        <nav class="top-navbar">
            <h5 class="mb-0 text-muted d-none d-md-block">Quản lý Sinh viên</h5>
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
                    <li class="breadcrumb-item active" aria-current="page">Quản lý Sinh viên</li>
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
                <h1 class="h2">Danh sách Sinh viên</h1>
                <button class="btn btn-primary btn-lg shadow-sm" data-bs-toggle="modal" data-bs-target="#addStudentModal">
                    <i class="fa-solid fa-user-plus me-2"></i>Thêm sinh viên
                </button>
            </div>

            <div class="table-custom mb-4">
                <div class="p-3">
                    <form class="row g-3 align-items-center" method="get" action="<%= request.getContextPath() %>/thuthu/sinhvien">
                        <input type="hidden" name="action" value="search">
                        <div class="col-md-5">
                            <div class="input-group">
                                <span class="input-group-text bg-white"><i class="fa-solid fa-magnifying-glass text-muted"></i></span>
                                <input type="text" class="form-control border-start-0 ps-0" name="keyword" placeholder="Tìm theo tên hoặc Username..." value="${keyword}">
                            </div>
                        </div>
                        <div class="col-md-auto">
                            <button type="submit" class="btn btn-primary">Tìm kiếm</button>
                            <a href="<%= request.getContextPath() %>/thuthu/sinhvien" class="btn btn-outline-secondary">Làm mới</a>
                        </div>
                    </form>
                </div>
            </div>

            <div class="table-custom">
                <table class="table table-hover table-borderless align-middle mb-0">
                    <thead class="table-light">
                        <tr>
                            <th scope="col" class="ps-4">Họ tên</th>
                            <th scope="col">Mã SV</th>
                            <th scope="col">Năm sinh</th>
                            <th scope="col">Tài khoản (Username)</th>
                            <th scope="col" class="text-center">Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty listSV}">
                                <tr>
                                    <td colspan="5" class="text-center py-5">
                                        <div class="text-muted">
                                            <i class="fa-solid fa-users-slash fa-3x mb-3"></i>
                                            <p>Không tìm thấy sinh viên nào!</p>
                                        </div>
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach items="${listSV}" var="sv">
                                    <tr>
                                        <td class="ps-4">
                                            <div class="d-flex align-items-center">
                                                <div class="avatar-sm me-3">
                                                    <i class="fa-solid fa-user"></i>
                                                </div>
                                                <div class="fw-bold text-dark">${sv.hoTen}</div>
                                            </div>
                                        </td>
                                        <td><span class="badge bg-light text-dark border">${sv.maSV}</span></td>
                                        <td>${sv.namSinh}</td>
                                        <td class="text-primary font-monospace">${sv.username}</td>
                                        <td class="text-center">
                                            <button class="btn btn-warning btn-sm table-action-btn text-white me-1" 
                                                    title="Sửa thông tin"
                                                    data-bs-toggle="modal" 
                                                    data-bs-target="#editStudentModal"
                                                    data-id="${sv.maSV}"
                                                    data-hoten="${sv.hoTen}"
                                                    data-namsinh="${sv.namSinh}"
                                                    data-username="${sv.username}"
                                                    onclick="fillEditStudentData(this)">
                                                <i class="fa-solid fa-user-pen"></i>
                                            </button>
                                            
                                            <button class="btn btn-danger btn-sm table-action-btn" 
                                                    title="Xóa"
                                                    data-bs-toggle="modal" 
                                                    data-bs-target="#deleteStudentModal"
                                                    onclick="setDeleteUrl('${sv.maSV}')">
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
    <!-- Modal thêm sinh viên -->
    <div class="modal fade" id="addStudentModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fa-solid fa-user-plus text-primary me-2"></i>Thêm Sinh viên Mới</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form method="post" action="<%= request.getContextPath() %>/thuthu/sinhvien">
                    <div class="modal-body">
                        <input type="hidden" name="action" value="add">
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">Họ tên <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" name="hoTen" placeholder="Nguyễn Văn A" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">Năm sinh <span class="text-danger">*</span></label>
                            <input type="number" class="form-control" name="namSinh" min="1990" max="2010" placeholder="2000" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">Username (Tài khoản) <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" name="username" placeholder="sv001" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">Password <span class="text-danger">*</span></label>
                            <input type="password" class="form-control" name="password" required>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-primary">Thêm Sinh viên</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
		<!-- Modal edit sinh viên -->
    <div class="modal fade" id="editStudentModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fa-solid fa-user-pen text-warning me-2"></i>Cập nhật Thông tin</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form method="post" action="<%= request.getContextPath() %>/thuthu/sinhvien">
                    <div class="modal-body">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="maSV" id="edit_maSV">
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">Họ tên <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" name="hoTen" id="edit_hoTen" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">Năm sinh <span class="text-danger">*</span></label>
                            <input type="number" class="form-control" name="namSinh" id="edit_namSinh" min="1990" max="2010" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">Username</label>
                            <input type="text" class="form-control bg-light" name="username" id="edit_username" readonly>
                            <div class="form-text">Không thể thay đổi Username.</div>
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

    <div class="modal fade" id="deleteStudentModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title text-danger"><i class="fa-solid fa-triangle-exclamation me-2"></i>Xác nhận xóa</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <p>Bạn có chắc chắn muốn xóa sinh viên này khỏi hệ thống?</p>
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
        // 1. Gán link xóa
        function setDeleteUrl(maSV) {
            const deleteUrl = '<%= request.getContextPath() %>/thuthu/sinhvien?action=delete&id=' + maSV;
            document.getElementById('confirmDeleteBtn').href = deleteUrl;
        }

        // 2. Điền dữ liệu vào Modal Sửa
        function fillEditStudentData(button) {
            var id = button.getAttribute("data-id");
            var hoTen = button.getAttribute("data-hoten");
            var namSinh = button.getAttribute("data-namsinh");
            var username = button.getAttribute("data-username");

            document.getElementById("edit_maSV").value = id;
            document.getElementById("edit_hoTen").value = hoTen;
            document.getElementById("edit_namSinh").value = namSinh;
            document.getElementById("edit_username").value = username;
        }
    </script>
</body>
</html>