<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Book Details - Library System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-5">
        <div class="container">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/"> Library</a>
        </div>
    </nav>

    <div class="container">
        <div class="card shadow-sm">
            <div class="card-body p-5">
                <div class="row">
                    <div class="col-md-8">
                        <h1 class="display-4">${book.title}</h1>
                        <h4 class="text-muted mb-4">by ${book.author}</h4>
                        <p class="lead"><strong>ISBN:</strong> ${book.isbn}</p>
                        <p><strong>Availability:</strong> ${book.totalCopies} copies</p>
                        <!-- Assuming totalCopies is available, logic might need adjustment if count is separate -->

                        <hr>
                        <% if (session.getAttribute("user") !=null) { %>
                            <form action="${pageContext.request.contextPath}/user/borrow" method="post">
                                <input type="hidden" name="bookId" value="${book.id}">
                                <button type="submit" class="btn btn-success btn-lg">Borrow This Book</button>
                            </form>
                            <% } else { %>
                                <div class="alert alert-info">
                                    Please <a href="${pageContext.request.contextPath}/auth/login">login</a> to borrow
                                    this book.
                                </div>
                                <% } %>
                    </div>
                </div>
            </div>
            <div class="card-footer text-center">
                <a href="${pageContext.request.contextPath}/" class="btn btn-link">Back to Collection</a>
            </div>
        </div>
    </div>
</body>

</html>