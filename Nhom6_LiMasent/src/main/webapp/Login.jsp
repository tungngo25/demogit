<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Đăng nhập</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
  	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500&display=swap&subset=vietnamese" rel="stylesheet">
    
    <!-- ⚠️ Bootstrap đặt TRƯỚC CSS của bạn -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <!-- ✅ CSS của bạn đặt SAU để ghi đè Bootstrap -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/asset/css/Login.css">
</head>

    

<body>
    <div class="login-container">
        <h3>Đăng nhập</h3>
        <form id="loginForm" action="${pageContext.request.contextPath}/login" method="post">
            <input type="text" id="username" name="username" placeholder="Tên đăng nhập" required />
            <input type="password" id="password" name="password" placeholder="Mật khẩu" required />

            <div class="remember">
                <input type="checkbox" id="remember" />
                <label for="remember">Nhớ mật khẩu</label>
            </div>
				<% if (request.getAttribute("errorMessage") != null) { %>
    				<p style = "color : red ; font-style : italic">(*)Tài khoản hoặc mật khẩu không chính xác</p>
				<% } %>

            
            <button type="submit">Đăng nhập</button>
			
        </form>
    </div>

    <!-- Modals -->
    

    <div class="modal fade" id="errorModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content text-center p-3">
                <h5 id="errorText" class="text-danger fw-semibold">Đăng nhập thất bại!</h5>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    
    
</body>
</html>
