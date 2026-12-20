<%@page import="com.DAO.BookDAOImpl" %>
<%@page import="com.entity.BookDtls" %>
<%@ page import="com.util.Html" %>
<%@page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin : Edit Book</title>
    <%@include file="../all_component/allCss.jsp" %>
</head>
<body style="background-color: #f0f2f2;">
<%@include file="navbar.jsp" %>
<%
    BookDtls b = null;
    try {
        b = new BookDAOImpl().getBookById(Integer.parseInt(request.getParameter("id")));
    } catch (Exception e) {
        // invalid id
    }
%>
<div class="container">
    <div class="row">
        <div class="col-md-4 offset-md-4">
            <div class="card mt-3">
                <div class="card-body">
                    <h4 class="text-center">Edit Books</h4>
                    <% if (b == null) { %>
                    <p class="text-danger text-center">Book not found.</p>
                    <div class="text-center"><a href="all_books.jsp" class="btn btn-secondary">Back</a></div>
                    <% } else { %>
                    <form action="<%=request.getContextPath()%>/edit_books" method="post">
                        <input type="hidden" name="id" value="<%=b.getBookId()%>">
                        <div class="form-group">
                            <label>Book Name*</label>
                            <input name="bname" type="text" class="form-control" value="<%=Html.esc(b.getBookName())%>"
                                   required>
                        </div>
                        <div class="form-group">
                            <label>Author Name*</label>
                            <input name="author" type="text" class="form-control" value="<%=Html.esc(b.getAuthor())%>"
                                   required>
                        </div>
                        <div class="form-group">
                            <label>Price*</label>
                            <input name="price" type="number" step="0.01" min="0"
                                   class="form-control"
                                   value="<%=Html.esc(String.valueOf(b.getPrice()))%>" required>
                        </div>
                        <div class="form-group">
                            <label>Book Status</label>
                            <select name="bstatus" class="form-control">
                                <option value="Active" <%="Active".equals(b.getStatus()) ? "selected" : ""%>>Active
                                </option>
                                <option value="Inactive" <%="Inactive".equals(b.getStatus()) ? "selected" : ""%>>
                                    Inactive
                                </option>
                            </select>
                        </div>
                        <button type="submit" class="btn btn-primary">Update</button>
                        <a href="all_books.jsp" class="btn btn-secondary">Cancel</a>
                    </form>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
