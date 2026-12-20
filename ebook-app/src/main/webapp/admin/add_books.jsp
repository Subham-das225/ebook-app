<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Admin : Add Books</title>
<%@include file="../all_component/allCss.jsp"%>
</head>
<body style="background-color: #f0f2f2;">
    <%@include file="navbar.jsp"%>
    <div class="container">
        <div class="row">
            <div class="col-md-4 offset-md-4">
                <div class="card mt-3">
                    <div class="card-body">
                        <h4 class="text-center">Add Books</h4>
                        <form action="../add_books" method="post"
                              enctype="multipart/form-data">
                            <div class="form-group">
                                <label>Book Name*</label>
                                <input name="bname" type="text" class="form-control" required>
                            </div>
                            <div class="form-group">
                                <label>Author Name*</label>
                                <input name="author" type="text" class="form-control" required>
                            </div>
                            <div class="form-group">
                                <label>Price*</label>
                                <input name="price" type="number" step="0.01" min="0" class="form-control" required>
                            </div>
                            <div class="form-group">
                                <label>Book Categories</label>
                                <select name="categories" class="form-control">
                                    <option value="Recent">Recent Book</option>
                                    <option value="New">New Book</option>
                                    <option value="Old">Old Book</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label>Book Status</label>
                                <select name="bstatus" class="form-control">
                                    <option value="Active">Active</option>
                                    <option value="Inactive">Inactive</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label>Upload Photo</label>
                                <input name="bimg" type="file" accept="image/*" class="form-control-file">
                            </div>
                            <button type="submit" class="btn btn-primary">Add</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
