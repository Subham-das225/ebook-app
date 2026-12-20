package com.filter;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/** Pages and servlets that need a logged-in (normal) user. */
@WebFilter(urlPatterns = {
        "/cart", "/remove_book", "/order", "/add_old_book", "/delete_old_book", "/update_profile",
        "/cart.jsp", "/setting.jsp", "/sell_book.jsp", "/old_book.jsp", "/edit_profile.jsp",
        "/my_order.jsp", "/order_success.jsp" })
public class UserFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);

        if (session != null && session.getAttribute("userobj") != null) {
            chain.doFilter(request, response);
        } else {
            if (session == null) {
                session = req.getSession();
            }
            session.setAttribute("failedMsg", "Please login first");
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
        }
    }
}
