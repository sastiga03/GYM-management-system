package com.gym.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.gym.dao.MemberDAO;
import com.gym.dao.MemberDAOImpl;
import com.gym.model.Member;

@WebServlet("/ViewMemberServlet")
public class ViewMemberServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
            MemberDAO dao = new MemberDAOImpl();
            List<Member> memberList = dao.getAllMembers();

            req.setAttribute("members", memberList);

            RequestDispatcher rd =
                    req.getRequestDispatcher("view_members.jsp");
            rd.forward(req, res);

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("index.jsp?error=Unable to load members");
        }
    }
}