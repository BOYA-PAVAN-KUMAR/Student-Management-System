package com.sms.servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.sms.dao.FacultyDAO;
import com.sms.daoimpl.FacultyDAOImpl;
import com.sms.models.Faculty;

/**
 * Servlet implementation class AddFacultyServlet
 */
@WebServlet("/AddFacultyServlet")
public class AddFacultyServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AddFacultyServlet() {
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
	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String name = req.getParameter("name");
        String email = req.getParameter("email");
        int deptId = Integer.parseInt(req.getParameter("deptId"));

        Faculty f = new Faculty();
        f.setName(name);
        f.setEmail(email);
        f.setDeptId(deptId);
        f.setRole("FACULTY");
        f.setHod(false);

        FacultyDAO dao = new FacultyDAOImpl();
        dao.addFaculty(f);

        resp.sendRedirect("DepartmentFacultyServlet?deptId=" + deptId);
    }

}
