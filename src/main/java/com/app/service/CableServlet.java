package com.app.service;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/CableServlet")
public class CableServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String provider = req.getParameter("provider");
        String smartcard = req.getParameter("smartcard");
        String pack = req.getParameter("pack");

        if (provider == null || provider.isEmpty() || smartcard == null || smartcard.isEmpty() || pack == null || pack.isEmpty()) {
            req.setAttribute("error", "Please select provider, provide smartcard number and package.");
            req.getRequestDispatcher("/web/error.jsp").forward(req, resp);
            return;
        }

        req.setAttribute("service", "Cable Subscription");
        req.setAttribute("provider", provider);
        req.setAttribute("smartcard", smartcard);
        req.setAttribute("pack", pack);

        req.getRequestDispatcher("/web/transaction_success.jsp").forward(req, resp);
    }
}
