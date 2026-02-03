package com.sms.servlets;

import java.io.File;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.sms.daoimpl.AdminDAOImpl;
import com.sms.models.Admin;

/**
 * Servlet implementation class UploadProfilePicServlet
 */
@WebServlet("/UploadProfilePicServlet")
@MultipartConfig(
	    fileSizeThreshold = 1024 * 1024,   // 1MB
	    maxFileSize = 1024 * 1024 * 5,      // 5MB
	    maxRequestSize = 1024 * 1024 * 10 )  // 10MB
public class UploadProfilePicServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UploadProfilePicServlet() {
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
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		HttpSession session = request.getSession(false);
        Admin admin = (Admin) session.getAttribute("admin");

        if (admin == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Part part = request.getPart("profilePic");
        String fileName = part.getSubmittedFileName();

        // Upload folder
        String uploadPath = getServletContext().getRealPath("") +
                File.separator + "uploads" + File.separator + "profile";

        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdirs();

        part.write(uploadPath + File.separator + fileName);

        // Save filename in DB
        AdminDAOImpl dao = new AdminDAOImpl();
        dao.updateProfilePic(admin.getId(), fileName);

        // Update session
        admin.setProfilePic(fileName);
        session.setAttribute("admin", admin);

        response.sendRedirect("profile.jsp");
	}

}
