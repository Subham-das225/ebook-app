<%@page import="java.util.List"%>
<%@page import="com.DAO.BookOrderDAOImpl"%>
<%@page import="com.entity.BookOrder"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Admin : Orders</title>
<%@include file="../all_component/allCss.jsp"%>
</head>
<body style="background-color: #f0f2f2;">
    <%@include file="navbar.jsp"%>
    <div class="container-fluid p-3">
        <h3 class="text-center">All Orders</h3>
        <div class="table-responsive">
            <table class="table table-striped bg-white">
                <thead class="bg-primary text-white">
                    <tr>
                        <th>Order Id</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Address</th>
                        <th>Phone</th>
                        <th>Book Name</th>
                        <th>Author</th>
                        <th>Price</th>
                        <th>Payment</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<BookOrder> list = new BookOrderDAOImpl().getAllOrder();
                        for (BookOrder o : list) {
                    %>
                    <tr>
                        <td><%=Html.esc(o.getOrderId())%></td>
                        <td><%=Html.esc(o.getUserName())%></td>
                        <td><%=Html.esc(o.getEmail())%></td>
                        <td><%=Html.esc(o.getFullAdd())%></td>
                        <td><%=Html.esc(o.getPhno())%></td>
                        <td><%=Html.esc(o.getBookName())%></td>
                        <td><%=Html.esc(o.getAuthor())%></td>
                        <td><%=Html.esc(o.getPrice())%></td>
                        <td><%=Html.esc(o.getPaymentType())%></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        <% if (list.isEmpty()) { %>
            <p class="text-center text-muted">No orders yet.</p>
        <% } %>
    </div>
</body>
</html>
