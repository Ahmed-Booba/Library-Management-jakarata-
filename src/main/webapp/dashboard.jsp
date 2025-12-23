<!DOCTYPE html>
<%@ page import="java.util.List" %>
    <%@ page import="org.example.demo.entity.BorrowingRecord" %>
        <%@ page import="org.example.demo.entity.User" %>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1">
                <title>My Dashboard - Library System</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            </head>

            <body class="bg-light">
                <% User user=(User) session.getAttribute("user"); if (user==null) {
                    response.sendRedirect(request.getContextPath() + "/auth/login" ); return; } %>
                    <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
                        <div class="container">
                            <a class="navbar-brand" href="<%= request.getContextPath() %>/"> Library</a>
                            <div class="ms-auto">
                                <a href="<%= request.getContextPath() %>/"
                                    class="btn btn-outline-light btn-sm me-2">Back to Home</a>
                                <span class="text-light me-3">
                                    <%= user.getName() %>
                                </span>
                                <a href="<%= request.getContextPath() %>/auth/logout"
                                    class="btn btn-danger btn-sm">Logout</a>
                            </div>
                        </div>
                    </nav>

                    <div class="container">
                        <h2 class="mb-4">My Dashboard</h2>

                        <div class="row">
                            <div class="col-md-12">
                                <div class="card">
                                    <div class="card-header bg-primary text-white">
                                        My Borrowed Books
                                    </div>
                                    <div class="card-body">
                                        <% List<BorrowingRecord> borrowings = (List<BorrowingRecord>)
                                                request.getAttribute("borrowings");
                                                if (borrowings != null && !borrowings.isEmpty()) {
                                                %>
                                                <div class="table-responsive">
                                                    <table class="table table-hover">
                                                        <thead>
                                                            <tr>
                                                                <th>Book Title</th>
                                                                <th>Borrow Date</th>
                                                                <th>Due Date</th>
                                                                <th>Status</th>
                                                                <th>Action</th>

                                                            </tr>
                                                        </thead>
                                                        <tbody>
                                                            <% for (BorrowingRecord record : borrowings) { boolean
                                                                returned=record.getReturnDate() !=null; %>
                                                                <tr>
                                                                    <td>
                                                                        <%= record.getBook().getTitle() %>
                                                                    </td>
                                                                    <td>
                                                                        <%= record.getBorrowDate() %>
                                                                    </td>
                                                                    <td>
                                                                        <%= record.getDueDate() %>
                                                                    </td>
                                                                    <td>
                                                                        <span class="badge bg-<%= returned ? " success"
                                                                            : "warning" %>">
                                                                            <%= returned ? "Returned" : "Active" %>
                                                                        </span>
                                                                    </td>
                                                                    <td>
                                                                        <% if (!returned) { %>
                                                                            <form
                                                                                action="<%= request.getContextPath() %>/user/return"
                                                                                method="post" class="d-inline">
                                                                                <input type="hidden" name="recordId"
                                                                                    value="<%= record.getId() %>">
                                                                                <button type="submit"
                                                                                    class="btn btn-sm btn-outline-success">Return</button>
                                                                            </form>
                                                                            <% } %>
                                                                    </td>
                                                                </tr>
                                                                <% } %>
                                                        </tbody>
                                                    </table>
                                                </div>
                                                <% } else { %>
                                                    <p class="text-muted text-center p-3">You haven't borrowed any books
                                                        yet.</p>
                                                    <div class="text-center">
                                                        <a href="<%= request.getContextPath() %>/"
                                                            class="btn btn-primary">Browse Books</a>
                                                    </div>
                                                    <% } %>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
            </body>

            </html>