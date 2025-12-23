<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Login - Library System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f0f2f5;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
        }

        .login-card {
            width: 100%;
            max-width: 400px;
            border: none;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        .card-header {
            background: #343a40;
            color: white;
            text-align: center;
            border-radius: 10px 10px 0 0 !important;
            padding: 1.5rem;
        }
    </style>
</head>

<body>
    <div class="card login-card">
        <div class="card-header">
            <h3>Login</h3>
        </div>
        <div class="card-body p-4">
            <% if (request.getAttribute("error") !=null) { %>
                <div class="alert alert-danger">
                    <%= request.getAttribute("error") %>
                </div>
                <% } %>
                    <% if (request.getParameter("registered") !=null) { %>
                        <div class="alert alert-success">Registration successful! Please login.</div>
                        <% } %>

                            <form action="${pageContext.request.contextPath}/auth/login" method="post">
                                <div class="mb-3">
                                    <label class="form-label">Email Address</label>
                                    <input type="email" name="email" class="form-control" required
                                        placeholder="name@example.com">
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Password</label>
                                    <input type="password" name="password" class="form-control" required>
                                </div>
                                <button type="submit" class="btn btn-primary w-100">Sign In</button>
                            </form>
                            <div class="text-center mt-3">
                                <a href="${pageContext.request.contextPath}/auth/register"
                                    class="text-decoration-none">Create an account</a>
                                <br>
                                <a href="${pageContext.request.contextPath}/"
                                    class="text-decoration-none text-muted small">Back to Home</a>
                            </div>
        </div>
    </div>
</body>

</html>