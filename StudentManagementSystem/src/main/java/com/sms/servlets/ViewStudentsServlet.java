package com.sms.servlets;

import com.sms.daoimpl.StudentDAOImpl;
import com.sms.models.Student;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;


@WebServlet("/ViewStudentsServlet")
public class ViewStudentsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        StudentDAOImpl dao = new StudentDAOImpl();

//      Fetch students from DB (sorted)
        List<Student> students = null;
		try {
			students = dao.getAllStudents();
		} catch (SQLException e) {
			e.printStackTrace();
		}

//      IMPORTANT: Set attribute
        request.setAttribute("students", students);

//      Forward to JSP
        RequestDispatcher rd =
                request.getRequestDispatcher("viewStudents.jsp");
        rd.forward(request, response);
    }
}
