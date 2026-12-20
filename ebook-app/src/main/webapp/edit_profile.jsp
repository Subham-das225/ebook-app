<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Ebook : Edit Profile</title>
<%@include file="all_component/allCss.jsp"%>
</head>
<body style="background-color: #f0f1f2;">
    <%@include file="all_component/navbar.jsp"%>
    <div class="container">
        <div class="row p-2">
            <div class="col-md-4 offset-md-4">
                <div class="card">
                    <div class="card-body">
                        <h3 class="text-center text-primary">Edit Profile</h3>
                        <form action="update_profile" method="post">
                            <input type="hidden" name="id" value="<%=user.getId()%>">
                            <div class="form-group">
                                <label>Enter Full Name</label>
                                <input type="text" class="form-control" name="fname" value="<%=Html.esc(user.getName())%>" required>
                            </div>
                            <div class="form-group">
                                <label>Email address</label>
                                <input type="email" class="form-control" name="email" value="<%=Html.esc(user.getEmail())%>" required>
                            </div>
                            <div class="form-group">
                                <label>Phone No</label>
                                <input type="tel" class="form-control" name="phno" value="<%=Html.esc(user.getPhno())%>" required>
                            </div>
                            <div class="form-group">
                                <label>Enter Password to confirm</label>
                                <input type="password" class="form-control" name="password" required>
                            </div>
                            <div class="text-center">
                                <button type="submit" class="btn btn-primary btn-sm">Update</button>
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
