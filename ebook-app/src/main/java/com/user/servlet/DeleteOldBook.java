package com.user.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.DAO.BookDAOImpl;
import com.entity.User;

@WebServlet("/delete_old_book")
public class DeleteOldBook extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("userobj");
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            // always use the logged-in user's email so nobody can delete someone else's book
            if (new BookDAOImpl().oldBookDelete(user.getEmail(), "Old", id)) {
                session.setAttribute("succMsg", "Old book deleted successfully");
            } else {
                session.setAttribute("failedMsg", "Something went wrong on the server");
            }
        } catch (NumberFormatException e) {
            session.setAttribute("failedMsg", "Invalid request");
        }
        resp.sendRedirect("old_book.jsp");
    }
}
