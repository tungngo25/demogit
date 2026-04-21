<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.*, java.util.*, java.text.DecimalFormat" %>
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
    <title>Báo cáo Thống kê - LiMasent Admin</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        /* ... (Giữ nguyên các style cũ) ... */
        :root { --sidebar-width: 280px; --main-bg: #f4f7fc; --bs-blue-rgb: 13, 110, 253; }
        body { background-color: var(--main-bg); font-family: 'Poppins', sans-serif; }
        .sidebar { position: fixed; top: 0; left: 0; bottom: 0; width: var(--sidebar-width); background-color: #ffffff; border-right: 1px solid #e7e7e7; padding: 20px; display: flex; flex-direction: column; z-index: 1000; }
        .sidebar-header { font-size: 1.8rem; font-weight: 700; color: #0d6efd; text-align: center; margin-bottom: 2rem; }
        .sidebar .nav-link { color: #555; font-weight: 500; padding: 12px 15px; border-radius: 8px; margin-bottom: 5px; transition: 0.2s; }
        .sidebar .nav-link.active { color: #0d6efd; background-color: #e6f0ff; font-weight: 600; }
        .sidebar .nav-link:hover:not(.active) { color: #333; background-color: #f8f9fa; }
        .sidebar .nav-link i { width: 25px; margin-right: 10px; }
        .main-wrapper { margin-left: var(--sidebar-width); padding: 0; }
        .main-content { padding: 30px; }
        .top-navbar { background-color: #ffffff; border-bottom: 1px solid #e7e7e7; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; position: sticky; top: 0; z-index: 999; box-shadow: 0 2px 10px rgba(0,0,0,0.03); }
        .top-navbar .dropdown-toggle::after { display: none; }
        .stat-card { background-color: #fff; border-radius: 12px; border: none; padding: 25px; display: flex; align-items: center; box-shadow: 0 4px 15px rgba(0,0,0,0.05); transition: transform 0.2s; height: 100%; }
        .stat-card:hover { transform: translateY(-5px); }
        .stat-card .icon-box { width: 55px; height: 55px; border-radius: 12px; display: flex; align-items: center; justify-content: center; margin-right: 20px; font-size: 1.6rem; flex-shrink: 0; }
        .bg-blue-light { background-color: rgba(13, 110, 253, 0.1); color: #0d6efd; }
        .bg-success-light { background-color: rgba(25, 135, 84, 0.1); color: #198754; }
        .bg-warning-light { background-color: rgba(255, 193, 7, 0.15); color: #ffc107; }
        .bg-danger-light { background-color: rgba(220, 53, 69, 0.1); color: #dc3545; }
        .bg-purple-light { background-color: rgba(111, 66, 193, 0.1); color: #6f42c1; }
        
        /* CẬP NHẬT: Chart Container giới hạn chiều cao */
        .chart-container { 
            background: #fff; 
            padding: 20px; 
            border-radius: 12px; 
            box-shadow: 0 4px 15px rgba(0,0,0,0.05); 
            height: 400px; /* Chiều cao cố định */
            position: relative;
        }
        /* Canvas sẽ chiếm toàn bộ chiều cao container */
        .chart-container canvas {
            max-height: 320px; 
        }
        
        .rank-circle { width: 28px; height: 28px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; margin-right: 10px; font-size: 0.85rem; }
        .rank-1 { background-color: #fff3cd; color: #856404; border: 1px solid #ffecb5; }
        .rank-2 { background-color: #e2e3e5; color: #383d41; border: 1px solid #d6d8db; }
        .rank-3 { background-color: #d1e7dd; color: #0f5132; border: 1px solid #c3e6cb; }
        .rank-other { background-color: #f8f9fa; color: #6c757d; border: 1px solid #dee2e6; }
        
        @media print {
            .sidebar, .top-navbar, .no-print { display: none !important; }
            .main-wrapper { margin: 0; padding: 0; }
            body { background-color: white; }
            .chart-container { box-shadow: none; border: 1px solid #ddd; }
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
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/thuthu/sinhvien"><i class="fa-solid fa-users"></i> Quản lý Sinh viên</a></li>
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/thuthu/phieumuon"><i class="fa-solid fa-right-left"></i> Quản lý Mượn/Trả</a></li>
                <li class="nav-item"><a class="nav-link active" href="<%= request.getContextPath() %>/thuthu/thongke"><i class="fa-solid fa-chart-pie"></i> Báo cáo Thống kê</a></li>
            </ul>
        </div>
    </nav>

    <div class="main-wrapper">
        <nav class="top-navbar">
            <h5 class="mb-0 text-muted d-none d-md-block">Trung tâm Báo cáo & Thống kê</h5>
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
            <div class="d-flex justify-content-between align-items-center mb-4 no-print">
                <h1 class="h2">Tổng quan hoạt động</h1>
                <button onclick="window.print()" class="btn btn-outline-secondary">
                    <i class="fa-solid fa-print me-2"></i>In báo cáo
                </button>
            </div>

            <div class="row g-4 mb-4">
                <div class="col-md-4 col-xl-20"> <div class="stat-card"><div class="icon-box bg-blue-light"><i class="fa-solid fa-book"></i></div><div><h3 class="fw-bold mb-0">${tongSoSach}</h3><small class="text-muted">Tổng đầu sách</small></div></div></div>
                <div class="col-md-4 col-xl-20"><div class="stat-card"><div class="icon-box bg-success-light"><i class="fa-solid fa-users"></i></div><div><h3 class="fw-bold mb-0">${tongSoSinhVien}</h3><small class="text-muted">Tổng sinh viên</small></div></div></div>
                <div class="col-md-4 col-xl-20"><div class="stat-card"><div class="icon-box bg-warning-light"><i class="fa-solid fa-file-invoice"></i></div><div><h3 class="fw-bold mb-0">${tongSoPhieuMuon}</h3><small class="text-muted">Lượt mượn</small></div></div></div>
                <div class="col-md-6 col-xl-20"><div class="stat-card"><div class="icon-box bg-danger-light"><i class="fa-solid fa-book-open-reader"></i></div><div><h3 class="fw-bold mb-0">${soSachDangMuon}</h3><small class="text-muted">Đang cho mượn</small></div></div></div>
                <div class="col-md-6 col-xl-20"><div class="stat-card"><div class="icon-box bg-purple-light"><i class="fa-solid fa-sack-dollar"></i></div><div><h4 class="fw-bold mb-0 text-truncate" title="${tongDoanhThu}"><fmt:formatNumber value="${tongDoanhThu}" type="currency" currencySymbol=""/></h4><small class="text-muted">Doanh thu (VNĐ)</small></div></div></div>
            </div>

            <div class="row g-4 mb-4">
                <div class="col-lg-8">
                    <div class="chart-container">
                        <h5 class="card-title mb-2 text-muted">Xu hướng Mượn sách (12 tháng gần nhất)</h5>
                        <canvas id="chartThang"></canvas>
                    </div>
                </div>
                <div class="col-lg-4">
                    <div class="chart-container">
                        <h5 class="card-title mb-2 text-muted">Tỷ lệ theo Loại sách</h5>
                        <div class="d-flex justify-content-center h-100 align-items-center">
                            <canvas id="chartLoaiSach" style="max-height: 280px;"></canvas>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row g-4">
                <div class="col-lg-6">
                    <div class="chart-container h-auto">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h5 class="card-title mb-0 text-primary"><i class="fa-solid fa-trophy me-2"></i>Top 5 Sách Hot nhất</h5>
                        </div>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle">
                                <thead class="table-light"><tr><th style="width: 60px;">#</th><th>Tên Sách</th><th class="text-end">Lượt mượn</th></tr></thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${empty top5Sach}"><tr><td colspan="3" class="text-center text-muted py-3">Chưa có dữ liệu</td></tr></c:when>
                                        <c:otherwise>
                                            <c:forEach items="${top5Sach}" var="item" varStatus="status">
                                                <tr>
                                                    <td><c:choose><c:when test="${status.index == 0}"><div class="rank-circle rank-1">1</div></c:when><c:when test="${status.index == 1}"><div class="rank-circle rank-2">2</div></c:when><c:when test="${status.index == 2}"><div class="rank-circle rank-3">3</div></c:when><c:otherwise><div class="rank-circle rank-other">${status.index + 1}</div></c:otherwise></c:choose></td>
                                                    <td class="fw-semibold text-truncate" style="max-width: 200px;" title="${item.tenSach}">${item.tenSach}</td>
                                                    <td class="text-end"><span class="badge bg-primary rounded-pill">${item.soLanMuon}</span></td>
                                                </tr>
                                            </c:forEach>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <div class="col-lg-6">
                    <div class="chart-container h-auto">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h5 class="card-title mb-0 text-success"><i class="fa-solid fa-crown me-2"></i>Top 5 Sinh viên tích cực</h5>
                        </div>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle">
                                <thead class="table-light"><tr><th style="width: 60px;">#</th><th>Sinh viên</th><th class="text-end">Đã chi (VNĐ)</th></tr></thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${empty top5SinhVien}"><tr><td colspan="3" class="text-center text-muted py-3">Chưa có dữ liệu</td></tr></c:when>
                                        <c:otherwise>
                                            <c:forEach items="${top5SinhVien}" var="item" varStatus="status">
                                                <tr>
                                                    <td><c:choose><c:when test="${status.index == 0}"><div class="rank-circle rank-1">1</div></c:when><c:when test="${status.index == 1}"><div class="rank-circle rank-2">2</div></c:when><c:when test="${status.index == 2}"><div class="rank-circle rank-3">3</div></c:when><c:otherwise><div class="rank-circle rank-other">${status.index + 1}</div></c:otherwise></c:choose></td>
                                                    <td><div class="fw-semibold">${item.hoTen}</div><small class="text-muted text-xs">Mượn: ${item.soLanMuon} lần</small></td>
                                                    <td class="text-end fw-bold text-success"><fmt:formatNumber value="${item.tongTien}" type="currency" currencySymbol=""/></td>
                                                </tr>
                                            </c:forEach>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <c:if test="${not empty sachChuaMuon}">
                <div class="alert alert-warning mt-4 d-flex align-items-center" role="alert">
                    <i class="fa-solid fa-triangle-exclamation fa-2x me-3"></i>
                    <div><h6 class="alert-heading fw-bold mb-1">Cần lưu ý: Sách tồn kho lâu ngày</h6><p class="mb-0">Có <strong>${sachChuaMuon.size()}</strong> đầu sách chưa được mượn lần nào. Hãy xem xét chiến lược quảng bá hoặc thanh lý.</p></div>
                </div>
            </c:if>

        </main>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // 1. Biểu đồ Đường (Line Chart) - Tối ưu trục thời gian
        const ctxThang = document.getElementById('chartThang').getContext('2d');
        
        // Đảo ngược mảng để hiển thị từ tháng cũ -> tháng mới (trái -> phải)
        const labelsThang = [
            <c:forEach items="${thongKeThang}" var="item" varStatus="status">
                '${item.thang}'<c:if test="${!status.last}">,</c:if>
            </c:forEach>
        ].reverse(); // Đảo ngược
        
        const dataThang = [
            <c:forEach items="${thongKeThang}" var="item" varStatus="status">
                ${item.soLuongMuon}<c:if test="${!status.last}">,</c:if>
            </c:forEach>
        ].reverse(); // Đảo ngược

        new Chart(ctxThang, {
            type: 'line',
            data: {
                labels: labelsThang,
                datasets: [{
                    label: 'Lượt mượn',
                    data: dataThang,
                    borderColor: '#0d6efd',
                    backgroundColor: 'rgba(13, 110, 253, 0.1)',
                    borderWidth: 2,
                    tension: 0.3,
                    fill: true,
                    pointRadius: 4
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false, // Quan trọng: Để chart tự co giãn theo chiều cao container
                plugins: {
                    legend: { display: false }, // Ẩn chú thích nếu chỉ có 1 đường
                },
                scales: {
                    y: { 
                        beginAtZero: true,
                        ticks: { stepSize: 1 } // Chỉ hiện số nguyên
                    },
                    x: {
                        grid: { display: false }
                    }
                }
            }
        });

        // 2. Biểu đồ Tròn (Doughnut Chart) - Nhóm "Khác" nếu quá nhiều loại
        const ctxLoai = document.getElementById('chartLoaiSach').getContext('2d');
        
        // Lấy dữ liệu thô từ JSP
        let rawData = [
            <c:forEach items="${thongKeLoaiSach}" var="item" varStatus="status">
                { label: '${item.tenLoai}', value: ${item.soLuongSach} }<c:if test="${!status.last}">,</c:if>
            </c:forEach>
        ];

        // Logic JS: Chỉ lấy Top 5 loại, còn lại gộp vào "Khác"
        let labelsLoai = [];
        let dataLoai = [];
        
        if (rawData.length > 5) {
            // Lấy 5 phần tử đầu
            let top5 = rawData.slice(0, 5);
            // Tính tổng phần còn lại
            let otherSum = rawData.slice(5).reduce((sum, item) => sum + item.value, 0);
            
            // Tạo mảng mới
            top5.forEach(item => {
                labelsLoai.push(item.label);
                dataLoai.push(item.value);
            });
            
            // Thêm mục "Khác"
            if (otherSum > 0) {
                labelsLoai.push("Khác");
                dataLoai.push(otherSum);
            }
        } else {
            rawData.forEach(item => {
                labelsLoai.push(item.label);
                dataLoai.push(item.value);
            });
        }

        new Chart(ctxLoai, {
            type: 'doughnut',
            data: {
                labels: labelsLoai,
                datasets: [{
                    data: dataLoai,
                    backgroundColor: [
                        '#0d6efd', '#6610f2', '#6f42c1', '#d63384', '#dc3545', 
                        '#fd7e14', '#ffc107', '#198754', '#20c997', '#6c757d' // Màu cuối cho "Khác"
                    ],
                    borderWidth: 0,
                    hoverOffset: 4
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { 
                        position: 'right', // Đưa chú thích sang bên phải cho gọn
                        labels: { 
                            usePointStyle: true, 
                            boxWidth: 8,
                            font: { size: 11 } // Chữ nhỏ hơn xíu
                        } 
                    }
                },
                cutout: '65%' // Độ dày vòng tròn
            }
        });
    </script>
</body>
</html>