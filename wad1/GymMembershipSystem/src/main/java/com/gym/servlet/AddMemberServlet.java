package com.gym.servlet;

import java.io.IOException;
import java.sql.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.gym.dao.MemberDAO;
import com.gym.dao.MemberDAOImpl;
import com.gym.model.Member;

@WebServlet("/AddMemberServlet")
public class AddMemberServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
    	System.out.println("AddMemberServlet is running");

        try {
            // Get form values
            String name = req.getParameter("name");
            String membershipType = req.getParameter("membershiptype");
            String startDateStr = req.getParameter("startdate");
            String endDateStr = req.getParameter("enddate");

            // Validation
            if (name == null || name.trim().isEmpty() ||
                membershipType == null || membershipType.trim().isEmpty() ||
                startDateStr == null || endDateStr == null) {

                res.sendRedirect("add_member.jsp?error=All fields are required");
                return;
            }

            // Convert String to SQL Date
            Date startDate = Date.valueOf(startDateStr);
            Date endDate = Date.valueOf(endDateStr);

            // Create Member object
            Member m = new Member();
            m.setName(name);
            m.setMembershipType(membershipType);
            m.setStartDate(startDate);
            m.setEndDate(endDate);
            System.out.println(req.getParameter("name"));
            System.out.println(req.getParameter("membershiptype"));
            System.out.println(req.getParameter("startdate"));
            System.out.println(req.getParameter("enddate"));

            // Save to DB
            MemberDAO dao = new MemberDAOImpl();
            dao.addMember(m);

            // Redirect to view page
            res.sendRedirect("ViewMemberServlet");

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("add_member.jsp?error=Invalid Data Format");
        }
    }
}