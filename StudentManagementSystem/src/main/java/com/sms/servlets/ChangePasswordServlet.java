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

/**
 * Servlet implementation class ChangePasswordServlet
 */
@WebServlet("/ChangePasswordServlet")
public class ChangePasswordServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ChangePasswordServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    HttpSession session = request.getSession(false);
    Admin admin = (Admin) session.getAttribute("admin");

    if (admin == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String oldPass = request.getParameter("oldPassword");
    String newPass = request.getParameter("newPassword");

//      NULL SAFE CHECK
    if (admin.getPassword() == null || !admin.getPassword().equals(oldPass)) {
        request.setAttribute("error", "Old password is incorrect");
        request.getRequestDispatcher("ChangePassword.jsp").forward(request, response);
        return;
    }

    AdminDAOImpl dao = new AdminDAOImpl();
    dao.updatePassword(admin.getId(), newPass);

//      update session password
    admin.setPassword(newPass);
    session.setAttribute("admin", admin);

    response.sendRedirect("profile.jsp");
}


}
