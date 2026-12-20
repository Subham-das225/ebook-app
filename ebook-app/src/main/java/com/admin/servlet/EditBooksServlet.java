
package com.admin.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.DAO.BookDAOImpl;
import com.entity.BookDtls;

@WebServlet("/edit_books")
public class EditBooksServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        HttpSession session = req.getSession();

        try {

            // Get form data
            int id = Integer.parseInt(req.getParameter("id"));

            String bname = req.getParameter("bname");
            String author = req.getParameter("author");
            String priceStr = req.getParameter("price");
            String status = req.getParameter("bstatus");

            // Convert String price into Double
            Double price = Double.parseDouble(priceStr);

            if (id <= 0 || price < 0 || !Double.isFinite(price)) {
                throw new NumberFormatException();
            }

            // Create BookDtls object
            BookDtls b = new BookDtls();

            b.setBookId(id);
            b.setBookName(bname);
            b.setAuthor(author);
            b.setPrice(price);
            b.setStatus(status);

            // Update book
            BookDAOImpl dao = new BookDAOImpl();

            boolean f = dao.updateEditBooks(b);

            if (f) {
                session.setAttribute("succMsg",
                        "Book updated successfully");
            } else {
                session.setAttribute("failedMsg",
                        "Something went wrong on the server");
            }

        } catch (NumberFormatException e) {

            session.setAttribute("failedMsg",
                    "Invalid book ID or price");

        } catch (Exception e) {

            e.printStackTrace();

            session.setAttribute("failedMsg",
                    "Server error while updating book");
        }

        resp.sendRedirect(req.getContextPath() + "/admin/all_books.jsp");
    }
}
