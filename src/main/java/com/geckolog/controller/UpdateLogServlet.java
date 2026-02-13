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

@WebServlet("/updateLog")
public class UpdateLogServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        try {
            // 1. パラメータの取得
            int id = Integer.parseInt(request.getParameter("id"));
            int petId = Integer.parseInt(request.getParameter("petId"));
            
            // 2. フォームデータの取得
            String dateStr = request.getParameter("logDate");
            Date logDate = Date.valueOf(dateStr);
            
            String weightStr = request.getParameter("weight");
            double weight = (weightStr != null && !weightStr.isEmpty()) ? Double.parseDouble(weightStr) : 0.0;
            
            String foodLog = request.getParameter("foodLog");
            String toiletLog = request.getParameter("toiletLog");
            String sheddingLog = request.getParameter("sheddingLog");
            String notes = request.getParameter("notes");

            // 3. 更新用オブジェクトの生成
            HealthLog log = new HealthLog();
            log.setId(id);
            log.setPetId(petId);
            log.setLogDate(logDate);
            log.setWeight(weight);
            log.setFoodLog(foodLog);
            log.setToiletLog(toiletLog);
            log.setSheddingLog(sheddingLog);
            log.setNotes(notes);
            
            // 4. データベースの更新
            HealthLogDAO dao = new HealthLogDAO();
            dao.updateLog(log);
            
            // 5. リスト画面へリダイレクト
            response.sendRedirect("logList?petId=" + petId);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("petList");
        }
    }
}