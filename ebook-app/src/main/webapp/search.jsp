<%@page import="java.util.List"%>
<%@page import="com.DAO.BookDAOImpl"%>
<%@page import="com.entity.BookDtls"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Ebook : Search</title>
<%@include file="all_component/allCss.jsp"%>
</head>
<body style="background-color: #f7f7f7;">
    <%@include file="all_component/navbar.jsp"%>
    <%
        request.setCharacterEncoding("UTF-8");
        String ch = request.getParameter("ch");
        List<BookDtls> list = new BookDAOImpl().getBookBySearch(ch == null ? "" : ch.trim());
    %>
    <div class="container-fluid">
        <h3 class="text-center mt-3">Search results for "<%=Html.esc(ch)%>"</h3>
        <div class="row">
            <% for (BookDtls b : list) { %>
            <%@include file="all_component/book_card.jspf"%>
            <% } %>
            <% if (list.isEmpty()) { %>
                <p class="col-12 text-center text-muted">No books matched your search.</p>
            <% } %>
        </div>
    </div>
    <%@include file="all_component/footer.jsp"%>
</body>
</html>
