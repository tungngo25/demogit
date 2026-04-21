<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách Sách hiện có</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/asset/css/styles.css">

    <style>
      body {
            background: #f4f7fb;
            box-sizing: border-box;
            font-family: "Roboto", sans-serif;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
      }
      
      /* Style riêng cho phần header nếu chưa có trong styles.css */


      main {
      	background: #ffffff;
        border: none;
        border-left: 6px solid #0d47a1;
        animation: fadeIn 0.5s ease;
        box-shadow:
          0 8px 24px rgba(0, 0, 0, 0.25),
          0 0 15px rgba(255, 255, 255, 0.1);
        padding: 25px 25px;
        border-radius: 8px;
        flex: 1;
      }
      
	  main h3 {
        color: #0d47a1;
        font-weight: 600;
        margin-top: 10px;
      }
      .book-card {
        background: white;
        border-radius: 14px;
        padding: 15px;
        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        transition: 0.3s;
        height: 100%;
        display: flex;
        flex-direction: column;
        justify-content: space-between;
      }
      .book-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 16px rgba(0, 0, 0, 0.15);
      }
      .book-img {
        width: 100%;
        height: 200px;
        object-fit: cover;
        border-radius: 10px;
      }
      .price {
        background: linear-gradient(90deg, #106efe, #4aa3ff);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        font-weight: 700;
        font-size: 18px;
      }
      .contact-btn {
            background-color: #0d47a1;
            color: white !important;
            border: none;
            padding: 6px 15px;
            border-radius: 20px;
            font-size: 0.85rem;
            transition: background 0.3s;
            text-decoration: none;
            display: inline-block;
            white-space: nowrap;
        }
      .contact-btn:hover {
            background-color: #083275;
      }

      @keyframes fadeIn {
        from { opacity: 0; transform: translateY(15px); }
        to { opacity: 1; transform: translateY(0); }
      }
      
      
    </style>

</head>
<body>

<%@ include file="header.jsp" %>

<main class="container mt-5 mb-5">

    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3><i class="fa-solid fa-fire"></i> Sách nổi bật</h3>
    </div>

    <div class="row g-4">
        <c:if test="${empty newBooks}">
             <div class="col-12 text-center text-muted">Chưa có dữ liệu sách nổi bật.</div>
        </c:if>

        <c:forEach items="${newBooks}" var="b">
            <div class="col-12 col-md-6 col-lg-3">
                <div class="book-card">
                    <div>
                        <img src="${pageContext.request.contextPath}/${b.anhBia}"
                             onerror="this.src='${pageContext.request.contextPath}/asset/images/default-book.png'"
                             class="book-img" alt="${b.tenSach}">

                        <h6 class="mt-3 text-truncate" title="${b.tenSach}">${b.tenSach}</h6>
                        <p class="text-muted small text-truncate">${b.moTa}</p>
                    </div>

                    <div class="d-flex justify-content-between align-items-center mt-2">
                        <span class="price">${b.giaThue}đ</span>
                        <a href="${pageContext.request.contextPath}/sinhvien/HuongDan.jsp" class="contact-btn">
                            Liên hệ thủ thư
                        </a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>


    <div class="d-flex justify-content-between align-items-center mt-5 mb-3">
        <h3><i class="fa-solid fa-book-open"></i> Tổng hợp Sách</h3>
    </div>

    <div class="row g-4">
        <c:if test="${empty hotBooks}">
             <div class="col-12 text-center text-muted">Đang cập nhật dữ liệu sách...</div>
        </c:if>

        <c:forEach items="${hotBooks}" var="b">
            <div class="col-12 col-md-6 col-lg-3">
                <div class="book-card">
                    <div>
                        <img src="${pageContext.request.contextPath}/${b.anhBia}"
                             onerror="this.src='${pageContext.request.contextPath}/asset/images/default-book.png'"
                             class="book-img" alt="${b.tenSach}">

                        <h6 class="mt-3 text-truncate" title="${b.tenSach}">${b.tenSach}</h6>
                        <p class="text-muted small text-truncate">${b.moTa}</p>
                    </div>

                    <div class="d-flex justify-content-between align-items-center mt-2">
                        <span class="price">${b.giaThue}đ</span>
                        <a href="${pageContext.request.contextPath}/sinhvien/HuongDan.jsp" class="contact-btn">
                            Liên hệ thủ thư
                        </a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>

</main>

<%@ include file="footer.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/asset/js/index.js"></script>

</body>
</html>