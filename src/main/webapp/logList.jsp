<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.geckolog.model.HealthLog" %>
<%@ page import="com.geckolog.model.Pet" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>健康日誌リスト</title>
    <link rel="stylesheet" type="text/css" href="css/style.css?v=14.0">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body>

    <%
        Pet pet = (Pet) request.getAttribute("pet");
        List<HealthLog> logs = (List<HealthLog>) request.getAttribute("logs");
        
        String startDate = (String) request.getAttribute("startDate");
        if(startDate == null) startDate = "";
        String endDate = (String) request.getAttribute("endDate");
        if(endDate == null) endDate = "";
        
        String chartDates = (String) request.getAttribute("chartDates");
        String chartWeights = (String) request.getAttribute("chartWeights");
    %>

    <div class="container">
        <div class="header-info">
            <div>
                <h1><%= (pet != null) ? pet.getName() : "Unknown" %> の健康日誌</h1>
                <p class="header-subtitle">日々の成長と体調変化の記録</p>
            </div>
            <div>
                <a href="petList" class="btn btn-secondary">一覧に戻る</a>
                <a href="addLog.jsp?petId=<%= pet.getId() %>" class="btn btn-primary">記録を追加</a>
            </div>
        </div>
    
        <div class="filter-section card">
            <strong>期間指定:</strong>
            <form action="logList" method="get">
                <input type="hidden" name="petId" value="<%= pet.getId() %>">
                <input type="date" name="startDate" value="<%= startDate %>" required>
                <span>～</span>
                <input type="date" name="endDate" value="<%= endDate %>" required>
                <button type="submit" class="btn btn-success btn-sm">検索</button>
                <a href="logList?petId=<%= pet.getId() %>" class="btn btn-secondary btn-sm">解除</a>
            </form>
        </div>
    
        <% if (logs != null && !logs.isEmpty()) { %>
        <div class="chart-container card">
            <canvas id="weightChart"></canvas>
        </div>
        <% } %>
    
        <div class="card table-card">
            <table>
                <thead>
                    <tr>
                        <th>日付</th>
                        <th>体重 (g)</th>
                        <th>食事内容</th>
                        <th>排泄</th>
                        <th>脱皮</th>
                        <th>メモ</th>
                        <th class="text-center col-actions">操作</th>
                    </tr>
                </thead>
                <tbody>
    <% 
    if (logs != null && !logs.isEmpty()) {
        // リストは昇順(グラフ用)で来ている場合があるため、表示用に降順ループ等を検討するか、
        // サーバー側でリストを分けるのが理想ですが、ここでは表示順序に合わせてループ処理します。
        // (注: 元のコードに合わせて逆順ループを維持しています)
        for (int i = logs.size() - 1; i >= 0; i--) { 
            HealthLog log = logs.get(i);

            // --- 体重減少アラートの判定ロジック ---
            boolean weightAlert = false;
            double diff = 0;
            
            // ひとつ前の記録（日付が古い記録）と比較
            if (i - 1 >= 0) {
                HealthLog prevLog = logs.get(i - 1);
                double currentW = log.getWeight();
                double prevW = prevLog.getWeight();
                
                if (currentW > 0 && prevW > 0) {
                    diff = prevW - currentW;
                    // 前回より2.0g以上減少している場合は警告フラグを立てる
                    if (diff >= 2.0) { 
                        weightAlert = true;
                    }
                }
            }
    %>
        <tr>
            <td><%= log.getLogDate() %></td>
            
            <td class="<%= weightAlert ? "text-alert" : "" %>">
                <% if (log.getWeight() > 0) { %>
                    <%= log.getWeight() %> g
                    <% if (weightAlert) { %>
                        <span class="weight-diff">(↓<%= String.format("%.1f", diff) %>)</span>
                    <% } %>
                <% } else { %>
                    -
                <% } %>
            </td>

            <td><%= log.getFoodLog() == null ? "-" : log.getFoodLog() %></td>
            
            <td>
                <% 
                String t = log.getToiletLog();
                if (t != null && (t.contains("下痢") || t.contains("未消化"))) {
                %>
                    <span class="status-tag status-bad"><%= t %></span>
                <% } else { %>
                    <%= t == null ? "-" : t %>
                <% } %>
            </td>

            <td>
                <% 
                String s = log.getSheddingLog();
                if (s != null && s.contains("不全")) {
                %>
                    <span class="status-tag status-bad"><%= s %></span>
                <% } else { %>
                    <%= (s == null || s.equals("なし")) ? "-" : s %>
                <% } %>
            </td>
            
            <td class="cell-notes">
                <%= log.getNotes() == null ? "" : log.getNotes() %>
            </td>
            
            <td class="cell-actions">
                <a href="editLog?id=<%= log.getId() %>" class="btn btn-warning btn-sm">編集</a>
                <a href="deleteLog?id=<%= log.getId() %>&petId=<%= log.getPetId() %>" 
                   onclick="return confirm('削除しますか？');" class="btn btn-danger btn-sm">削除</a>
            </td>
        </tr>
    <% 
        }
    } else {
    %>
        <tr><td colspan="7" class="empty-state">記録がありません。</td></tr>
    <% 
    } 
    %>
</tbody>
            </table>
        </div>
    </div> 
    
    <script>
        <% if (logs != null && !logs.isEmpty()) { %>
        const ctx = document.getElementById('weightChart').getContext('2d');
        const weightChart = new Chart(ctx, {
            type: 'line',
            data: {
                labels: [<%= chartDates %>], 
                datasets: [{
                    label: '体重 (g)',
                    data: [<%= chartWeights %>],
                    borderColor: '#4CAF50',
                    backgroundColor: 'rgba(76, 175, 80, 0.1)',
                    borderWidth: 2,
                    pointRadius: 4,
                    pointBackgroundColor: '#fff',
                    pointBorderColor: '#4CAF50',
                    tension: 0.3,
                    fill: true
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: { y: { title: { display: true, text: '体重 (g)' } } },
                plugins: { legend: { display: false }, title: { display: true, text: '体重推移', padding: 20 } }
            }
        });
        <% } %>
    </script>
</body>
</html>