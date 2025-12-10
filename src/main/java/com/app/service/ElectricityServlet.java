package com.app.service;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/ElectricityServlet")
public class ElectricityServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String disco = req.getParameter("disco");
        String meter = req.getParameter("meter");
        String meterType = req.getParameter("meterType");
        String amount = req.getParameter("amount");

        if (disco == null || disco.isEmpty() || meter == null || meter.isEmpty() || amount == null || amount.isEmpty()) {
            req.setAttribute("error", "Please select disco, provide meter number and amount.");
            req.getRequestDispatcher("/web/error.jsp").forward(req, resp);
            return;
        }

        req.setAttribute("service", "Electricity Payment");
        req.setAttribute("disco", disco);
        req.setAttribute("meter", meter);
        req.setAttribute("meterType", meterType);
        req.setAttribute("amount", amount);

        req.getRequestDispatcher("/web/transaction_success.jsp").forward(req, resp);
    }
}
