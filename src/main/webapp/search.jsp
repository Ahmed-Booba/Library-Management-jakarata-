<!DOCTYPE html>
<%@ page import="java.util.List" %>
    <%@ page import="org.example.demo.entity.Book" %>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1">
            <title>Search Results - Library System</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        </head>

        <body class="bg-light">
            <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
                <div class="container">
                    <a class="navbar-brand" href="<%= request.getContextPath() %>/">📚 Library</a>
                </div>
            </nav>

            <div class="container">
                <div class="row align-items-center mb-4">
                    <div class="col-md-6">
                        <h2>Browse Books</h2>
                    </div>
                    <div class="col-md-6">
                        <form action="<%= request.getContextPath() %>/books/search" method="get" class="d-flex">
                            <input class="form-control me-2" type="search" name="q"
                                placeholder="Search by title, author, or ISBN" value="<%= request.getParameter(" q")
                                !=null ? request.getParameter("q") : "" %>" aria-label="Search">
                            <button class="btn btn-outline-success" type="submit">Search</button>
                        </form>
                    </div>
                </div>

                <div class="row mt-4">
                    <% List<Book> books = (List<Book>) request.getAttribute("books");
                            if (books != null && !books.isEmpty()) {
                            for (Book book : books) {
                            %>
                            <div class="col-md-3 mb-3">
                                <div class="card h-100">
                                    <div class="card-body">
                                        <h5 class="card-title">
                                            <%= book.getTitle() %>
                                        </h5>
                                        <h6 class="card-subtitle mb-2 text-muted">
                                            <%= book.getAuthor() %>
                                        </h6>
                                        <a href="<%= request.getContextPath() %>/books/details/<%= book.getId() %>"
                                            class="btn btn-sm btn-outline-primary">View</a>
                                    </div>
                                </div>
                            </div>
                            <% } } else { %>
                                <div class="col-12">
                                    <div class="alert alert-warning">No books found matching your query.</div>
                                    <a href="<%= request.getContextPath() %>/" class="btn btn-secondary">Back to
                                        Home</a>
                                </div>
                                <% } %>
                </div>
            </div>
        </body>

        </html>