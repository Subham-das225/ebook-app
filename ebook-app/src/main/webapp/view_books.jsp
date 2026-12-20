
<%@ page import="com.DAO.BookDAOImpl" %>
<%@ page import="com.entity.BookDtls" %>
<%@ page import="com.entity.User" %>
<%@ page import="com.util.Html" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Ebook : View Book</title>

    <%@ include file="all_component/allCss.jsp" %>
</head>

<body style="background-color: #f7f7f7;">

<%@ include file="all_component/navbar.jsp" %>

<%
    // Get logged-in user from session
    User loggedInUser = (User) session.getAttribute("userobj");

    BookDtls b = null;

    try {
        String bid = request.getParameter("bid");

        if (bid != null && !bid.trim().isEmpty()) {
            b = new BookDAOImpl().getBookById(Integer.parseInt(bid));
        }

    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<div class="container p-3">

    <% if (b == null) { %>

    <h4 class="text-center text-danger mt-4">
        Book not found.
    </h4>

    <% } else { %>

    <div class="row">

        <!-- Book Image and Details -->

        <div class="col-md-6 text-center p-5 border bg-white">

            <img
                    src="<%=request.getContextPath()%>/book/<%=Html.esc(b.getPhotoName())%>"
                    style="height:200px; width:150px; object-fit:contain;"
                    alt="Book Cover">

            <h4 class="mt-3">
                Book Name:
                <span class="text-success">
                    <%=Html.esc(b.getBookName())%>
                </span>
            </h4>

            <h4>
                Author Name:
                <span class="text-success">
                    <%=Html.esc(b.getAuthor())%>
                </span>
            </h4>

            <h4>
                Category:
                <span class="text-success">
                    <%=Html.esc(b.getBookCategory())%>
                </span>
            </h4>

        </div>

        <!-- Book Information -->

        <div class="col-md-6 text-center p-5 border bg-white">

            <h2>
                <%=Html.esc(b.getBookName())%>
            </h2>

            <% if ("Old".equalsIgnoreCase(b.getBookCategory())) { %>

            <h5 class="text-primary">
                Contact the seller
            </h5>

            <h5 class="text-primary">
                <i class="far fa-envelope"></i>
                Email: <%=Html.esc(b.getEmail())%>
            </h5>

            <% } %>

            <div class="row mt-3">

                <div class="col-md-4 text-danger p-2">
                    <i class="fas fa-money-bill-wave fa-2x"></i>
                    <p>Cash On Delivery</p>
                </div>

                <div class="col-md-4 text-danger p-2">
                    <i class="fas fa-undo-alt fa-2x"></i>
                    <p>Return Available</p>
                </div>

                <div class="col-md-4 text-danger p-2">
                    <i class="fas fa-truck-moving fa-2x"></i>
                    <p>Free Shipping</p>
                </div>

            </div>

            <!-- Old Book -->

            <% if ("Old".equalsIgnoreCase(b.getBookCategory())) { %>

            <div class="text-center p-3">

                <a href="<%=request.getContextPath()%>/index.jsp"
                   class="btn btn-success">
                    <i class="fas fa-cart-plus"></i>
                    Continue Shopping
                </a>

                <a href="#"
                   class="btn btn-danger disabled">
                    <i class="fas fa-rupee-sign"></i>
                    <%=b.getPrice()%>
                </a>

            </div>

            <% } else { %>

            <!-- New / Recent Book -->

            <div class="text-center p-3">

                <% if (loggedInUser == null) { %>

                <a href="<%=request.getContextPath()%>/login.jsp"
                   class="btn btn-primary">
                    <i class="fas fa-cart-plus"></i>
                    Add Cart
                </a>

                <% } else { %>

                <a href="<%=request.getContextPath()%>/cart?bid=<%=b.getBookId()%>&uid=<%=loggedInUser.getId()%>"
                   class="btn btn-primary">
                    <i class="fas fa-cart-plus"></i>
                    Add Cart
                </a>

                <% } %>

                <a href="#"
                   class="btn btn-danger disabled">
                    <i class="fas fa-rupee-sign"></i>
                    <%=b.getPrice()%>
                </a>

            </div>

            <% } %>

        </div>

    </div>

    <% } %>

</div>

<%@ include file="all_component/footer.jsp" %>

</body>
</html>
