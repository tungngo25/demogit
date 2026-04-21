<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    // Lấy thông tin người dùng từ session
    String username = (String) session.getAttribute("fullName");
%>
<!DOCTYPE html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Hướng dẫn</title>
    <link
      href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
      rel="stylesheet"
    />

    <link
      rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css"
    />

  <link rel="stylesheet" href="${pageContext.request.contextPath}/asset/css/styles.css">
  </head>
  <body>
    <style>
      /* Sticky footer */
      html,
      body {
        height: 100%;
      }

      body {
        display: flex;
        flex-direction: column;
        background-color: #efefef;
      }

      main {
        flex: 1; /* đẩy footer xuống cuối */
      }
      h3 {
        font-weight: 700;
      }
      h4 {
        font-weight: 600;
      }
      main a {
        color: #0d47a1;
        text-decoration: underline
      }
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
      }
      h3, main h4 {
        color: #0d47a1;
        font-weight: 600;
      }
      main p {
        line-height: 1.7;
        color: #333;
      }
      @keyframes fadeIn {
        from { opacity: 0; transform: translateY(15px); }
        to { opacity: 1; transform: translateY(0); }
      }
    </style>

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
                <a href="<%= request.getContextPath() %>/sinhvien/lichsu"">Lịch sử mượn sách</a>
                <a href="<%= request.getContextPath() %>/sinhvien/listsach">Danh sách hiện có</a>
              </div>
            </div>

            <a href="HuongDan.jsp">Hướng dẫn</a>

            <div class="account-menu">
            <% if (username == null) { %>
              <a href="${pageContext.request.contextPath}/Login.jsp" id="loginLink"> Đăng nhập </a>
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

    <main class="container mt-4 mb-5">
      <h3 class="mb-4">
        <i class="fa-solid fa-book-open"></i>
        Hướng dẫn mượn sách
      </h3>

      <p>
        Lời đầu tiên, xin cảm ơn bạn đã sử dụng dịch vụ của chúng tôi. Việc mượn
        sách tại hệ thống thư viện được thiết kế nhằm mang đến trải nghiệm nhanh
        chóng, tiện lợi và dễ tiếp cận cho mọi người dùng. Dưới đây là hướng dẫn
        chi tiết từng bước, giúp bạn có thể dễ dàng tiếp cận kho sách phong phú
        và thực hiện thao tác mượn sách chỉ trong vài phút.
      </p>

      <h4 class="mt-4">Bước 1: Đăng nhập vào Website</h4>
      <p>
        Trước tiên, bạn cần đăng nhập bằng tài khoản cá nhân đã được đăng ký
        trên hệ thống. Nếu bạn chưa có tài khoản, hãy chọn mục
        <strong> <a href="#">Đăng ký</a></strong> và điền đầy đủ thông tin cần thiết. Việc đăng
        nhập giúp hệ thống xác nhận danh tính, theo dõi lịch sử mượn sách và đảm
        bảo quyền lợi cho bạn trong quá trình sử dụng dịch vụ.
      </p>

      <h4 class="mt-4">Bước 2: Tìm kiếm sách mà bạn muốn</h4>
      <p>
        Sau khi đăng nhập thành công, hãy sử dụng thanh tìm kiếm 
        trên trang chủ để tìm cuốn sách mà bạn mong muốn. Bạn có thể
        tìm theo tên sách, tên tác giả hoặc chủ đề. Hệ thống sẽ hiển thị thông
        tin chi tiết bao gồm tên sách, tác giả và giá mượn, giúp bạn dễ dàng lựa chọn.
      </p>

      <h4 class="mt-4">Bước 3: Đặt trước</h4>
      <p>
        Khi đã chọn được sách cần mượn, bạn hãy tiến hành bước
        <strong> <a href="#">Đặt trước</a></strong>.
        Hệ thống sẽ ghi nhận yêu cầu của bạn và thông báo cho bạn khi sách sẵn sàng để bạn đến nhận. 
      </p>

      <h4 class="mt-4">Bước 4: Nhận sách</h4>
      <p>
        Sau khi hoàn tất thủ tục đặt trước, bạn chỉ cần đến cơ sở gần nhất của thư viện, 
        mang theo mã xác nhận hoặc thông tin cá nhân để nhân viên hỗ trợ
        bạn nhận sách. Hãy kiểm tra giờ mở cửa của thư viện để đảm bảo bạn đến
        vào thời điểm phù hợp.
      </p>
      <p>
        Nếu như bạn ở quá xa các cơ sở của thư viện. Chúng tôi cũng có dịch vụ
        giao sách tận nơi. Vui lòng <strong> <a href="#">Liên hệ</a> </strong> với bộ phận hỗ trợ khách hàng để biết
        thêm chi tiết về dịch vụ này.
      </p>

      <p class="mt-4">
        Chúng tôi luôn mong muốn quá trình mượn sách của bạn trở nên đơn giản và
        thuận tiện nhất. Nếu có bất kỳ khó khăn hoặc thắc mắc nào, hãy liên hệ
        với đội ngũ hỗ trợ để được giải đáp nhanh chóng.
      </p>
    </main>

    <footer>
      <p>Copyright © 2025 by JavaWeb Group 6 - All Rights Reserved</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
  	<script src="${pageContext.request.contextPath}/asset/js/index.js"></script>
  </body>
</html>