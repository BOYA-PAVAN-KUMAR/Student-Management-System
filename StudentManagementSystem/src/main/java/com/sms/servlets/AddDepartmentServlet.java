package com.sms.servlets;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.sms.dao.DepartmentDAO;
import com.sms.dao.FacultyDAO;
import com.sms.daoimpl.DepartmentDAOImpl;
import com.sms.daoimpl.FacultyDAOImpl;
import com.sms.models.Faculty;

@WebServlet("/AddDepartmentServlet")
public class AddDepartmentServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        FacultyDAO facultyDAO = new FacultyDAOImpl();
        List<Faculty> hodList = facultyDAO.getAllHods();

        req.setAttribute("hodList", hodList);
        req.getRequestDispatcher("/WEB-INF/addDepartment.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int deptId = Integer.parseInt(req.getParameter("deptId"));
        String deptName = req.getParameter("deptName");
        int hodId = Integer.parseInt(req.getParameter("hodId"));

        DepartmentDAO dao = new DepartmentDAOImpl();
        boolean added = dao.addDepartment(deptId, deptName, hodId);

        if (added) {
            resp.sendRedirect("ViewDepartmentsServlet");
        } else {
            req.setAttribute("msg", "❌ Department already exists / Failed");
            doGet(req, resp);
        }
    }
}
