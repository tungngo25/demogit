<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="model.PhieuMuon" %>
<%@ page import="model.SinhVien" %>

<%
    // Lấy user từ session
    SinhVien sv = (SinhVien) session.getAttribute("user");
    if(sv == null){
        response.sendRedirect("../Login.jsp");
        return;
    }
    String username = sv.getHoTen(); // hoặc sv.getTenSV() nếu tên phương thức khác

    // Lấy danh sách phiếu mượn từ request
    List<PhieuMuon> listPM = (List<PhieuMuon>) request.getAttribute("listPM");
    if(listPM == null){
        listPM = new ArrayList<>();
    }
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Lịch sử mượn sách - LiMasent</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/asset/css/styles.css">
</head>
<body>
<style>
    html, body { height: 100%; }
    body { display: flex; flex-direction: column; background-color: #EFEFEF; }
    main { flex: 1; }
</style>

<!-- ========== HEADER ========== -->
<header>
    <div class="container">
        <div class="wrap">
            <div class="logo">
                <i class="fa-solid fa-book-open-reader"></i>
                <h1>LiMasent</h1>
            </div>
            <nav class="menu">
                <a href="<%= request.getContextPath() %>/login"><i class="fa-solid fa-house"></i> Trang chủ</a>
                <div class="user-menu">
                    <a class="active" href="#">Dịch vụ <i class="fa-solid fa-caret-down"></i></a>
                    <div class="dropdown" id="userDropdown">
                        <a href="">Lịch sử mượn sách</a>
                        <a href="<%= request.getContextPath() %>/sinhvien/listsach">Danh sách đã mượn</a>
                    </div>
                </div>
                <a href="HuongDan.jsp"><i class="fa-solid fa-circle-info"></i> Hướng dẫn</a>
                <div class="account-menu">
                    <a href="#" id="loginLink">
                        <i class="fa-solid fa-user"></i> <%= username %>
                    </a>
                    <div class="dropdown" id="accountDropdown">
                        <a href="#">Thông tin người dùng</a>
                        <a href="../logout">Đăng xuất</a>
                    </div>
                </div>
            </nav>
        </div>
    </div>
</header>
<!-- ========== END HEADER ========== -->

<main class="container mt-5">
    <h2 class="mb-4"><i class="fa-solid fa-clock-rotate-left"></i> Lịch sử mượn sách</h2>

    <%
        if(listPM.isEmpty()){
    %>
        <div class="alert alert-info">
            Bạn chưa có phiếu mượn sách nào.
        </div>
    <%
        } else {
    %>
        <table class="table table-bordered table-striped">
            <thead class="table-dark">
                <tr>
                    <th>#</th>
                    <th>Tên sách</th>
                    <th>Ngày mượn</th>
                    <th>Tiền thuê</th>
                    <th>Trạng thái</th>
                    <th>Thủ thư xử lý</th>
                </tr>
            </thead>
            <tbody>
                <%
                    int i = 1;
                    java.text.SimpleDateFormat df = new java.text.SimpleDateFormat("dd/MM/yyyy");
                    for(PhieuMuon pm : listPM){
                %>
                <tr>
                    <td><%= i++ %></td>
                    <td><%= pm.getTenSach() %></td>
                    <td><%= df.format(pm.getNgay()) %></td>
                    <td><%= pm.getTienThue() %></td>
                    <td>
                        <span class="badge <%= pm.isTraSach() ? "bg-success" : "bg-warning" %>">
                            <%= pm.isTraSach() ? "Đã trả" : "Đang mượn" %>
                        </span>
                    </td>
                    <td><%= pm.getTenThuThu() %></td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
    <%
        }
    %>
</main>

<footer class="text-center py-3">
    <p>Copyright © 2025 by JavaWeb Group 6 - All Rights Reserved</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/asset/js/index.js"></script>

</body>
</html>
