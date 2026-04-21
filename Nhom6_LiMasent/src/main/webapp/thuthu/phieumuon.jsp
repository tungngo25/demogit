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
    <title>Quản lý Mượn Trả - LiMasent Admin</title>
    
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

        /* Custom Table & Badges */
        .table-custom { background-color: #ffffff; border-radius: 12px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        .table-custom thead { background-color: #f8f9fa; }
        .table-custom th { font-weight: 600; color: #333; }
        .table-action-btn { width: 35px; height: 35px; display: inline-flex; align-items: center; justify-content: center; border-radius: 8px; }
        
        /* Status Badges */
        .badge-status-borrowing { background-color: #fff3cd; color: #856404; border: 1px solid #ffeeba; }
        .badge-status-returned { background-color: #d1e7dd; color: #0f5132; border: 1px solid #badbcc; }
    </style>
</head>
<body>

    <nav class="sidebar">
        <div>
            <div class="sidebar-header"><i class="fa-solid fa-book-open-reader"></i>LiMasent</div>
            <ul class="nav flex-column">
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/thuthu/dashboard"><i class="fa-solid fa-house"></i> Trang chủ</a></li>
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/thuthu/sach"><i class="fa-solid fa-book"></i> Quản lý Sách</a></li>
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/thuthu/sinhvien"><i class="fa-solid fa-users"></i> Quản lý Sinh viên</a></li>
                <li class="nav-item"><a class="nav-link active" href="<%= request.getContextPath() %>/thuthu/phieumuon"><i class="fa-solid fa-right-left"></i> Quản lý Mượn/Trả</a></li>
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/thuthu/thongke"><i class="fa-solid fa-chart-pie"></i> Báo cáo Thống kê</a></li>
            </ul>
        </div>
    </nav>

    <div class="main-wrapper">
        <nav class="top-navbar">
            <h5 class="mb-0 text-muted d-none d-md-block">Quản lý Mượn/Trả sách</h5>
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
                    <li class="breadcrumb-item active" aria-current="page">Quản lý Mượn/Trả</li>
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
                <h1 class="h2">Danh sách Phiếu mượn</h1>
                <button class="btn btn-primary btn-lg shadow-sm" data-bs-toggle="modal" data-bs-target="#createLoanModal">
                    <i class="fa-solid fa-file-circle-plus me-2"></i>Tạo phiếu mới
                </button>
            </div>

            <div class="table-custom mb-4">
                <div class="p-3">
                    <form class="row g-3 align-items-center" method="get" action="<%= request.getContextPath() %>/thuthu/phieumuon">
                        <input type="hidden" name="action" value="search">
                        
                        <div class="col-md-5">
                            <div class="input-group">
                                <span class="input-group-text bg-white"><i class="fa-solid fa-magnifying-glass text-muted"></i></span>
                                <input type="text" class="form-control border-start-0 ps-0" name="keyword" placeholder="Tìm tên sinh viên, tên sách..." value="${keyword}">
                            </div>
                        </div>
                        <div class="col-md-3">
                            <select class="form-select" name="status">
                                <option value="all" ${status == 'all' ? 'selected' : ''}>-- Tất cả trạng thái --</option>
                                <option value="borrowing" ${status == 'borrowing' ? 'selected' : ''}>Đang mượn</option>
                                <option value="returned" ${status == 'returned' ? 'selected' : ''}>Đã trả</option>
                             </select>
                        </div>
                        <div class="col-md-auto">
                            <button type="submit" class="btn btn-primary">Tìm kiếm</button>
                            <a href="<%= request.getContextPath() %>/thuthu/phieumuon" class="btn btn-outline-secondary">Reset</a>
                        </div>
                    </form>
                </div>
            </div>

            <div class="table-custom">
                <table class="table table-hover table-borderless align-middle mb-0">
                    <thead class="table-light">
                        <tr>
                            <th scope="col" class="ps-4">Mã PM</th>
                            <th scope="col">Sinh viên</th>
                            <th scope="col">Sách mượn</th>
                            <th scope="col">Ngày mượn</th>
                            <th scope="col">Tiền thuê</th>
                            <th scope="col">Trạng thái</th>
                            <th scope="col">Thủ thư duyệt</th>
                            <th scope="col" class="text-center">Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty listPM}">
                                <tr>
                                    <td colspan="8" class="text-center py-5">
                                        <div class="text-muted">
                                            <i class="fa-solid fa-clipboard-list fa-3x mb-3"></i>
                                            <p>Chưa có phiếu mượn nào!</p>
                                        </div>
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach items="${listPM}" var="pm">
                                    <tr>
                                        <td class="ps-4 font-monospace fw-bold">#${pm.maPM}</td>
                                        <td>
                                            <div class="fw-semibold text-dark">${pm.tenSinhVien}</div>
                                        </td>
                                        <td>
                                            <i class="fa-solid fa-book text-muted me-1"></i> ${pm.tenSach}
                                        </td>
                                        <td>${pm.ngay}</td>
                                        <td class="fw-bold text-primary">
                                            <fmt:formatNumber value="${pm.tienThue}" type="currency" currencySymbol="₫"/>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${pm.traSach}">
                                                    <span class="badge badge-status-returned">
                                                        <i class="fa-solid fa-check me-1"></i>Đã trả
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge badge-status-borrowing">
                                                        <i class="fa-solid fa-clock me-1"></i>Đang mượn
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td><small class="text-muted">${pm.tenThuThu}</small></td>
                                        <td class="text-center">
                                            <c:if test="${!pm.traSach}">
                                                <button class="btn btn-success btn-sm table-action-btn me-1" 
                                                        title="Xác nhận trả sách"
                                                        data-bs-toggle="modal" 
                                                        data-bs-target="#returnBookModal"
                                                        onclick="setReturnUrl('${pm.maPM}')">
                                                    <i class="fa-solid fa-square-check"></i>
                                                </button>
                                            </c:if>
                                            
                                            <button class="btn btn-danger btn-sm table-action-btn" 
                                                    title="Xóa phiếu"
                                                    data-bs-toggle="modal" 
                                                    data-bs-target="#deleteLoanModal"
                                                    onclick="setDeleteUrl('${pm.maPM}')">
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
        </main>
    </div>
    
    <div class="modal fade" id="createLoanModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fa-solid fa-file-invoice text-primary me-2"></i>Tạo Phiếu Mượn Mới</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form method="post" action="<%= request.getContextPath() %>/thuthu/phieumuon">
                    <div class="modal-body">
                        <input type="hidden" name="action" value="add">
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">Sinh viên mượn <span class="text-danger">*</span></label>
                            <select class="form-select" name="maSV" required>
                                <option value="" selected disabled>-- Chọn sinh viên --</option>
                                <c:forEach items="${listSV}" var="sv">
                                    <option value="${sv.maSV}">${sv.hoTen} (${sv.username})</option>
                                </c:forEach>
                            </select>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">Sách cần mượn <span class="text-danger">*</span></label>
                            <select class="form-select" name="maSach" required>
                                <option value="" selected disabled>-- Chọn sách --</option>
                                <c:forEach items="${listSach}" var="sach">
                                    <option value="${sach.maSach}">${sach.tenSach} - <fmt:formatNumber value="${sach.giaThue}" type="currency"/>/ngày</option>
                                </c:forEach>
                            </select>
                        </div>
                        
                        <div class="alert alert-info py-2 small">
                            <i class="fa-solid fa-circle-info me-1"></i> Ngày mượn sẽ được hệ thống tự động ghi nhận là ngày hôm nay.
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-primary">Tạo phiếu</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <div class="modal fade" id="returnBookModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title text-success"><i class="fa-solid fa-circle-check me-2"></i>Xác nhận Trả Sách</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <p>Bạn có chắc chắn muốn xác nhận sinh viên đã trả sách cho phiếu mượn này?</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                    <a href="#" id="confirmReturnBtn" class="btn btn-success text-white">Xác nhận Trả</a>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="deleteLoanModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title text-danger"><i class="fa-solid fa-triangle-exclamation me-2"></i>Xác nhận xóa</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <p>Bạn có chắc chắn muốn xóa phiếu mượn này khỏi lịch sử?</p>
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
        // 1. Script gán URL trả sách
        function setReturnUrl(maPM) {
            const returnUrl = '<%= request.getContextPath() %>/thuthu/phieumuon?action=trasach&id=' + maPM;
            document.getElementById('confirmReturnBtn').href = returnUrl;
        }

        // 2. Script gán URL xóa
        function setDeleteUrl(maPM) {
            const deleteUrl = '<%= request.getContextPath() %>/thuthu/phieumuon?action=delete&id=' + maPM;
            document.getElementById('confirmDeleteBtn').href = deleteUrl;
        }
    </script>
</body>
</html>