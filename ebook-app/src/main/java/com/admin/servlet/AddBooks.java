package com.admin.servlet;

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
import com.util.FileUploadUtil;

@WebServlet("/add_books")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024)
public class AddBooks extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession();

        try {
            String bookName = req.getParameter("bname");
            String author = req.getParameter("author");
            Double price = Double.parseDouble(req.getParameter("price"));
            String categories = req.getParameter("categories");
            String status = req.getParameter("bstatus");
             // validate numeric
            Part part = req.getPart("bimg");
            String fileName = FileUploadUtil.saveBookImage(part, getServletContext());

            BookDtls b = new BookDtls(bookName, author, price, categories, status,
                    fileName == null ? "default.jpg" : fileName, "admin");
            System.out.println(b);

            if (new BookDAOImpl().addBooks(b)) {
                session.setAttribute("succMsg", "Book added successfully");
            } else {
                session.setAttribute("failedMsg", "Something went wrong on the server");
            }
        } catch (NumberFormatException e) {
            session.setAttribute("failedMsg", "Price must be a number");
        }
        resp.sendRedirect("admin/add_books.jsp");
    }
}
