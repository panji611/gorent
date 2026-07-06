/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package filter;

/**
 *
 * @author Panji
 */
import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebFilter(filterName = "AuthFilter", urlPatterns = {"/*"})
public class AuthFilter implements Filter {
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, 
                         FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);
        
        String uri = req.getRequestURI();
        String contextPath = req.getContextPath();
        
        // Halaman yang TIDAK perlu autentikasi
        if (uri.equals(contextPath + "/") ||
            uri.equals(contextPath + "/index.jsp") ||
            uri.equals(contextPath + "/register.jsp") ||
            uri.equals(contextPath + "/Login") ||
            uri.equals(contextPath + "/Register") ||
            uri.contains("/css/") ||
            uri.contains("/js/")) {
            
            chain.doFilter(request, response);
            return;
        }
        
        // Cek session
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect(contextPath + "/index.jsp?error=Sesi telah berakhir, silakan login kembali");
            return;
        }
        
        chain.doFilter(request, response);
    }
    
    @Override
    public void destroy() {}
}