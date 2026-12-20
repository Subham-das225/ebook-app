
<%@ page import="com.entity.BookDtls" %>
<%@ page import="com.entity.User" %>
<%@ page import="com.util.Html" %>

<%
    BookDtls cardBook =
            (BookDtls) request.getAttribute("cardBook");

    User cardUser =
            (User) request.getAttribute("cardUser");
%>

<div class="col-md-3 mb-3">
    <div class="card crd-ho h-100">

        <div class="card-body text-center">

            <!-- Book Image -->
            <img
                    alt="Book Cover"
                    src="<%=request.getContextPath()%>/book/<%=Html.esc(cardBook.getPhotoName())%>"
                    style="width: 150px; height: 200px; object-fit: cover;"
                    class="img-thumbnail">

            <!-- Book Name -->
            <p class="mt-2 mb-1">
                <b><%=Html.esc(cardBook.getBookName())%></b>
            </p>

            <!-- Author -->
            <p class="mb-1">
                <%=Html.esc(cardBook.getAuthor())%>
            </p>

            <!-- Category -->
            <p class="mb-1">
                Category: <%=Html.esc(cardBook.getBookCategory())%>
            </p>

            <% if ("Old".equalsIgnoreCase(cardBook.getBookCategory())) { %>

            <div class="row justify-content-center">

                <a href="<%=request.getContextPath()%>/view_books.jsp?bid=<%=cardBook.getBookId()%>"
                   class="btn btn-success btn-sm ml-1">
                    View Details
                </a>

                <a href="#"
                   class="btn btn-danger btn-sm ml-1 disabled">
                    <i class="fas fa-rupee-sign"></i>
                    <%=cardBook.getPrice()%>
                </a>

            </div>

            <% } else { %>

            <div class="row justify-content-center">

                <% if (cardUser == null) { %>

                <a href="<%=request.getContextPath()%>/login.jsp"
                   class="btn btn-danger btn-sm ml-1">
                    <i class="fas fa-cart-plus"></i>
                    Add Cart
                </a>

                <% } else { %>

                <a href="<%=request.getContextPath()%>/cart?bid=<%=cardBook.getBookId()%>&uid=<%=cardUser.getId()%>"
                   class="btn btn-danger btn-sm ml-1">
                    <i class="fas fa-cart-plus"></i>
                    Add Cart
                </a>

                <% } %>

                <a href="<%=request.getContextPath()%>/view_books.jsp?bid=<%=cardBook.getBookId()%>"
                   class="btn btn-success btn-sm ml-1">
                    View Details
                </a>

                <a href="#"
                   class="btn btn-danger btn-sm ml-1 disabled">
                    <i class="fas fa-rupee-sign"></i>
                    <%=cardBook.getPrice()%>
                </a>

            </div>

            <% } %>

        </div>
    </div>
</div>
