package com.sms.servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.sms.daoimpl.StudentDAOImpl;
import com.sms.models.Student;

/**
 * Servlet implementation class AddStudentServlet
 */
@WebServlet("/AddStudentServlet")
public class AddStudentServlet extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		

        int id = Integer.parseInt(request.getParameter("id"));
        String firstname = request.getParameter("firstname");
        String lastname = request.getParameter("lastname");
        int age = Integer.parseInt(request.getParameter("age"));
        String email = request.getParameter("email");
        String branch = request.getParameter("branch");

        Student student = new Student(id, firstname, lastname, age, email, branch);

        StudentDAOImpl studentDAOImpl = new StudentDAOImpl();
		try {
			studentDAOImpl.addStudent(student);
		} catch (Exception e) {
			e.printStackTrace();
		}

        response.sendRedirect("ViewStudentsServlet");
		
	}

}
