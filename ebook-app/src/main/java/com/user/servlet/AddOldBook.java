
package com.user.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import com.DAO.BookDAOImpl;
import com.entity.BookDtls;
import com.entity.User;
import com.util.FileUploadUtil;

@WebServlet("/add_old_book")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024)
public class AddOldBook extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("userobj");

        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        try {
            String bookName = req.getParameter("bname");
            String author = req.getParameter("author");
            String price = req.getParameter("price");

            // Convert String into Double
            Double priceValue = Double.parseDouble(price);

            if (priceValue <= 0) {
                session.setAttribute("failedMsg",
                        "Price must be greater than zero");
                resp.sendRedirect("sell_book.jsp");
                return;
            }

            Part part = req.getPart("bimg");

            String fileName = FileUploadUtil.saveBookImage(
                    part, getServletContext());

            BookDtls b = new BookDtls(
                    bookName,
                    author,
                    priceValue,
                    "Old",
                    "Active",
                    fileName == null ? "default.jpg" : fileName,
                    user.getEmail()
            );

            if (new BookDAOImpl().addBooks(b)) {

                session.setAttribute("succMsg",
                        "Book added successfully");

            } else {

                session.setAttribute("failedMsg",
                        "Something went wrong on the server");
            }

        } catch (NumberFormatException e) {

            session.setAttribute("failedMsg",
                    "Price must be a number");

        } catch (Exception e) {

            e.printStackTrace();

            session.setAttribute("failedMsg",
                    "Something went wrong: " + e.getMessage());
        }

        resp.sendRedirect("sell_book.jsp");
    }
}
