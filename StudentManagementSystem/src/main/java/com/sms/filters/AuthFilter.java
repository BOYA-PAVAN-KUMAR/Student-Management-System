package com.sms.filters;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.*;

@WebFilter(urlPatterns = {
    "/dashboard.jsp",
    "/profile.jsp",
    "/EditProfile.jsp",
    "/ChangePassword.jsp",
    "/ViewStudentsServlet",
    "/UploadProfilePicServlet",
    "/UpdateProfileServlet",
    "/ChangePasswordServlet"
})
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        chain.doFilter(req, res);
    }
}
