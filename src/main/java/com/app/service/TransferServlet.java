package com.app.service;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/TransferServlet")
public class TransferServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String recipient = req.getParameter("recipient");
        String account = req.getParameter("account");
        String amount = req.getParameter("amount");
        String note = req.getParameter("note");

        // Basic validation
        if (recipient == null || recipient.isEmpty() || amount == null || amount.isEmpty()) {
            req.setAttribute("error", "Please provide recipient and amount.");
            req.getRequestDispatcher("/web/error.jsp").forward(req, resp);
            return;
        }

        req.setAttribute("service", "Transfer");
        req.setAttribute("recipient", recipient);
        req.setAttribute("account", account);
        req.setAttribute("amount", amount);
        req.setAttribute("note", note);

        req.getRequestDispatcher("/web/transaction_success.jsp").forward(req, resp);
    }
}
