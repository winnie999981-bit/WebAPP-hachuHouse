package com.geckolog.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.geckolog.dao.UserDAO;
import com.geckolog.model.User;
import com.geckolog.util.PasswordUtil;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String username = request.getParameter("username");
        String plainPassword = request.getParameter("password");
        
        UserDAO dao = new UserDAO();
        User user = dao.getUserByUsername(username);

        // 1. ユーザーの存在確認、およびハッシュ化パスワードの照合
        if (user != null && user.getPassword().equals(PasswordUtil.hashPassword(plainPassword))) {
            
            // --- ログイン成功時の処理 ---
            
            // セッションの確立
            HttpSession session = request.getSession();
            session.setAttribute("user", user); // ログイン状態としてユーザー情報を保存
            
            // セッションの有効期限設定 (30分)
            session.setMaxInactiveInterval(30 * 60);
            
            // ホーム画面（ペットリスト）へリダイレクト
            response.sendRedirect("petList");
        } else {
            // --- ログイン失敗時の処理 ---
            request.setAttribute("error", "ユーザー名またはパスワードが間違っています。");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}