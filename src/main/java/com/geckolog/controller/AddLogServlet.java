package com.geckolog.controller;

import java.io.IOException;
import java.sql.Date;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.geckolog.dao.HealthLogDAO;
import com.geckolog.model.HealthLog;

@WebServlet("/addLog")
public class AddLogServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 文字コードの設定
        request.setCharacterEncoding("UTF-8");
        
        try {
            // 1. リクエストパラメータの取得
            int petId = Integer.parseInt(request.getParameter("petId"));
            
            // 日付文字列を java.sql.Date に変換
            String dateStr = request.getParameter("logDate");
            Date logDate = Date.valueOf(dateStr);
            
            // 体重の処理（未入力の場合は0.0として扱う）
            String weightStr = request.getParameter("weight");
            double weight = (weightStr != null && !weightStr.isEmpty()) ? Double.parseDouble(weightStr) : 0.0;
            
            String foodLog = request.getParameter("foodLog");
            String toiletLog = request.getParameter("toiletLog");
            String sheddingLog = request.getParameter("sheddingLog");
            String notes = request.getParameter("notes");

            // 2. HealthLogオブジェクトの生成とデータセット
            HealthLog log = new HealthLog();
            log.setPetId(petId);
            log.setLogDate(logDate);
            log.setWeight(weight);
            log.setFoodLog(foodLog);
            log.setToiletLog(toiletLog);
            log.setSheddingLog(sheddingLog);
            log.setNotes(notes);

            // 3. DAOを使用してデータベースに保存
            HealthLogDAO dao = new HealthLogDAO();
            dao.addLog(log);

            // 4. 処理完了後、該当ペットの日誌一覧へリダイレクト
            response.sendRedirect("logList?petId=" + petId);

        } catch (Exception e) {
            e.printStackTrace();
            // エラー時はペット一覧へ戻る（またはエラーページへ）
            response.sendRedirect("petList");
        }
    }
}