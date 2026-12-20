<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Ebook : Order Success</title>
<%@include file="all_component/allCss.jsp"%>
</head>
<body style="background-color: #f0f1f2;">
    <%@include file="all_component/navbar.jsp"%>
    <div class="container text-center mt-5">
        <i class="fas fa-check-circle fa-5x text-success"></i>
        <h1>Thank You</h1>
        <h2>Your Order Successfully Placed</h2>
        <h5>Within 7 days your product will be delivered to your address</h5>
        <a href="index.jsp" class="btn btn-primary mt-3">Home</a>
        <a href="my_order.jsp" class="btn btn-danger mt-3">View Order</a>
    </div>
</body>
</html>
