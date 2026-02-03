package com.sms.servlets;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.sms.dao.DepartmentDAO;
import com.sms.dao.FacultyDAO;
import com.sms.daoimpl.DepartmentDAOImpl;
import com.sms.daoimpl.FacultyDAOImpl;
import com.sms.models.Department;
import com.sms.models.Faculty;

/**
 * Servlet implementation class DepartmentFacultyServlet
 */
@WebServlet("/DepartmentFacultyServlet")
public class DepartmentFacultyServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DepartmentFacultyServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int deptId = Integer.parseInt(req.getParameter("deptId"));

        DepartmentDAOImpl deptDao = new DepartmentDAOImpl();
        FacultyDAO facultyDao = new FacultyDAOImpl();

        Department dept = deptDao.getDepartmentById(deptId);
        Faculty hod = facultyDao.getHodByDepartment(deptId);
        List<Faculty> facultyList = facultyDao.getFacultyByDepartment(deptId);

        req.setAttribute("department", dept);
        req.setAttribute("hod", hod);
        req.setAttribute("facultyList", facultyList);

        req.getRequestDispatcher("departmentDetails.jsp").forward(req, resp);
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
