package com.geckolog.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.geckolog.dao.HealthLogDAO;
import com.geckolog.model.HealthLog;

@WebServlet("/editLog")
public class EditLogServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // URLパラメータからIDを取得
        String idStr = request.getParameter("id");
        if (idStr != null) {
            int id = Integer.parseInt(idStr);
            HealthLogDAO dao = new HealthLogDAO();
            HealthLog log = dao.getLogById(id);
            
            // 取得したデータをリクエストスコープにセット
            request.setAttribute("log", log);
            
            // 編集画面へフォワード
            request.getRequestDispatcher("editLog.jsp").forward(request, response);
        } else {
            response.sendRedirect("petList");
        }
    }
}