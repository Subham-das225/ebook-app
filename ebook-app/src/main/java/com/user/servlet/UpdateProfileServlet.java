package com.user.servlet;

import java.io.IOException;
import com.DB.DBConnect;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.DAO.UserDAOImpl;
import com.entity.User;

@WebServlet("/update_profile")
public class UpdateProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession();
        User current = (User) session.getAttribute("userobj");

        String name = req.getParameter("fname");
        String email = req.getParameter("email");
        String phno = req.getParameter("phno");
        String password = req.getParameter("password");

        UserDAOImpl dao = new UserDAOImpl(DBConnect.getConn());
        if (password != null && dao.checkPassword(current.getId(), password)) {
            User us = new User();
            us.setId(current.getId());
            us.setName(name);
            us.setEmail(email);
            us.setPhno(phno);

            if (dao.updateProfile(us)) {
                current.setName(name);
                current.setEmail(email);
                current.setPhno(phno);
                session.setAttribute("userobj", current);
                session.setAttribute("succMsg", "Profile updated successfully");
            } else {
                session.setAttribute("failedMsg", "Something went wrong on the server");
            }
        } else {
            session.setAttribute("failedMsg", "Your password is incorrect");
        }
        resp.sendRedirect("edit_profile.jsp");
    }
}
