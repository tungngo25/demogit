<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.ThuThu" %>
<%@ page import="java.text.DecimalFormat" %>
<%
    // --- KIỂM TRA ĐĂNG NHẬP ---
     ThuThu thuThu = (ThuThu) session.getAttribute("user");
    if (thuThu == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    // Định dạng tiền tệ cho Java code (nếu cần dùng scriptlet)
    DecimalFormat df = new DecimalFormat("#,###");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang chủ - Hệ thống Quản lý Thư viện</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --sidebar-width: 280px;
            --main-bg: #f4f7fc;
            --bs-blue-rgb: 13, 110, 253;
            --bs-success-rgb: 25, 135, 84;
            --bs-warning-rgb: 255, 193, 7;
            --bs-danger-rgb: 220, 53, 69;
            --bs-purple-rgb: 111, 66, 193; /* Thêm màu tím cho Doanh thu */
        }
        
        body { 
            background-color: var(--main-bg);
            font-family: 'Poppins', -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
        }

        /* Sidebar Styles */
        .sidebar { 
            position: fixed; top: 0; left: 0; bottom: 0; 
            width: var(--sidebar-width); 
            background-color: #ffffff; 
            border-right: 1px solid #e7e7e7; 
            padding: 20px; 
            display: flex; flex-direction: column;
            transition: all 0.3s ease;
        }
        .sidebar-header { 
            font-size: 1.8rem; font-weight: 700; color: #0d6efd; 
            text-align: center; margin-bottom: 2rem; 
        }
        .sidebar-header i { margin-right: 10px; }
        .sidebar .nav-link { 
            color: #555; font-size: 1.05rem; font-weight: 500; 
            padding: 12px 15px; border-radius: 8px; margin-bottom: 5px; 
            transition: all 0.2s ease;
        }
        .sidebar .nav-link.active { 
            color: #0d6efd; background-color: #e6f0ff; font-weight: 600;
        }
        .sidebar .nav-link:hover:not(.active) { 
            color: #333; background-color: #f8f9fa; 
        }
        .sidebar .nav-link i { width: 25px; margin-right: 10px; }

        /* Main Layout Styles */
        .main-wrapper { margin-left: var(--sidebar-width); padding: 0; }
        .main-content { padding: 30px; }

        /* Top Navbar */
        .top-navbar { 
            background-color: #ffffff; border-bottom: 1px solid #e7e7e7; 
            padding: 15px 30px; display: flex; justify-content: space-between; 
            align-items: center; box-shadow: 0 2px 10px rgba(0,0,0,0.03);
            position: sticky; top: 0; z-index: 1000;
        }
        .top-navbar .search-form .form-control {
            background-color: #f8f9fa; border: 1px solid #f8f9fa;
            border-radius: 8px; width: 300px;
        }
        .top-navbar .search-form .form-control:focus {
            background-color: #fff; border-color: #0d6efd;
            box-shadow: 0 0 0 0.25rem rgba(var(--bs-blue-rgb), 0.25);
        }
        .top-navbar .navbar-nav .nav-link { color: #6c757d; font-size: 1.2rem; padding: 0 12px; }
        .top-navbar .dropdown-toggle::after { display: none; }
        .top-navbar .avatar { width: 40px; height: 40px; border-radius: 50%; object-fit: cover; }

        /* Stat Cards */
        .stat-card {
            background-color: #fff; border-radius: 12px; border: 1px solid #e0e0e0;
            padding: 25px; display: flex; align-items: center;
        }
        .stat-card .icon-box {
            width: 60px; height: 60px; border-radius: 50%;
            display: inline-flex; align-items: center; justify-content: center;
            margin-right: 20px; font-size: 1.8rem;
        }
        .icon-box.bg-blue-light { background-color: rgba(var(--bs-blue-rgb), 0.1); color: #0d6efd; }
        .icon-box.bg-success-light { background-color: rgba(var(--bs-success-rgb), 0.1); color: var(--bs-success); }
        .icon-box.bg-warning-light { background-color: rgba(var(--bs-warning-rgb), 0.15); color: var(--bs-warning); }
        .icon-box.bg-danger-light { background-color: rgba(var(--bs-danger-rgb), 0.1); color: var(--bs-danger); }
        /* Thêm class màu tím cho Doanh thu */
        .icon-box.bg-purple-light { background-color: rgba(var(--bs-purple-rgb), 0.1); color: #6f42c1; }
        
        .stat-card .stat-info h5 { font-size: 1.5rem; font-weight: 700; color: #222; margin-bottom: 0; }
        .stat-card .stat-info p { font-size: 1rem; color: #6c757d; margin-bottom: 0; }

        /* Use Case Cards */
        .use-case-card {
            background-color: #ffffff; border: 1px solid #e0e0e0;
            border-radius: 12px; padding: 2rem; text-align: center;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            text-decoration: none; color: #333; display: block;
        }
        .use-case-card:hover {
            transform: translateY(-5px); box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
            border-color: #0d6efd; text-decoration: none; color: #0d6efd;
        }
        .use-case-card .icon-container { font-size: 3.5rem; margin-bottom: 1.5rem; }
        .use-case-card h3 { font-size: 1.5rem; font-weight: 600; color: #333; }
        .use-case-card:hover h3 { color: #0d6efd; }
        .use-case-card p { color: #6c757d; font-size: 1rem; }
    </style>
</head>
<body>

    <nav class="sidebar">
        <div>
            <div class="sidebar-header">
                <i class="fa-solid fa-book-open-reader"></i>LiMasent
            </div>
            <ul class="nav flex-column">
                <li class="nav-item">
                    <a class="nav-link active" aria-current="page" href="#">
                        <i class="fa-solid fa-house"></i> Trang chủ
                    </a>
                </li>      
                <hr>
                <li class="nav-item-header text-muted small" style="padding: 0 15px; margin-bottom: 10px; font-weight: 600;">
                    CHỨC NĂNG QUẢN LÝ
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="<%= request.getContextPath() %>/thuthu/sach"> 
                        <i class="fa-solid fa-book"></i> Quản lý Sách
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="<%= request.getContextPath() %>/thuthu/sinhvien"> 
                        <i class="fa-solid fa-users"></i> Quản lý Sinh viên
                    </a>
                </li>
                <li class="nav-item">
                     <a class="nav-link" href="<%= request.getContextPath() %>/thuthu/phieumuon"> 
                        <i class="fa-solid fa-right-left"></i> Quản lý Mượn/Trả
                    </a>
                </li>
                <li class="nav-item">
                     <a class="nav-link" href="<%= request.getContextPath() %>/thuthu/thongke"> 
                        <i class="fa-solid fa-chart-pie"></i> Báo cáo Thống kê
                    </a>
                </li>
            </ul>
        </div>
    </nav>

    <div class="main-wrapper">
        
        <nav class="top-navbar">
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
            
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h1 class="h2">Bảng điều khiển</h1>
                    <p class="lead text-muted">Xin chào, <strong><%= thuThu.getHoTen() %></strong>!</p>
                </div>
            </div>

            <div class="row g-4 mb-4">
                <div class="col-md-6 col-xl-3">
                    <div class="stat-card">
                        <div class="icon-box bg-blue-light">
                            <i class="fa-solid fa-book-atlas"></i>
                        </div>
                        <div class="stat-info">
                            <h5>${tongSoSach}</h5> 
                            <p>Tổng số sách</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-xl-3">
                    <div class="stat-card">
                        <div class="icon-box bg-success-light">
                            <i class="fa-solid fa-right-left"></i>
                        </div>
                        <div class="stat-info">
                            <h5>${soSachDangMuon}</h5>
                            <p>Sách đang mượn</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-xl-3">
                    <div class="stat-card">
                        <div class="icon-box bg-warning-light">
                            <i class="fa-solid fa-users"></i>
                        </div>
                        <div class="stat-info">
                            <h5>${tongSoSinhVien}</h5>
                            <p>Tổng sinh viên</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-xl-3">
                    <div class="stat-card">
                        <div class="icon-box bg-purple-light">
                            <i class="fa-solid fa-sack-dollar"></i>
                        </div>
                        <div class="stat-info">
                            <h5>${tongDoanhThu} 
                             <fmt:formatNumber value="${tongDoanhThu}" type="currency" currencySymbol=""/>
                            <small class="text-muted fs-6">VNĐ</small>
                           
                            </h5>
                            <p>Tổng Doanh thu</p>
                        </div>
                    </div>
                </div>
            </div>

            <h2 class="h4 mb-3">Truy cập nhanh</h2>

            <div class="row g-4">
                <div class="col-md-6 col-lg-3">
                    <a href="<%= request.getContextPath() %>/thuthu/sach" class="use-case-card h-100"> 
                        <div class="icon-container text-primary">
                            <i class="fa-solid fa-book-journal-whills"></i>
                        </div>
                        <h3>Quản lý Sách</h3>
                        <p>Thêm, sửa, xóa và tra cứu sách.</p>
                    </a>
                </div>

                <div class="col-md-6 col-lg-3">
                    <a href="<%= request.getContextPath() %>/thuthu/phieumuon" class="use-case-card h-100"> 
                        <div class="icon-container text-success">
                            <i class="fa-solid fa-right-left"></i>
                        </div>
                        <h3>Quản lý Mượn/Trả</h3>
                        <p>Tạo phiếu mượn, xử lý trả sách.</p>
                    </a>
                </div>

                <div class="col-md-6 col-lg-3">
                    <a href="<%= request.getContextPath() %>/thuthu/sinhvien" class="use-case-card h-100"> 
                        <div class="icon-container text-warning">
                            <i class="fa-solid fa-users-gear"></i>
                        </div>
                        <h3>Quản lý Sinh viên</h3>
                        <p>Cập nhật thông tin sinh viên.</p>
                    </a>
                </div>

                <div class="col-md-6 col-lg-3">
                    <a href="<%= request.getContextPath() %>/thuthu/thongke" class="use-case-card h-100"> 
                        <div class="icon-container text-info">
                            <i class="fa-solid fa-chart-line"></i>
                        </div>
                        <h3>Báo cáo</h3>
                        <p>Xem thống kê hoạt động thư viện.</p>
                    </a>
                </div>
            </div>
        </main>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>