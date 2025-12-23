<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Library Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }

        .hero {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 4rem 0;
        }
    </style>
</head>

<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="#">📚 Library</a>
            <div class="ms-auto">
                <% if (session.getAttribute("user")==null) { %>
                    <a href="${pageContext.request.contextPath}/auth/login" class="btn btn-outline-light me-2">Login</a>
                    <a href="${pageContext.request.contextPath}/auth/register" class="btn btn-warning">Sign Up</a>
                    <% } else { %>
                        <span class="text-light me-3">Welcome, ${user.name}</span>
                        <a href="${pageContext.request.contextPath}/auth/logout"
                            class="btn btn-danger btn-sm">Logout</a>
                        <% } %>
            </div>
        </div>
    </nav>

    <div class="hero text-center mb-5">
        <h1 class="display-4 fw-bold">Welcome to the Library</h1>
        <p class="lead">Borrow books, explore our collection, and read to your heart's content.</p>
    </div>

    <div class="container">
        <div class="row">
            <div class="col-md-4">
                <div class="card h-100 shadow-sm">
                    <div class="card-body text-center">
                        <h3 class="card-title"> Browse Books</h3>
                        <p class="card-text">Explore our vast collection of titles across various genres.</p>
                        <% if (session.getAttribute("user") !=null) { %>
                            <a href="${pageContext.request.contextPath}/books/search?q=" class="btn btn-primary">View
                                Collection</a>
                            <% } else { %>
                                <a href="${pageContext.request.contextPath}/auth/login" class="btn btn-primary">View
                                    Collection</a>
                                <% } %>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card h-100 shadow-sm">
                    <div class="card-body text-center">
                        <h3 class="card-title"> Member Access</h3>
                        <p class="card-text">Manage your borrowings and reservations easily.</p>
                        <% if (session.getAttribute("user") !=null) { %>
                            <a href="${pageContext.request.contextPath}/user/dashboard" class="btn btn-primary">Member
                                Area</a>
                            <% } else { %>
                                <a href="${pageContext.request.contextPath}/auth/login" class="btn btn-primary">Member
                                    Area</a>
                                <% } %>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card h-100 shadow-sm">
                    <div class="card-body text-center">
                        <h3 class="card-title"> About Us</h3>
                        <p class="card-text">Learn more about our library and community programs.</p>
                        <a href="${pageContext.request.contextPath}/about.jsp" class="btn btn-primary">Learn More</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>