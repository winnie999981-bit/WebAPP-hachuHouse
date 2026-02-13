package com.geckolog.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.geckolog.dao.HealthLogDAO;

@WebServlet("/deleteLog")
public class DeleteLogServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. パラメータの取得
        String idStr = request.getParameter("id");      // 削除対象のログID
        String petIdStr = request.getParameter("petId"); // リダイレクト用ペットID

        if (idStr != null && petIdStr != null) {
            int id = Integer.parseInt(idStr);

            // 2. DAOを呼び出して削除を実行
            HealthLogDAO dao = new HealthLogDAO();
            dao.deleteLog(id);
            
            // 3. 削除完了後、日誌一覧へリダイレクト
            response.sendRedirect("logList?petId=" + petIdStr);
        } else {
            // パラメータ不正時はホームへ戻る
            response.sendRedirect("petList");
        }
    }
}