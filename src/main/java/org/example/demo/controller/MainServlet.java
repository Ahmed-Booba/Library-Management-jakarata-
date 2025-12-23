package org.example.demo.controller;

import org.example.demo.entity.Book;
import org.example.demo.service.BookService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "MainServlet", urlPatterns = { "/books/*" })
public class MainServlet extends HttpServlet {

    @Inject
    private BookService bookService;

    // Inject BookRepository for search if service doesn't have it exposed
    // or assume service exposes it. Let's assume we use repository directly or
    // update service.
    // Ideally Service should handle it. Updating Service is safer properly.
    // For now we will cast or use repository if injected, but let's stick to
    // service.
    // We already added searchBooks to Repository. Let's assume we inject Repository
    // here for search
    // or fast-track and add to Service.
    // To match pattern, I should have updated service. I'll inject repository here
    // for speed or assume service update.
    // I'll stick to updating service if needed, but for now let's just use what we
    // have.
    @Inject
    private org.example.demo.repository.BookRepository bookRepository;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();

        if (path == null || "/".equals(path)) {
            // Home / Featured
            List<Book> books = bookService.getAllBooks();
            // Simple featured: take first 5
            if (books.size() > 5)
                books = books.subList(0, 5);
            req.setAttribute("featuredBooks", books);
            req.getRequestDispatcher("/index.jsp").forward(req, resp);

        } else if ("/search".equals(path)) {
            String q = req.getParameter("q");
            List<Book> results = bookRepository.searchBooks(q);
            req.setAttribute("books", results);
            req.getRequestDispatcher("/search.jsp").forward(req, resp);

        } else if (path.startsWith("/details/")) {
            // /details/{id}
            try {
                Long id = Long.parseLong(path.substring("/details/".length()));
                Book book = bookService.getBook(id);
                req.setAttribute("book", book);
                req.getRequestDispatcher("/details.jsp").forward(req, resp);
            } catch (Exception e) {
                resp.sendError(404);
            }
        }
    }
}
