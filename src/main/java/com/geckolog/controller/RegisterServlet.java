package com.geckolog.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.geckolog.dao.UserDAO;
import com.geckolog.model.User;
import com.geckolog.util.PasswordUtil;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String username = request.getParameter("username");
        String plainPassword = request.getParameter("password");
        
        // 1. 入力値の簡易バリデーション
        if (username == null || username.trim().isEmpty() || plainPassword == null || plainPassword.isEmpty()) {
            request.setAttribute("error", "ユーザー名とパスワードを入力してください。");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        UserDAO dao = new UserDAO();
        
        // 2. ユーザー名の重複確認
        if (dao.getUserByUsername(username) != null) {
            request.setAttribute("error", "このユーザー名は既に使用されています。");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // 3. パスワードのハッシュ化（セキュリティ対策）
        String hashedPassword = PasswordUtil.hashPassword(plainPassword);

        // 4. データベースへ登録
        User user = new User();
        user.setUsername(username);
        user.setPassword(hashedPassword);
        boolean success = dao.registerUser(user);
        
        if (success) {
            // 登録成功時はログイン画面へ
            response.sendRedirect("login.jsp");
        } else {
            // 登録失敗（DBエラー等）
            request.setAttribute("error", "登録に失敗しました。システム管理者に連絡してください。");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}