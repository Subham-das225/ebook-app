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

/** Only a logged-in admin may open /admin/* pages or call the admin servlets. */
@WebFilter(urlPatterns = { "/admin/*", "/add_books", "/edit_books", "/delete" })
public class AdminFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);

        if (session != null && session.getAttribute("adminobj") != null) {
            chain.doFilter(request, response);
        } else {
            if (session == null) {
                session = req.getSession();
            }
            session.setAttribute("failedMsg", "Please login as admin");
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
        }
    }
}
