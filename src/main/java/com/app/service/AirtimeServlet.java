package com.app.service;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/AirtimeServlet")
public class AirtimeServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String network = req.getParameter("network");
        String phone = req.getParameter("phone");
        String amount = req.getParameter("amount");

        if (network == null || network.isEmpty() || phone == null || phone.isEmpty() || amount == null || amount.isEmpty()) {
            req.setAttribute("error", "Please select network, provide phone number and amount.");
            req.getRequestDispatcher("/web/error.jsp").forward(req, resp);
            return;
        }

        req.setAttribute("service", "Airtime Purchase");
        req.setAttribute("network", network);
        req.setAttribute("phone", phone);
        req.setAttribute("amount", amount);

        req.getRequestDispatcher("/web/transaction_success.jsp").forward(req, resp);
    }
}
