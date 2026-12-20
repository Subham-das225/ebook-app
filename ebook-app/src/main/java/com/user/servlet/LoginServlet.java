
package com.user.servlet;

import java.io.IOException;

import com.DAO.UserDAOImpl;
import com.DB.DBConnect;
import com.entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        try {

            UserDAOImpl dao =
                    new UserDAOImpl(DBConnect.getConn());

            User us = dao.login(email, password);

            if (us != null) {

                session.setAttribute("userobj", us);

                if ("admin".equalsIgnoreCase(us.getRole())) {

                    resp.sendRedirect(req.getContextPath()
                            + "/admin/home.jsp");

                } else {

                    resp.sendRedirect(req.getContextPath()
                            + "/index.jsp");
                }

                return;

            } else {

                session.setAttribute("failedMsg",
                        "Invalid Email or Password");

                resp.sendRedirect(req.getContextPath()
                        + "/login.jsp");
                return;
            }

        } catch (Exception e) {

            e.printStackTrace();

            session.setAttribute("failedMsg",
                    "Login failed. Please check database connection.");

            resp.sendRedirect(req.getContextPath()
                    + "/login.jsp");
        }
    }
}
