<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.*, java.util.List" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    ThuThu thuThu = (ThuThu) session.getAttribute("user");
    if (thuThu == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản lý Sách</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }
        .navbar {
            background: rgba(255,255,255,0.95);
            color: #333;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 100;
        }
        .navbar h1 { 
            font-size: 24px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        .navbar a {
            color: #667eea;
            text-decoration: none;
            margin-left: 20px;
            font-weight: 500;
            transition: 0.3s;
        }
        .navbar a:hover { opacity: 0.7; }
        
        .container {
            max-width: 1400px;
            margin: 30px auto;
            padding: 0 20px;
        }
        
        /* Form thêm sách modal style */
        .add-book-section {
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            margin-bottom: 30px;
        }
        .add-book-section h2 {
            margin-bottom: 20px;
            color: #333;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group.full-width {
            grid-column: 1 / -1;
        }
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #555;
        }
        input, select, textarea {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
            transition: 0.3s;
        }
        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102,126,234,0.1);
        }
        textarea {
            resize: vertical;
            min-height: 80px;
            font-family: inherit;
        }
        
        /* Search box */
        .search-box {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            margin-bottom: 30px;
        }
        .search-box h2 {
            margin-bottom: 15px;
            color: #333;
        }
        .search-form {
            display: grid;
            grid-template-columns: 2fr 1fr auto auto;
            gap: 15px;
            align-items: end;
        }
        
        /* Buttons */
        button, .btn {
            padding: 12px 25px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }
        button:hover, .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        .btn-primary {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
        }
        .btn-success {
            background: linear-gradient(135deg, #11998e, #38ef7d);
            color: white;
        }
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        .btn-delete {
            background: linear-gradient(135deg, #eb3349, #f45c43);
            color: white;
            padding: 8px 16px;
            font-size: 12px;
        }
        
        /* Cards Grid */
        .books-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 25px;
            margin-top: 20px;
        }
        
        .book-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            transition: all 0.3s;
            position: relative;
        }
        .book-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 40px rgba(0,0,0,0.2);
        }
        
        .book-card-header {
            background: linear-gradient(135deg, #667eea, #764ba2);
            padding: 20px;
            color: white;
            min-height: 120px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .book-card-title {
            font-size: 18px;
            font-weight: 700;
            margin-bottom: 8px;
            line-height: 1.3;
        }
        .book-card-category {
            background: rgba(255,255,255,0.2);
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            display: inline-block;
            backdrop-filter: blur(10px);
        }
        
        .book-card-body {
            padding: 20px;
        }
        .book-description {
            color: #666;
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 15px;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
        .book-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 15px;
            border-top: 2px solid #f0f0f0;
        }
        .book-price {
            font-size: 24px;
            font-weight: 700;
            background: linear-gradient(135deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        .book-price-label {
            font-size: 12px;
            color: #999;
            display: block;
        }
        
        .book-actions {
            display: flex;
            gap: 10px;
        }
        
        .result-info {
            background: white;
            padding: 15px 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            color: #667eea;
            font-weight: 600;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .empty-state {
            text-align: center;
            padding: 80px 20px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.1);
        }
        .empty-state-icon {
            font-size: 80px;
            margin-bottom: 20px;
        }
        .empty-state h3 {
            color: #333;
            margin-bottom: 10px;
        }
        .empty-state p {
            color: #999;
            margin-bottom: 20px;
        }
        
        .alert {
            padding: 15px 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-weight: 500;
        }
        .alert-success {
            background: #d4edda;
            color: #155724;
        }
        .alert-error {
            background: #f8d7da;
            color: #721c24;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <h1>📚 Quản lý Sách</h1>
        <div>
            <a href="<%= request.getContextPath() %>/thuthu/dashboard">← Dashboard</a>
            <a href="<%= request.getContextPath() %>/logout">Đăng xuất</a>
        </div>
    </div>
    
    <div class="container">
        <% if (request.getParameter("success") != null) { %>
            <div class="alert alert-success">✅ Thao tác thành công!</div>
        <% } %>
        <% if (request.getParameter("error") != null) { %>
            <div class="alert alert-error">❌ Có lỗi xảy ra. Vui lòng thử lại!</div>
        <% } %>
        
        <!-- FORM THÊM SÁCH -->
        <div class="add-book-section">
            <h2>➕ Thêm Sách Mới</h2>
            <form method="post" action="<%= request.getContextPath() %>/thuthu/sach" enctype="multipart/form-data">
                <input type="hidden" name="action" value="add">
                
                <div class="form-grid">
                    <div class="form-group">
                        <label>📖 Tên sách:</label>
                        <input type="text" name="tenSach" placeholder="Nhập tên sách..." required>
                    </div>
                    
                    <div class="form-group">
                        <label>📁 Loại sách:</label>
                        <select name="maLoai" required>
                            <option value="">-- Chọn loại --</option>
                            <c:forEach items="${listLoai}" var="loai">
                                <option value="${loai.maLoai}">${loai.tenLoai}</option>
                            </c:forEach>
                        </select>
                    </div>
                    
                    <div class="form-group full-width">
                        <label>📝 Mô tả:</label>
                        <textarea name="moTa" placeholder="Nhập mô tả sách..." rows="3"></textarea>
                    </div>
                    
                    <div class="form-group">
                        <label>🖼️ Ảnh bìa sách:</label>
                        <input type="file" name="anhBia" accept="image/*" 
                               style="padding: 10px; border: 2px dashed #667eea;">
                        <small style="color: #999; display: block; margin-top: 5px;">
                            📌 Chấp nhận: JPG, PNG, GIF (Max: 10MB)
                        </small>
                    </div>
                    
                    <div class="form-group">
                        <label>💰 Giá thuê (VNĐ/ngày):</label>
                        <input type="number" name="giaThue" step="1000" placeholder="15000" required>
                    </div>
                </div>
                
                <button type="submit" class="btn-primary">➕ Thêm Sách</button>
            </form>
        </div>
        
        <!-- SEARCH BOX -->
        <div class="search-box">
            <h2>🔍 Tìm kiếm Sách</h2>
            <form class="search-form" method="get" action="<%= request.getContextPath() %>/thuthu/sach">
                <input type="hidden" name="action" value="search">
                
                <div>
                    <input type="text" name="keyword" placeholder="Nhập tên sách..." value="${keyword}">
                </div>
                
                <div>
                    <select name="maLoai">
                        <option value="0">-- Tất cả loại --</option>
                        <c:forEach items="${listLoai}" var="loai">
                            <option value="${loai.maLoai}" ${selectedMaLoai == loai.maLoai ? 'selected' : ''}>
                                ${loai.tenLoai}
                            </option>
                        </c:forEach>
                    </select>
                </div>
                
                <button type="submit" class="btn-success">🔍 Tìm</button>
                <a href="<%= request.getContextPath() %>/thuthu/sach" class="btn-secondary">🔄 Reset</a>
            </form>
            
            <c:if test="${not empty keyword}">
                <div class="result-info">
                    📊 Tìm thấy <strong>${listSach.size()}</strong> kết quả cho "<strong>${keyword}</strong>"
                </div>
            </c:if>
        </div>
        
        <!-- BOOKS GRID -->
        <c:choose>
            <c:when test="${empty listSach}">
                <div class="empty-state">
                    <div class="empty-state-icon">📚</div>
                    <h3>Không tìm thấy sách nào!</h3>
                    <p>Thử tìm kiếm với từ khóa khác hoặc thêm sách mới</p>
                    <c:if test="${not empty keyword}">
                        <a href="<%= request.getContextPath() %>/thuthu/sach" class="btn-primary">
                            ← Xem tất cả sách
                        </a>
                    </c:if>
                </div>
            </c:when>
            <c:otherwise>
                <div class="books-grid">
                    <c:forEach items="${listSach}" var="sach">
                        <div class="book-card">
                            <div class="book-card-header">
                                <div>
                                    <div class="book-card-title">${sach.tenSach}</div>
                                    <span class="book-card-category">📁 ${sach.tenLoai}</span>
                                </div>
                            </div>
                            
                            <div class="book-card-body">
                                <p class="book-description">
                                    <c:choose>
                                        <c:when test="${not empty sach.moTa}">
                                            ${sach.moTa}
                                        </c:when>
                                        <c:otherwise>
                                            <em style="color: #ccc;">Chưa có mô tả</em>
                                        </c:otherwise>
                                    </c:choose>
                                </p>
                                
                                <div class="book-meta">
                                    <div>
                                        <span class="book-price-label">Giá thuê</span>
                                        <div class="book-price">${sach.giaThue}₫</div>
                                    </div>
                                    
                                    <div class="book-actions">
                                        <a href="<%= request.getContextPath() %>/thuthu/sach?action=delete&id=${sach.maSach}" 
                                           onclick="return confirm('Bạn có chắc muốn xóa sách này?')">
                                            <button class="btn-delete">🗑️ Xóa</button>
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>