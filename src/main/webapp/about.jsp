<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>About Us - Library System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="d-flex flex-column min-vh-100 bg-light">
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-5">
        <div class="container">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/"> Library</a>
        </div>
    </nav>

    <div class="container flex-grow-1">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <h1 class="display-4 fw-bold mb-4 text-center">About Our Library</h1>

                <div class="card shadow-sm mb-4">
                    <div class="card-body p-5">
                        <h3 class="h2 mb-4">Our Mission</h3>
                        <p class="lead text-muted mb-4">
                            We are dedicated to providing free and open access to information, knowledge, and culture to
                            enrich the lives of our community members.
                        </p>

                        <h4 class="h5 mt-4">Services</h4>
                        <ul>
                            <li>Book Lending</li>
                            <li>Digital Archives</li>
                            <li>Community Events (Coming Soon)</li>
                            <li>Study Rooms</li>
                        </ul>

                        <h4 class="h5 mt-4 text-primary">Contact Us</h4>
                        <p>
                            <strong>Address:</strong> 123 Knowledge Ave, Booktown<br>
                            <strong>Email:</strong> contact@library.demo<br>
                            <strong>Phone:</strong> (555) 123-4567
                        </p>
                    </div>
                </div>

                <div class="text-center mb-5">
                    <a href="${pageContext.request.contextPath}/" class="btn btn-outline-dark">Back to Home</a>
                </div>
            </div>
        </div>
    </div>

    <footer class="bg-dark text-white text-center py-3 mt-auto">
        <div class="container">
            <small>&copy; 2025 Library Management System</small>
        </div>
    </footer>
</body>

</html>