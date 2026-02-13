package com.geckolog.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.geckolog.dao.HealthLogDAO;
import com.geckolog.dao.PetDAO;
import com.geckolog.model.HealthLog;
import com.geckolog.model.Pet;

@WebServlet("/logList")
public class LogListServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. パラメータの取得
        String idStr = request.getParameter("petId");
        
        // フィルタ用パラメータ（日付範囲）
        String startDate = request.getParameter("startDate");
        String endDate = request.getParameter("endDate");

        if (idStr != null && !idStr.isEmpty()) {
            int petId = Integer.parseInt(idStr);

            // 2. ペット基本情報の取得
            PetDAO petDAO = new PetDAO();
            Pet pet = petDAO.getPetById(petId);

            // 3. 健康記録の取得（日付フィルタ適用）
            HealthLogDAO logDAO = new HealthLogDAO();
            // 日付が未指定の場合は、DAO側で全件取得として処理されます
            List<HealthLog> logs = logDAO.getLogsByFilter(petId, startDate, endDate);

            // ---------------------------------------------------------------
            // 4. Chart.js 用のデータ整形処理
            // JavaScript配列形式の文字列を生成します (例: "'2023-01-01','2023-01-02'")
            // ---------------------------------------------------------------
            StringBuilder dateLabels = new StringBuilder();
            StringBuilder weightData = new StringBuilder();

            for (int i = 0; i < logs.size(); i++) {
                HealthLog log = logs.get(i);

                // 日付ラベルの生成
                dateLabels.append("'").append(log.getLogDate()).append("'");

                // 体重データの生成
                // Chart.jsで線を途切れさせるため、データがない場合は null を設定
                if(log.getWeight() > 0) {
                    weightData.append(log.getWeight());
                } else {
                    weightData.append("null");
                }

                // データの区切り文字（カンマ）を追加
                if (i < logs.size() - 1) {
                    dateLabels.append(",");
                    weightData.append(",");
                }
            }

            // 5. リクエストスコープへの保存
            request.setAttribute("pet", pet);
            request.setAttribute("logs", logs);
            
            // グラフ用データ
            request.setAttribute("chartDates", dateLabels.toString());
            request.setAttribute("chartWeights", weightData.toString());
            
            // フィルタ条件の保持（画面再表示用）
            request.setAttribute("startDate", startDate);
            request.setAttribute("endDate", endDate);

            // 6. JSPへフォワード
            request.getRequestDispatcher("logList.jsp").forward(request, response);
        } else {
            response.sendRedirect("petList");
        }
    }
}