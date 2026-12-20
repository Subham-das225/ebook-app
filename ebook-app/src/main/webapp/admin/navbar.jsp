<%@page import="com.util.Html" %>
<div class="container-fluid" style="height: 10px; background-color: #303f9f"></div>

<div class="container-fluid p-3 bg-light">
    <div class="row">
        <div class="col-md-8 text-success">
            <h3><i class="fas fa-book"></i> Ebooks &mdash; Admin</h3>
        </div>
        <div class="col-md-4 text-right">
            <a class="btn btn-success"><i class="fas fa-user-shield"></i> Admin</a>
            <a href="<%=request.getContextPath()%>/logout" class="btn btn-primary text-white"><i
                    class="fas fa-sign-out-alt"></i> Logout</a>
        </div>
    </div>
</div>

<nav class="navbar navbar-expand-lg navbar-dark navbar-dark-blue">
    <a class="navbar-brand" href="home.jsp"><i class="fas fa-home"></i></a>
    <ul class="navbar-nav mr-auto flex-row">
        <li class="nav-item mr-3"><a class="nav-link" href="home.jsp">Dashboard</a></li>
        <li class="nav-item mr-3"><a class="nav-link" href="add_books.jsp">Add Books</a></li>
        <li class="nav-item mr-3"><a class="nav-link" href="all_books.jsp">All Books</a></li>
        <li class="nav-item mr-3"><a class="nav-link" href="orders.jsp">Orders</a></li>
    </ul>
</nav>

<%
    String adminSucc = (String) session.getAttribute("succMsg");
    String adminFailed = (String) session.getAttribute("failedMsg");
    if (adminSucc != null) {
%>
<div class="alert alert-success text-center mb-0" role="alert"><%=Html.esc(adminSucc)%>
</div>
<% session.removeAttribute("succMsg");
}
    if (adminFailed != null) {
%>
<div class="alert alert-danger text-center mb-0" role="alert"><%=Html.esc(adminFailed)%>
</div>
<% session.removeAttribute("failedMsg");
}
%>
