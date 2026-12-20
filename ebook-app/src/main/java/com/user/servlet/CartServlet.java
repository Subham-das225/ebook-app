package com.user.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.DAO.BookDAOImpl;
import com.DAO.CartDAOImpl;
import com.entity.BookDtls;
import com.entity.Cart;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        try {
            int bid = Integer.parseInt(req.getParameter("bid"));
            int uid = Integer.parseInt(req.getParameter("uid"));

            BookDtls b = new BookDAOImpl().getBookById(bid);
            CartDAOImpl dao = new CartDAOImpl();

            if (b == null) {
                session.setAttribute("failedMsg", "Book not found");
            } else if (dao.exists(bid, uid)) {
                session.setAttribute("failedMsg", "Book is already in your cart");
            } else {
                Cart c = new Cart();
                c.setBid(bid);
                c.setUserId(uid);
                c.setBookName(b.getBookName());
                c.setAuthor(b.getAuthor());
                c.setPrice(b.getPrice());
                c.setTotalPrice(b.getPrice());


                if (dao.addCart(c)) {
                    session.setAttribute("addCart", "Book added to cart");
                } else {
                    session.setAttribute("failedMsg", "Something went wrong on the server");
                }
            }
        } catch (NumberFormatException e) {
            session.setAttribute("failedMsg", "Invalid request");
        }

        String back = req.getHeader("Referer");
        resp.sendRedirect(back != null ? back : "index.jsp");
    }
}
