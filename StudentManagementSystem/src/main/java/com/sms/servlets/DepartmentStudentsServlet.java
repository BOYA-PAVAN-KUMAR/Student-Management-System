package com.sms.servlets;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.sms.daoimpl.StudentDAOImpl;
import com.sms.models.Student;

/**
 * Servlet implementation class DepartmentStudentsServlet
 */
@WebServlet("/DepartmentStudentsServlet")
public class DepartmentStudentsServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DepartmentStudentsServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String branch = request.getParameter("branch");

        StudentDAOImpl dao = new StudentDAOImpl();
        List<Student> students = dao.getStudentsByBranch(branch);

        request.setAttribute("branch", branch);
        request.setAttribute("students", students);
        request.getRequestDispatcher("departmentStudents.jsp").forward(request, response);
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
