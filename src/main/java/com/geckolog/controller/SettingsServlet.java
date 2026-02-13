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

@WebServlet("/settings")
public class SettingsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;
        
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        UserDAO dao = new UserDAO();

        // --- アクション 1: パスワード変更 ---
        if ("updatePass".equals(action)) {
            String newPass = request.getParameter("newPassword");
            if (newPass != null && !newPass.isEmpty()) {
                // 新しいパスワードをハッシュ化
                String hash = PasswordUtil.hashPassword(newPass);
                
                // データベース更新
                dao.updatePassword(user.getId(), hash);
                
                // セッション内のユーザー情報も更新
                user.setPassword(hash);
                session.setAttribute("user", user);
                
                // 完了メッセージを設定
                request.setAttribute("msg", "パスワードを変更しました。");
            }
            request.getRequestDispatcher("settings.jsp").forward(request, response);
        } 
        
        // --- アクション 2: アカウント削除 ---
        else if ("deleteAccount".equals(action)) {
            boolean deleted = dao.deleteUserAndData(user.getId());
            if (deleted) {
                // セッションを破棄してログアウト
                session.invalidate();
                // ログイン画面へ戻る
                response.sendRedirect("login.jsp");
            } else {
                request.setAttribute("error", "削除に失敗しました。");
                request.getRequestDispatcher("settings.jsp").forward(request, response);
            }
        }
    }
}