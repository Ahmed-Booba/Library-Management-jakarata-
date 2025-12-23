package org.example.demo.controller;

import org.example.demo.entity.Book;
import org.example.demo.entity.BorrowingRecord;
import org.example.demo.entity.User;
import org.example.demo.service.BookService;
import org.example.demo.service.BorrowingRecordService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet(name = "UserServlet", urlPatterns = { "/user/*" })
public class UserServlet extends HttpServlet {

    @Inject
    private BorrowingRecordService borrowingService;

    @Inject
    private BookService bookService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/auth/login");
            return;
        }

        String path = req.getPathInfo();
        if (path == null || "/dashboard".equals(path)) {
            // Fetch borrowings for user
            // Assuming service has method getBorrowingsByUser(User user) or similar
            // If not, we might need to rely on repository or add method.
            // Let's generic fetch:
            List<BorrowingRecord> records = borrowingService.getBorrowingRecordsByUser(user);
            req.setAttribute("borrowings", records);
            req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/auth/login");
            return;
        }

        String path = req.getPathInfo();
        if ("/borrow".equals(path)) {
            Long bookId = Long.parseLong(req.getParameter("bookId"));
            // Borrow logic
            try {
                // Assuming service method
                Book book = bookService.getBook(bookId);
                borrowingService.borrowBook(user, book);
                resp.sendRedirect(req.getContextPath() + "/user/dashboard");
            } catch (Exception e) {
                // Handle error
                resp.sendRedirect(req.getContextPath() + "/books/details/" + bookId + "?error=" + e.getMessage());
            }
        } else if ("/return".equals(path)) {
            Long recordId = Long.parseLong(req.getParameter("recordId"));
            try {
                borrowingService.returnBook(recordId);
                resp.sendRedirect(req.getContextPath() + "/user/dashboard");
            } catch (Exception e) {
                // error
                resp.sendRedirect(req.getContextPath() + "/user/dashboard?error=" + e.getMessage());
            }
        }
    }
}
