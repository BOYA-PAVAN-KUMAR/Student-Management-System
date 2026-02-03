package com.sms.servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.sms.daoimpl.AdminDAOImpl;
import com.sms.models.Admin;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // DAO object
        AdminDAOImpl adminDAO = new AdminDAOImpl();

        // Authenticate admin
        Admin admin = adminDAO.login(username, password);

        if (admin != null) {
//              Create session & store Admin OBJECT
            HttpSession session = request.getSession(true);
            
//            session.setAttribute("role", "ADMIN"); // or VIEWER
            session.setAttribute("admin", admin);
//            response.sendRedirect("dashboard.jsp");

//              Redirect to dashboard/index
            response.sendRedirect("index.jsp");

        } else {
//              Invalid login
            response.sendRedirect("login.jsp?error=true");
        }
    }
}
