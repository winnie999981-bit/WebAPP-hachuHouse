package com.geckolog.controller;

import java.io.IOException;
import java.sql.Date;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.geckolog.dao.PetDAO;
import com.geckolog.model.Pet;
import com.geckolog.model.User;

@WebServlet("/AddPetServlet")
public class AddPetServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");

        // 1. セッションチェック（未ログインの場合はリダイレクト）
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;
        
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // 2. フォーム入力値の取得
        String name = request.getParameter("name");
        String birthdayStr = request.getParameter("birthday");
        String notes = request.getParameter("notes");
        
        Date birthday = null;
        if (birthdayStr != null && !birthdayStr.isEmpty()) {
            birthday = Date.valueOf(birthdayStr);
        }
        
        // 3. Petオブジェクトの生成
        Pet newPet = new Pet();
        newPet.setUserId(user.getId()); // ログイン中のユーザーを所有者として設定
        newPet.setName(name);
        newPet.setBirthday(birthday);
        newPet.setNotes(notes);
        
        // 4. データベースへ保存
        PetDAO dao = new PetDAO();
        dao.addPet(newPet);
        
        response.sendRedirect("petList");
    }
}