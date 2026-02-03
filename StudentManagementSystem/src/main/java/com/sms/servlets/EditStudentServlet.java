package com.sms.servlets;

import com.sms.daoimpl.StudentDAOImpl;
import com.sms.models.Student;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/EditStudentServlet")
public class EditStudentServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        try {
            StudentDAOImpl dao = new StudentDAOImpl();
            Student student = dao.getStudentById(id);

            request.setAttribute("student", student);
            RequestDispatcher rd = request.getRequestDispatcher("editStudent.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
