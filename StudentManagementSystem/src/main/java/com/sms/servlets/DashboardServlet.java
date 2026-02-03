package com.sms.servlets;

import com.sms.daoimpl.StudentDAOImpl;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.Map;

@WebServlet("/DashboardServlet")
public class DashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        StudentDAOImpl dao = new StudentDAOImpl();

        try {
            int totalStudents = dao.getTotalStudents();
            Map<String, Integer> branchCount =
                    dao.getStudentCountByBranch();

            request.setAttribute("totalStudents", totalStudents);
            request.setAttribute("branchCount", branchCount);
            request.setAttribute("cseCount", dao.getCountByBranch("CSE"));
            request.setAttribute("eceCount", dao.getCountByBranch("ECE"));
            request.setAttribute("itCount", dao.getCountByBranch("IT"));
            request.setAttribute("eeeCount", dao.getCountByBranch("EEE"));
            request.setAttribute("mechCount", dao.getCountByBranch("MECH"));
            request.setAttribute("civilCount", dao.getCountByBranch("CIVIL"));
            request.setAttribute("hasCount", dao.getCountByBranch("HAS"));
            request.setAttribute("aimlCount", dao.getCountByBranch("AIML"));
            request.setAttribute("csdCount", dao.getCountByBranch("CSD"));
            
            

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.getRequestDispatcher("dashboard.jsp")
               .forward(request, response);
    }
}
