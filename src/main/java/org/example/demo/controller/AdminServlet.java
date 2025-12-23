package org.example.demo.controller;

import org.example.demo.entity.Book;
import org.example.demo.entity.User;
import org.example.demo.service.BookService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "AdminServlet", urlPatterns = { "/admin/*" })
public class AdminServlet extends HttpServlet {

    @Inject
    private BookService bookService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Access Denied");
            return;
        }

        String path = req.getPathInfo();
        if ("/inventory".equals(path)) {
            List<Book> books = bookService.getAllBooks();
            req.setAttribute("books", books);
            req.getRequestDispatcher("/admin/inventory.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Access Denied");
            return;
        }

        String path = req.getPathInfo();
        if ("/add".equals(path)) {
            try {
                Book book = new Book();
                book.setTitle(req.getParameter("title"));
                book.setAuthor(req.getParameter("author"));
                book.setIsbn(req.getParameter("isbn"));
                book.setTotalCopies(req.getParameter("totalCopies"));
                book.setAvailableCopies(req.getParameter("totalCopies")); // Initial available = total

                bookService.createBook(book);
                resp.sendRedirect(req.getContextPath() + "/admin/inventory?success=Added");
            } catch (Exception e) {
                // Return to inventory with error
                resp.sendRedirect(req.getContextPath() + "/admin/inventory?error=" + e.getMessage());
            }
        } else if ("/delete".equals(path)) {
            try {
                Long id = Long.parseLong(req.getParameter("id"));
                bookService.deleteBook(id);
                resp.sendRedirect(req.getContextPath() + "/admin/inventory?success=Deleted");
            } catch (Exception e) {
                resp.sendRedirect(req.getContextPath() + "/admin/inventory?error=" + e.getMessage());
            }
        }
    }
}
