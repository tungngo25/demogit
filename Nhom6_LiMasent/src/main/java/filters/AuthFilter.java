package filters;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebFilter(urlPatterns = {"/thuthu/*", "/SinhVien/*"})
public class AuthFilter implements Filter {
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);
        
        String uri = req.getRequestURI();
        
        // Kiểm tra đăng nhập
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        String userType = (String) session.getAttribute("userType");
        
        // Kiểm tra quyền truy cập
        if (uri.contains("/thuthu/") && !"thuthu".equals(userType)) {
            resp.sendRedirect(req.getContextPath() + "/SinhVien/dashboard");
            return;
        }
        
        if (uri.contains("/SinhVien/") && !"SinhVien".equals(userType)) {
            resp.sendRedirect(req.getContextPath() + "/thuthu/dashboard");
            return;
        }
        
        chain.doFilter(request, response);
    }
    
    @Override
    public void destroy() {}
}