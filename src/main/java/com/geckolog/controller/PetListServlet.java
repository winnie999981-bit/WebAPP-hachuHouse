package com.geckolog.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.geckolog.dao.PetDAO;
import com.geckolog.model.Pet;
import com.geckolog.model.User;

@WebServlet("/petList")
public class PetListServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        // 1. ログインチェック
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            // 未ログイン時はログイン画面へ
            response.sendRedirect("login.jsp");
            return;
        }

        // 2. ユーザーIDの取得
        int userId = user.getId();

        // 3. DAOを利用してユーザーに紐づくペット一覧を取得
        PetDAO dao = new PetDAO();
        List<Pet> petList = dao.getAllPets(userId);

        // 4. JSPへフォワード
        request.setAttribute("petList", petList);
        request.getRequestDispatcher("petList.jsp").forward(request, response);
    }
}