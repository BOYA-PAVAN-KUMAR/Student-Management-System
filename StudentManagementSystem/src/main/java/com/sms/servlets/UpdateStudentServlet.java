package com.sms.servlets;

import com.sms.daoimpl.StudentDAOImpl;
import com.sms.models.Student;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateStudentServlet")
public class UpdateStudentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            Student s = new Student();

            s.setId(Integer.parseInt(request.getParameter("id")));
            s.setFirstname(request.getParameter("firstname"));
            s.setLastName(request.getParameter("lastname"));
            s.setAge(Integer.parseInt(request.getParameter("age")));
            s.setEmail(request.getParameter("email"));
            s.setBranch(request.getParameter("branch"));

            StudentDAOImpl dao = new StudentDAOImpl();
            dao.updateStudent(s);

            //  REDIRECT TO VIEW
            response.sendRedirect("ViewStudentsServlet?success=true");


        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
