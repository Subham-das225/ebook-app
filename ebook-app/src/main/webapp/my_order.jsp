<%@page import="java.util.List"%>
<%@page import="com.DAO.BookOrderDAOImpl"%>
<%@page import="com.entity.BookOrder"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Ebook : My Orders</title>
<%@include file="all_component/allCss.jsp"%>
</head>
<body style="background-color: #f0f1f2;">
    <%@include file="all_component/navbar.jsp"%>
    <%
        List<BookOrder> orders = new BookOrderDAOImpl().getBook(user.getEmail());
    %>
    <div class="container p-1">
        <h3 class="text-center text-primary mt-3">Your Orders</h3>
        <div class="table-responsive">
            <table class="table table-striped bg-white">
                <thead class="bg-primary text-white">
                    <tr>
                        <th>Order Id</th>
                        <th>Name</th>
                        <th>Book Name</th>
                        <th>Author</th>
                        <th>Price</th>
                        <th>Payment Type</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (BookOrder o : orders) { %>
                    <tr>
                        <td><%=Html.esc(o.getOrderId())%></td>
                        <td><%=Html.esc(o.getUserName())%></td>
                        <td><%=Html.esc(o.getBookName())%></td>
                        <td><%=Html.esc(o.getAuthor())%></td>
                        <td><%=Html.esc(o.getPrice())%></td>
                        <td><%=Html.esc(o.getPaymentType())%></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        <% if (orders.isEmpty()) { %>
            <p class="text-center text-muted">You have not placed any orders yet.</p>
        <% } %>
    </div>
    <%@include file="all_component/footer.jsp"%>
</body>
</html>
