<%@page import="java.util.List"%>
<%@page import="com.DAO.CartDAOImpl"%>
<%@page import="com.entity.Cart"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Ebook : Your Cart</title>
<%@include file="all_component/allCss.jsp"%>
</head>
<body style="background-color: #f0f1f2;">
    <%@include file="all_component/navbar.jsp"%>
    <%
        List<Cart> cartList = new CartDAOImpl().getBookByUser(user.getId());
        double total = 0;
    %>
    <div class="container">
        <div class="row p-2">
            <!-- Cart items -->
            <div class="col-md-6">
                <div class="card bg-white">
                    <div class="card-body">
                        <h3 class="text-center text-success">Your Selected Items</h3>
                        <table class="table table-striped">
                            <thead>
                                <tr>
                                    <th scope="col">Book Name</th>
                                    <th scope="col">Author</th>
                                    <th scope="col">Price</th>
                                    <th scope="col">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (Cart c : cartList) {
                                       total += c.getPrice(); %>
                                <tr>
                                    <td><%=Html.esc(c.getBookName())%></td>
                                    <td><%=Html.esc(c.getAuthor())%></td>
                                    <td><%=c.getPrice()%></td>
                                    <td><a href="remove_book?bid=<%=c.getBid()%>&uid=<%=c.getUserId()%>&cid=<%=c.getCid()%>"
                                           class="btn btn-sm btn-danger">Remove</a></td>
                                </tr>
                                <% } %>
                                <tr>
                                    <td colspan="2"><b>Total Price</b></td>
                                    <td colspan="2"><b><i class="fas fa-rupee-sign"></i> <%=total%></b></td>
                                </tr>
                            </tbody>
                        </table>
                        <% if (cartList.isEmpty()) { %>
                            <p class="text-center text-muted">Your cart is empty. <a href="index.jsp">Continue shopping</a></p>
                        <% } %>
                    </div>
                </div>
            </div>

            <!-- Order details -->
            <div class="col-md-6">
                <div class="card">
                    <div class="card-body">
                        <h3 class="text-center text-success">Your Details for Order</h3>
                        <form action="order" method="post">
                            <input type="hidden" name="id" value="<%=user.getId()%>">
                            <div class="form-row">
                                <div class="form-group col-md-6">
                                    <label>Name</label>
                                    <input type="text" class="form-control" name="username" value="<%=Html.esc(user.getName())%>" required>
                                </div>
                                <div class="form-group col-md-6">
                                    <label>Email</label>
                                    <input type="email" class="form-control" name="email" value="<%=Html.esc(user.getEmail())%>" required>
                                </div>
                            </div>
                            <div class="form-row">
                                <div class="form-group col-md-6">
                                    <label>Phone Number</label>
                                    <input type="tel" class="form-control" name="phno" value="<%=Html.esc(user.getPhno())%>" required>
                                </div>
                                <div class="form-group col-md-6">
                                    <label>Address</label>
                                    <input type="text" class="form-control" name="address" required>
                                </div>
                            </div>
                            <div class="form-row">
                                <div class="form-group col-md-6">
                                    <label>Landmark</label>
                                    <input type="text" class="form-control" name="landmark" required>
                                </div>
                                <div class="form-group col-md-6">
                                    <label>City</label>
                                    <input type="text" class="form-control" name="city" required>
                                </div>
                            </div>
                            <div class="form-row">
                                <div class="form-group col-md-6">
                                    <label>State</label>
                                    <input type="text" class="form-control" name="state" required>
                                </div>
                                <div class="form-group col-md-6">
                                    <label>Pin Code</label>
                                    <input type="text" class="form-control" name="pincode" required pattern="[0-9]{4,10}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label>Payment Mode</label>
                                <select class="form-control" name="payment">
                                    <option value="noselect">--Select--</option>
                                    <option value="COD">Cash On Delivery</option>
                                </select>
                            </div>
                            <div class="text-center">
                                <button class="btn btn-warning" <%=cartList.isEmpty() ? "disabled" : ""%>>Order Now</button>
                                <a href="index.jsp" class="btn btn-success">Continue Shopping</a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <%@include file="all_component/footer.jsp"%>
</body>
</html>
