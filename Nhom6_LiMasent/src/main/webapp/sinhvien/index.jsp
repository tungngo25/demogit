<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String username = (String) session.getAttribute("fullName");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>LiMasent</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">
  
  <link rel="stylesheet" href="${pageContext.request.contextPath}/asset/css/styles.css">
</head>

<body>
  <header>
    <div class="container">
      <div class="wrap">
        <div class="logo">
          <i class="fa-solid fa-book-open-reader"></i>
          <h1>LiMasent</h1>
        </div>
        <nav class="menu">
          <a href="index.jsp" class="active">Trang chủ</a>
          <div class="user-menu">
            <a href="#">Dịch vụ <i class="fa-solid fa-caret-down"></i></a>
            <div class="dropdown" id="userDropdown">
              <a href="<%= request.getContextPath() %>/sinhvien/lichsu">Lịch sử mượn sách</a>
              <a href="<%= request.getContextPath() %>/sinhvien/listsach">Danh sách thư viện có</a>
            </div>
          </div>
          <a href="${pageContext.request.contextPath}/sinhvien/HuongDan.jsp">Hướng dẫn</a>	

          <!-- Mục đăng nhập / tài khoản -->
          <div class="account-menu">
            <% if (username == null) { %>
              <a href="${pageContext.request.contextPath}/Login.jsp" id="loginLink">
                Đăng nhập
              </a>
            <% } else { %>
              <a href="#" id="loginLink">
                <i class="fa-solid fa-user"></i> <%= username %>
              </a>
              <div class="dropdown" id="accountDropdown">
                <a href="#">Thông tin người dùng</a>
                <a href="<%= request.getContextPath() %>/logout" id="logoutBtn">Đăng xuất</a>
              </div>
            <% } %>
          </div>
        </nav>
      </div>
    </div>
  </header>
  <main>
    <section class="hero">
      <h2>Chào mừng đến với Thư viện LiMasent</h2>
      <p>Quản lý sách dễ dàng – tra cứu nhanh chóng – tiện ích hiện đại.</p>
      <div class="search-bar">
        <input type="text" placeholder=" Tìm kiếm sách, tác giả hoặc thể loại..." />
        <button><i class="fa-solid fa-magnifying-glass"></i></button>
      </div>
    </section>

    <div class="container">
      <section class="new-books">
        <h2>Sách mới nhất</h2>
        <div class="row">
          <div class="col">
            <div class="book-card">
              <img src="${pageContext.request.contextPath}/asset/images/book1.jpg" alt="Sách 1">
              <h5>Nhà Giả Kim</h5>
              <p>Paulo Coelho</p>
            </div>
          </div>
          <div class="col">
            <div class="book-card">
              <img src="${pageContext.request.contextPath}/asset/images/book1.jpg" alt="Sách 2">
              <h5>Đắc Nhân Tâm</h5>
              <p>Dale Carnegie</p>
            </div>
          </div>
          <div class="col">
            <div class="book-card">
              <img src="${pageContext.request.contextPath}/asset/images/book1.jpg" alt="Sách 3">
              <h5>Tuổi trẻ đáng giá bao nhiêu</h5>
              <p>Rosie Nguyễn</p>
            </div>
          </div>
          <div class="col">
            <div class="book-card">
              <img src="${pageContext.request.contextPath}/asset/images/book1.jpg" alt="Sách 4">
              <h5>Không gia đình</h5>
              <p>Hector Malot</p>
            </div>
          </div>
        </div>
      </section>

      <section class="popular-books">
        <hr>
        <h2>Sách nổi bật</h2>
        <div class="row">
          <div class="col">
            <div class="book-card">
              <img src="${pageContext.request.contextPath}/asset/images/book1.jpg" alt="Sách 5">
              <h5>Harry Potter và Hòn đá Phù thủy</h5>
              <p>J.K. Rowling</p>
            </div>
          </div>
          <div class="col">
            <div class="book-card">
              <img src="${pageContext.request.contextPath}/asset/images/book1.jpg" alt="Sách 6">
              <h5>Chiến tranh và Hòa bình</h5>
              <p>Leo Tolstoy</p>
            </div>
          </div>
          <div class="col">
            <div class="book-card">
              <img src="${pageContext.request.contextPath}/asset/images/book1.jpg" alt="Sách 7">
              <h5>Thép đã tôi thế đấy</h5>
              <p>Nikolai Ostrovsky</p>
            </div>
          </div>
          <div class="col">
            <div class="book-card">
              <img src="${pageContext.request.contextPath}/asset/images/book1.jpg" alt="Sách 8">
              <h5>Đừng bao giờ từ bỏ ước mơ</h5>
              <p>Nguyễn Nhật Ánh</p>
            </div>
          </div>
        </div>
      </section>
    </div>
  </main>

  <footer>
    <p>Copyright © 2025 by JavaWeb Group 6 - All Rights Reserved</p>
  </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
    integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
    crossorigin="anonymous"></script>
  <script src="${pageContext.request.contextPath}/asset/js/index.js"></script>
</body>

</html>
