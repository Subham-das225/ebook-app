<%@ page import="java.util.List" %>
<%@ page import="com.DAO.BookDAOImpl" %>
<%@ page import="com.entity.BookDtls" %>
<%@ page import="com.util.Html" %>

<%@page import="java.util.List" %>
<%@page import="com.DAO.BookDAOImpl" %>
<%@page import="com.entity.BookDtls" %>
<%@ page import="com.DB.DBConnect" %>
<%@ page import="java.sql.Connection" %>
<%@page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Ebook: Index</title>
    <%@include file="all_component/allCss.jsp" %>
    <style type="text/css">
        .back-img {
            background: url("img/b-img.avif");
            height: 40vh;
            width: 100%;
            background-size: cover;
            background-repeat: no-repeat;
        }

        .crd-ho:hover {
            background-color: #f3edeb;
        }
    </style>
</head>
<body style="background-color: #eeeced;">
<%@include file="all_component/navbar.jsp" %>

<div class="container-fluid back-img d-flex align-items-center justify-content-center">
    <h2 class="text-white text-center" style="text-shadow: 0 2px 6px rgba(0,0,0,.5)">
        <i class="fas fa-book"></i> Ebook Management System
    </h2>
</div>

<!--Start Recent Books -->

<%
    BookDAOImpl dao = new BookDAOImpl();
    List<BookDtls> recentBooks = dao.getRecentBooks();
%>

<div class="container-fluid"
     style="background-color: #f0f1f2;">

    <h3 class="text-center">Recent Book</h3>

    <div class="row">

        <%
            for (BookDtls b : recentBooks) {
        %>

        <div class="col-md-3">
            <div class="card mt-3">

                <div class="card-body text-center">

                    <img src="<%=request.getContextPath()%>/book/<%=Html.esc(b.getPhotoName())%>"
                         style="width:150px;height:180px;object-fit:contain;"
                         alt="Book Cover">

                    <p class="mt-2">
                        <%=Html.esc(b.getBookName())%>
                    </p>

                    <p>
                        <%=Html.esc(b.getAuthor())%>
                    </p>

                    <p>
                        Categories:
                        <%=Html.esc(b.getBookCategory())%>
                    </p>

                    <div class="row justify-content-center">

                        <div class="col-6">
                            <a href="login.jsp"
                               class="btn btn-danger btn-sm">
                                Add Cart
                            </a>
                        </div>

                        <div class="col-6">
                            <a href="<%=request.getContextPath()%>/view_books.jsp?bid=<%=b.getBookId()%>"
                               class="btn btn-success btn-sm">
                                View Details
                            </a>
                        </div>

                    </div>

                    <h5 class="mt-2">
                        ₹ <%=b.getPrice()%>
                    </h5>

                </div>
            </div>
        </div>

        <%
            }
        %>

    </div>

    <div class="text-center mt-3">
        <a href="all_recent_book.jsp"
           class="btn btn-danger btn-sm">
            View All
        </a>
    </div>

</div>


<!-- End Recent Book -->

<hr>

<!--Start New Books -->

<%
    List<BookDtls> newBooks = dao.getNewBook();
%>

<div class="container-fluid"
     style="background-color: #f0f1f2;">

    <h3 class="text-center">New Book</h3>

    <div class="row">

        <%
            for (BookDtls b : newBooks) {
        %>

        <div class="col-md-3">
            <div class="card mt-3">

                <div class="card-body text-center">

                    <img src="<%=request.getContextPath()%>/book/<%=Html.esc(b.getPhotoName())%>"
                         style="width:150px;height:180px;object-fit:contain;"
                         alt="Book Cover">

                    <p class="mt-2">
                        <%=Html.esc(b.getBookName())%>
                    </p>

                    <p><%=Html.esc(b.getAuthor())%>
                    </p>

                    <p>Categories: <%=Html.esc(b.getBookCategory())%>
                    </p>

                    <h5>₹ <%=b.getPrice()%>
                    </h5>

                    <a href="view_books.jsp?bid=<%=b.getBookId()%>"
                       class="btn btn-success btn-sm">
                        View Details
                    </a>

                    <a href="view_books.jsp?bid=<%=b.getBookId()%>"
                       class="btn btn-success btn-sm btn-danger">
                        Add Cart
                    </a>

                </div>
            </div>
        </div>

        <%
            }
        %>

    </div>

    <div class="text-center mt-3">
        <a href="all_new_book.jsp"
           class="btn btn-danger btn-sm">
            View All
        </a>
    </div>

</div>

<!-- End New Book -->

<hr>


<!--Stert Old Books -->

<%
    List<BookDtls> oldBooks = dao.getOldBooks();
%>

<div class="container-fluid"
     style="background-color: #f0f1f2;">

    <h3 class="text-center">Old Book</h3>

    <div class="row">

        <%
            for (BookDtls b : oldBooks) {
        %>

        <div class="col-md-3">
            <div class="card mt-3">

                <div class="card-body text-center">

                    <img src="<%=request.getContextPath()%>/book/<%=Html.esc(b.getPhotoName())%>"
                         style="width:150px;height:180px;object-fit:contain;"
                         alt="Book Cover">

                    <p class="mt-2">
                        <%=Html.esc(b.getBookName())%>
                    </p>

                    <p><%=Html.esc(b.getAuthor())%>
                    </p>

                    <p>Categories: <%=Html.esc(b.getBookCategory())%>
                    </p>

                    <h5>₹ <%=b.getPrice()%>
                    </h5>

                    <a href="view_books.jsp?bid=<%=b.getBookId()%>"
                       class="btn btn-success btn-sm">
                        View Details
                    </a>

                    <a href="view_books.jsp?bid=<%=b.getBookId()%>"
                       class="btn btn-success btn-sm btn-danger">Add Cart
                    </a>

                </div>
            </div>
        </div>

        <%
            }
        %>

    </div>

</div>

<!-- End old book -->


<div class="text-center">
    <a herf="" class="btn btn-danger btn-sm text-white">View All</a>
</div>
</div>

<%@include file="all_component/footer.jsp" %>
</body>
</html>
