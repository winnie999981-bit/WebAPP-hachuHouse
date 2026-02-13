package com.geckolog.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 現在のセッションを取得
        HttpSession session = request.getSession(false);
        if (session != null) {
            // セッションの無効化（ログアウト処理）
            session.invalidate();
        }
        
        // ログイン画面へリダイレクト
        response.sendRedirect("login.jsp");
    }
}