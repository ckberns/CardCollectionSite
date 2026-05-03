package com.mycompany.finalproject_brandonkerns.controller;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.mycompany.finalproject_brandonkerns.model.Card;
import com.mycompany.finalproject_brandonkerns.data.CardAccess;

@WebServlet("/cards")
public class CardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        CardAccess access = new CardAccess();

        if ("logout".equals(action)) {
            request.getSession().invalidate();
            response.sendRedirect("cards");
        } else if ("details".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            request.setAttribute("card", access.getCardById(id));
            request.getRequestDispatcher("details.jsp").forward(request, response);
        } else if ("delete".equals(action)) {
            if (request.getSession().getAttribute("user") == null) {
                response.sendRedirect("login.jsp");
            } else {
                access.deleteCard(Integer.parseInt(request.getParameter("id")));
                response.sendRedirect("cards");
            }
        } else {
            String query = request.getParameter("query");
            List<Card> list = (query != null && !query.isEmpty()) ? access.searchCards(query) : access.getAllCards();
            request.setAttribute("cardList", list);
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        CardAccess access = new CardAccess();

        if ("login".equals(action)) {
            String user = request.getParameter("username");
            if (access.validateUser(user, request.getParameter("password"))) {
                request.getSession().setAttribute("user", user);
                response.sendRedirect("cards");
            } else {
                response.sendRedirect("login.jsp?error=1");
            }
        } else if ("register".equals(action)) {
            access.registerUser(request.getParameter("username"), request.getParameter("password"));
            response.sendRedirect("login.jsp?msg=success");
        } else {
            Card c = new Card();
            c.setName(request.getParameter("name"));
            c.setSetName(request.getParameter("setName"));
            c.setType(request.getParameter("type"));
            c.setArtist(request.getParameter("artist"));
            c.setCondition(request.getParameter("condition"));
            String valStr = request.getParameter("value");
            c.setValue((valStr != null && !valStr.isEmpty()) ? Double.parseDouble(valStr) : 0.0);
            c.setImageUrl(request.getParameter("imageUrl"));
            access.addCard(c);
            response.sendRedirect("cards");
        }
    }
}
