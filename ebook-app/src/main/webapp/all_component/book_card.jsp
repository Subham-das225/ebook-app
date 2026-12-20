
<%@ page import="com.entity.BookDtls" %>
<%@ page import="com.entity.User" %>
<%@ page import="com.util.Html" %>

<%
    BookDtls cardBook =
            (BookDtls) request.getAttribute("cardBook");

    // Get logged-in user from session
    // Get logged-in user from session
    User cardUser =
            (User) session.getAttribute("userobj");

    if (cardUser == null) {
        out.println("<h3 style='color:red'>USER SESSION NULL</h3>");
    } else {
        // Keep your existing logged-in user code here
    }

    if (cardBook != null) {
%>

<div class="col-md-3 mb-3">
    <div class="card crd-ho h-100">
        <div class="card-body text-center">

            <img
                    alt="Book Cover"
                    src="<%=request.getContextPath()%>/book/<%=Html.esc(cardBook.getPhotoName())%>"
                    style="width:150px;height:200px;object-fit:cover;"
                    class="img-thumbnail">

            <p class="mt-2 mb-1">
                <b><%=Html.esc(cardBook.getBookName())%></b>
            </p>

            <p class="mb-1">
                <%=Html.esc(cardBook.getAuthor())%>
            </p>

            <p class="mb-1">
                Category: <%=Html.esc(cardBook.getBookCategory())%>
            </p>

            <% if ("Old".equalsIgnoreCase(cardBook.getBookCategory())) { %>

            <a href="<%=request.getContextPath()%>/view_books.jsp?bid=<%=cardBook.getBookId()%>"
               class="btn btn-success btn-sm">
                View Details
            </a>

            <% } else { %>

            <% if (cardUser == null) { %>

            <a href="<%=request.getContextPath()%>/login.jsp"
               class="btn btn-danger btn-sm">
                Add Cart
            </a>

            <% } else { %>

            <a href="<%=request.getContextPath()%>/cart?bid=<%=cardBook.getBookId()%>&uid=<%=cardUser.getId()%>"
               class="btn btn-danger btn-sm">
                Add Cart
            </a>

            <% } %>

            <a href="<%=request.getContextPath()%>/view_books.jsp?bid=<%=cardBook.getBookId()%>"
               class="btn btn-success btn-sm">
                View Details
            </a>

            <% } %>

            <p class="mt-2">
                <i class="fas fa-rupee-sign"></i>
                <%=Html.esc(String.valueOf(cardBook.getPrice()))%>
            </p>

        </div>
    </div>
</div>

<% } %>
