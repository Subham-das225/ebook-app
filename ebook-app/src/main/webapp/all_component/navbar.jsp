<%@page import="com.entity.User"%>
<%@page import="com.util.Html"%>
<%
    User user = (User) session.getAttribute("userobj");
%>
<div class="container-fluid" style="height: 10px; background-color: #303f9f"></div>

<div class="container-fluid p-3 bg-light">
    <div class="row">
        <div class="col-md-3 text-success">
            <h3><i class="fas fa-book"></i> Ebooks</h3>
        </div>
        <div class="col-md-6">
            <form class="form-inline my-2 my-lg-0" action="search.jsp" method="get">
                <input class="form-control mr-sm-2" type="search" name="ch" placeholder="Search book, author or category" required style="min-width: 260px">
                <button class="btn btn-primary my-2 my-sm-0" type="submit">Search</button>
            </form>
        </div>

        <div class="col-md-3 text-right">

            <% if (user != null) { %>

            <!-- Buttons shown after login -->

            <a href="cart.jsp" class="btn btn-warning">
                <i class="fas fa-cart-plus"></i> Cart
            </a>

            <a href="setting.jsp" class="btn btn-success">
                <i class="fas fa-user"></i>
                <%= Html.esc(user.getName()) %>
            </a>

            <a href="${pageContext.request.contextPath}/logout"
               class="btn btn-primary text-white">
                <i class="fas fa-sign-out-alt"></i> Logout
            </a>

            <% } else { %>

            <!-- Buttons shown before login -->

            <a href="login.jsp" class="btn btn-success">
                <i class="fas fa-sign-in-alt"></i> Login
            </a>

            <a href="register.jsp" class="btn btn-primary text-white">
                <i class="fas fa-user-plus"></i> Register
            </a>

            <% } %>

        </div>

    </div>
</div>

<nav class="navbar navbar-expand-lg navbar-dark navbar-dark-blue">
    <a class="navbar-brand" href="index.jsp"><i class="fas fa-home"></i></a>
    <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navMain">
        <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navMain">
        <ul class="navbar-nav mr-auto">
            <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
            <li class="nav-item"><a class="nav-link" href="all_recent_book.jsp"><i class="fas fa-book-open"></i> Recent Book</a></li>
            <li class="nav-item"><a class="nav-link" href="all_new_book.jsp"><i class="fas fa-book-open"></i> New Book</a></li>
            <li class="nav-item"><a class="nav-link" href="all_old_book.jsp"><i class="fas fa-book-open"></i> Old Book</a></li>
        </ul>
        <div class="form-inline my-2 my-lg-0">
            <a href="setting.jsp" class="btn btn-light my-2 my-sm-0 mr-2"><i class="fas fa-cog"></i> Setting</a>
            <a href="helpCenter.jsp" class="btn btn-light my-2 my-sm-0"><i class="fas fa-phone-square-alt"></i> Contact Us</a>
        </div>
    </div>
</nav>

<%
    String succMsg = (String) session.getAttribute("succMsg");
    String failedMsg = (String) session.getAttribute("failedMsg");
    String addCartMsg = (String) session.getAttribute("addCart");
    if (succMsg != null) {
%>
<div class="alert alert-success text-center mb-0" role="alert"><%=Html.esc(succMsg)%></div>
<%      session.removeAttribute("succMsg");
    }
    if (failedMsg != null) {
%>
<div class="alert alert-danger text-center mb-0" role="alert"><%=Html.esc(failedMsg)%></div>
<%      session.removeAttribute("failedMsg");
    }
    if (addCartMsg != null) {
%>
<div class="alert alert-success text-center mb-0" role="alert">
    <%=Html.esc(addCartMsg)%> &nbsp; <a href="cart.jsp" class="btn btn-sm btn-warning">Go to cart</a>
</div>
<%      session.removeAttribute("addCart");
    }
%>
