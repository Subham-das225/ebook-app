<%@ page import="java.util.List" %>
<%@ page import="com.DAO.BookDAOImpl" %>
<%@ page import="com.entity.BookDtls" %>
<%@ page import="com.util.Html" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin : All Books</title>

    <%@ include file="allCss.jsp" %>

</head>

<body style="background-color: #f0f2f2;">

<%@ include file="navbar.jsp" %>

<div class="container-fluid p-3">

    <h3 class="text-center">Hello Admin</h3>

    <div class="table-responsive">

        <table class="table table-striped bg-white">

            <thead class="bg-primary text-white">
            <tr>
                <th>Image</th>
                <th>Book Name</th>
                <th>Author</th>
                <th>Price</th>
                <th>Categories</th>
                <th>Status</th>
                <th>Seller</th>
                <th>Action</th>
            </tr>
            </thead>

            <tbody>

            <%
                List<BookDtls> list = new BookDAOImpl().getAllBooks();

                if (list != null) {
                    for (BookDtls b : list) {
            %>

            <tr>

                <td><%= b.getBookId() %>
                </td>

                <td>
                    <img src="<%= request.getContextPath() %>/book/<%= Html.esc(b.getPhotoName()) %>"
                         style="width: 50px; height: 50px; object-fit: cover;">
                </td>

                <td><%= Html.esc(b.getBookName()) %>
                </td>

                <td><%= Html.esc(b.getAuthor()) %>
                </td>

                <!-- Fixed Price Column -->
                <td><%= Html.esc(String.valueOf(b.getPrice())) %>
                </td>

                <td><%= Html.esc(b.getBookCategory()) %>
                </td>

                <td><%= Html.esc(b.getStatus()) %>
                </td>

                <td><%= Html.esc(b.getEmail()) %>
                </td>

                <td>
                    <a href="edit_books.jsp?id=<%= b.getBookId() %>"
                       class="btn btn-sm btn-primary">
                        <i class="fas fa-edit"></i> Edit
                    </a>

                    <a href="<%= request.getContextPath() %>/delete?id=<%= b.getBookId() %>"
                       class="btn btn-sm btn-danger"
                       onclick="return confirm('Delete this book?')">
                        <i class="fas fa-trash-alt"></i> Delete
                    </a>
                </td>

            </tr>

            <%
                    }
                }
            %>

            </tbody>

        </table>

    </div>

</div>

</body>
</html>
