
package com.admin.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.DAO.BookDAOImpl;

@WebServlet("/delete")
public class DeleteBooksServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        try {
            int id = Integer.parseInt(req.getParameter("id"));

            BookDAOImpl dao = new BookDAOImpl();

            if (dao.deleteBooks(id)) {
                session.setAttribute(
                        "succMsg",
                        "Book deleted successfully"
                );
            } else {
                session.setAttribute(
                        "failedMsg",
                        "Something went wrong"
                );
            }

        } catch (NumberFormatException e) {

            session.setAttribute(
                    "failedMsg",
                    "Invalid book ID"
            );

        } catch (Exception e) {

            e.printStackTrace();

            session.setAttribute(
                    "failedMsg",
                    "Something went wrong"
            );
        }

        resp.sendRedirect(
                req.getContextPath() + "/admin/all_books.jsp"
        );
    }
}
