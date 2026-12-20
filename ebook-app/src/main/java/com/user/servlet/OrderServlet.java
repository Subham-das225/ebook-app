package com.user.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.DAO.BookOrderDAOImpl;
import com.DAO.CartDAOImpl;
import com.entity.BookOrder;
import com.entity.Cart;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession();

        try {
            int id = Integer.parseInt(req.getParameter("id"));
            String name = req.getParameter("username");
            String email = req.getParameter("email");
            String phno = req.getParameter("phno");
            String address = req.getParameter("address");
            String landmark = req.getParameter("landmark");
            String city = req.getParameter("city");
            String state = req.getParameter("state");
            String pincode = req.getParameter("pincode");
            String paymentType = req.getParameter("payment");

            String fullAdd = address + ", " + landmark + ", " + city + ", " + state + ", " + pincode;

            if (paymentType == null || "noselect".equals(paymentType)) {
                session.setAttribute("failedMsg", "Please choose a payment method");
                resp.sendRedirect("cart.jsp");
                return;
            }

            List<Cart> cartItems = new CartDAOImpl().getBookByUser(id);
            if (cartItems.isEmpty()) {
                session.setAttribute("failedMsg", "Your cart is empty, add some books first");
                resp.sendRedirect("cart.jsp");
                return;
            }

            String orderId = "BOOK-ORD-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
            List<BookOrder> orders = new ArrayList<>();
            for (Cart c : cartItems) {
                BookOrder o = new BookOrder();
                o.setOrderId(orderId);
                o.setUserName(name);
                o.setEmail(email);
                o.setPhno(phno);
                o.setFullAdd(fullAdd);
                o.setBookName(c.getBookName());
                o.setAuthor(c.getAuthor());
                o.setPrice(String.valueOf(c.getPrice()));
                o.setPaymentType(paymentType);
                orders.add(o);
            }

            if (new BookOrderDAOImpl().saveOrder(orders, id)) {
                resp.sendRedirect("order_success.jsp");
            } else {
                session.setAttribute("failedMsg", "Your order failed, please try again");
                resp.sendRedirect("cart.jsp");
            }
        } catch (NumberFormatException e) {
            session.setAttribute("failedMsg", "Invalid request");
            resp.sendRedirect("cart.jsp");
        }
    }
}
