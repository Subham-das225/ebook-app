<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Ebook : Sell Old Book</title>
<%@include file="all_component/allCss.jsp"%>
</head>
<body style="background-color: #f0f1f2;">
    <%@include file="all_component/navbar.jsp"%>
    <div class="container">
        <div class="row">
            <div class="col-md-4 offset-md-4">
                <div class="card mt-3">
                    <div class="card-body">
                        <h4 class="text-center text-primary p-1">Sell Old Book</h4>
                        <form action="add_old_book" method="post" enctype="multipart/form-data">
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
                                <label>Upload Photo</label>
                                <input name="bimg" type="file" accept="image/*" class="form-control-file">
                            </div>
                            <button type="submit" class="btn btn-primary">Sell</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <%@include file="all_component/footer.jsp"%>
</body>
</html>
