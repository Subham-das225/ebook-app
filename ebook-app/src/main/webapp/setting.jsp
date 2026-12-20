<%@ page import="com.util.Html" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Ebook : Setting</title>
<%@include file="all_component/allCss.jsp"%>
<style type="text/css">
    a { text-decoration: none; color: black; }
    a:hover { text-decoration: none; color: black; }
</style>
</head>
<body style="background-color: #f7f7f7;">
    <%@include file="all_component/navbar.jsp"%>
    <div class="container">
        <h3 class="text-center mt-3">Hello, <%=Html.esc(user.getName())%></h3>
        <div class="row p-5">
            <div class="col-md-4 mb-4">
                <a href="sell_book.jsp">
                    <div class="card crd-ho"><div class="card-body text-center text-primary">
                        <i class="fas fa-book-open fa-3x"></i>
                        <h4>Sell Old Book</h4>
                    </div></div>
                </a>
            </div>
            <div class="col-md-4 mb-4">
                <a href="old_book.jsp">
                    <div class="card crd-ho"><div class="card-body text-center text-primary">
                        <i class="fas fa-book-open fa-3x"></i>
                        <h4>Old Book</h4>
                    </div></div>
                </a>
            </div>
            <div class="col-md-4 mb-4">
                <a href="edit_profile.jsp">
                    <div class="card crd-ho"><div class="card-body text-center text-primary">
                        <i class="fas fa-edit fa-3x"></i>
                        <h4>Login &amp; Security (Edit Profile)</h4>
                    </div></div>
                </a>
            </div>
            <div class="col-md-6 mb-4">
                <a href="my_order.jsp">
                    <div class="card crd-ho"><div class="card-body text-center text-danger">
                        <i class="fas fa-box-open fa-3x"></i>
                        <h4>My Order</h4>
                        <p>Track your order</p>
                    </div></div>
                </a>
            </div>
            <div class="col-md-6 mb-4">
                <a href="helpCenter.jsp">
                    <div class="card crd-ho"><div class="card-body text-center text-warning">
                        <i class="fas fa-user-circle fa-3x"></i>
                        <h4>Help Center</h4>
                        <p>24*7 Service</p>
                    </div></div>
                </a>
            </div>
        </div>
    </div>
    <%@include file="all_component/footer.jsp"%>
</body>
</html>
