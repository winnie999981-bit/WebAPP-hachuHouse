package com.geckolog.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.geckolog.model.HealthLog;
import com.geckolog.util.DBUtil;

public class HealthLogDAO {

    /**
     * 指定されたペットIDに関連する全ての健康記録を取得します。
     * 日付の新しい順（降順）でソートされます。
     */
    public List<HealthLog> getLogsByPetId(int petId) {
        List<HealthLog> logs = new ArrayList<>();
        String sql = "SELECT * FROM health_logs WHERE pet_id = ? ORDER BY log_date DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, petId);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    HealthLog log = new HealthLog();
                    log.setId(rs.getInt("id"));
                    log.setPetId(rs.getInt("pet_id"));
                    log.setLogDate(rs.getDate("log_date"));
                    log.setWeight(rs.getDouble("weight"));
                    log.setFoodLog(rs.getString("food_log"));
                    log.setToiletLog(rs.getString("toilet_log"));
                    log.setSheddingLog(rs.getString("shedding_log"));
                    log.setPhotoUrl(rs.getString("photo_url"));
                    log.setNotes(rs.getString("notes"));
                    logs.add(log);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return logs;
    }

    /**
     * 新しい健康記録をデータベースに追加します。
     */
    public void addLog(HealthLog log) {
        String sql = "INSERT INTO health_logs (pet_id, log_date, weight, food_log, toilet_log, shedding_log, notes) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, log.getPetId());
            pstmt.setDate(2, log.getLogDate());
            pstmt.setDouble(3, log.getWeight());
            pstmt.setString(4, log.getFoodLog());
            pstmt.setString(5, log.getToiletLog());
            pstmt.setString(6, log.getSheddingLog());
            pstmt.setString(7, log.getNotes());
            
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    /**
     * 指定されたIDの健康記録を削除します。
     */
    public void deleteLog(int id) {
        String sql = "DELETE FROM health_logs WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            pstmt.executeUpdate();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    /**
     * IDを指定して特定の健康記録を取得します（編集画面用）。
     */
    public HealthLog getLogById(int id) {
        HealthLog log = null;
        String sql = "SELECT * FROM health_logs WHERE id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    log = new HealthLog();
                    log.setId(rs.getInt("id"));
                    log.setPetId(rs.getInt("pet_id"));
                    log.setLogDate(rs.getDate("log_date"));
                    log.setWeight(rs.getDouble("weight"));
                    log.setFoodLog(rs.getString("food_log"));
                    log.setToiletLog(rs.getString("toilet_log"));
                    log.setSheddingLog(rs.getString("shedding_log"));
                    log.setNotes(rs.getString("notes"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return log;
    }

    /**
     * 既存の健康記録を更新します。
     */
    public void updateLog(HealthLog log) {
        String sql = "UPDATE health_logs SET log_date=?, weight=?, food_log=?, toilet_log=?, shedding_log=?, notes=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setDate(1, log.getLogDate());
            pstmt.setDouble(2, log.getWeight());
            pstmt.setString(3, log.getFoodLog());
            pstmt.setString(4, log.getToiletLog());
            pstmt.setString(5, log.getSheddingLog());
            pstmt.setString(6, log.getNotes());
            pstmt.setInt(7, log.getId());
            
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    /**
     * 日付範囲を指定して健康記録をフィルタリングします。
     * グラフ描画用のため、日付の昇順（古い順）で返します。
     * * @param petId ペットID
     * @param startDateStr 開始日 (yyyy-mm-dd)
     * @param endDateStr 終了日 (yyyy-mm-dd)
     * @return 条件に一致するHealthLogのリスト
     */
    public List<HealthLog> getLogsByFilter(int petId, String startDateStr, String endDateStr) {
        List<HealthLog> logs = new ArrayList<>();
        
        // 基本SQL
        StringBuilder sql = new StringBuilder("SELECT * FROM health_logs WHERE pet_id = ? ");
        
        // 日付指定がある場合の条件追加
        boolean hasDate = (startDateStr != null && !startDateStr.isEmpty() && endDateStr != null && !endDateStr.isEmpty());
        if (hasDate) {
            sql.append("AND log_date BETWEEN ? AND ? ");
        }
        
        // グラフ表示のため、時系列順（昇順）にソート
        sql.append("ORDER BY log_date ASC");

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql.toString())) {
            
            pstmt.setInt(1, petId);
            
            if (hasDate) {
                pstmt.setDate(2, java.sql.Date.valueOf(startDateStr));
                pstmt.setDate(3, java.sql.Date.valueOf(endDateStr));
            }

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    HealthLog log = new HealthLog();
                    log.setId(rs.getInt("id"));
                    log.setPetId(rs.getInt("pet_id"));
                    log.setLogDate(rs.getDate("log_date"));
                    log.setWeight(rs.getDouble("weight"));
                    log.setFoodLog(rs.getString("food_log"));
                    log.setToiletLog(rs.getString("toilet_log"));
                    log.setSheddingLog(rs.getString("shedding_log"));
                    log.setNotes(rs.getString("notes"));
                    
                    logs.add(log);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return logs;
    }
}