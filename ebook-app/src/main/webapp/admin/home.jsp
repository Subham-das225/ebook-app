<%@ page language="java" contentType="text/html; ISO-8859-1; charset=ISO-8859-1"
         pageEncoding="ISO-8859-1" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin:Home</title>
    <%@include file="allCss.jsp" %>
</head>
<body>
<%@include file="navbar.jsp" %>

<div>
    <div class="container">
        <div class="row p-5">


            <div class="col-md-3">
                <a href="add_books.jsp">
                    <div class="card">
                        <div class="card-body test-center">
                            <i class="fa-solid fa-square-plus fa-3x text-primary"></i><br>
                            <h4>Add Books</h4>
                            ---------------
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-3">
                <a href="all_books.jsp">
                    <div class="card">
                        <div class="card-body test-center">
                            <i class="fa-solid fa-book-open fa-3x text-danger"></i><br>
                            <h4>All Books</h4>
                            ---------------
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-3">
                <a href="orders.jsp">
                    <div class="card">
                        <div class="card-body test-center">
                            <i class="fa-solid fa-box-open fa-3x text-warning"></i>
                            <h4>Orders</h4>
                            ---------------
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-3">
                <a href="${pageContext.request.contextPath}/logout"
                   style="text-decoration: none;">
                <div class="card">
                    <div class="card-body test-center">
                        <i class="fa-solid fa-right-from-bracket fa-3x text-primary"></i><br>
                        <h4>Logout</h4>
                        ---------------
                    </div>
                </div>
                </a>
            </div>


        </div>
    </div>
</div>
</body>
</html>