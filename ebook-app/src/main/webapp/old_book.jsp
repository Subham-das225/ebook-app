<%@page import="java.util.List"%>
<%@page import="com.DAO.BookDAOImpl"%>
<%@page import="com.entity.BookDtls"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Ebook : My Old Books</title>
<%@include file="all_component/allCss.jsp"%>
</head>
<body style="background-color: #f0f1f2;">
    <%@include file="all_component/navbar.jsp"%>
    <%
        List<BookDtls> list = new BookDAOImpl().getBookByOld(user.getEmail(), "Old");
    %>
    <div class="container p-3">
        <h3 class="text-center text-primary">My Old Books</h3>
        <div class="table-responsive">
            <table class="table table-striped bg-white">
                <thead class="bg-primary text-white">
                    <tr>
                        <th>Book Name</th>
                        <th>Author</th>
                        <th>Price</th>
                        <th>Category</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (BookDtls b : list) { %>
                    <tr>
                        <td><%=Html.esc(b.getBookName())%></td>
                        <td><%=Html.esc(b.getAuthor())%></td>
                        <td><%=Html.esc(b.getPrice())%></td>
                        <td><%=Html.esc(b.getBookCategory())%></td>
                        <td><a href="delete_old_book?id=<%=b.getBookId()%>" class="btn btn-sm btn-danger"
                               onclick="return confirm('Delete this book?')">Delete</a></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        <% if (list.isEmpty()) { %>
            <p class="text-center text-muted">You have not listed any old books yet.</p>
        <% } %>
    </div>
    <%@include file="all_component/footer.jsp"%>
</body>
</html>
