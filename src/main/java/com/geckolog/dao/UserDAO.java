package com.geckolog.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.geckolog.model.User;
import com.geckolog.util.DBUtil;

public class UserDAO {

    // ユーザー名からユーザー情報を取得（ログイン処理用）
    public User getUserByUsername(String username) {
        User user = null;
        String sql = "SELECT * FROM users WHERE username = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, username);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    user = new User();
                    user.setId(rs.getInt("id"));
                    user.setUsername(rs.getString("username"));
                    user.setPassword(rs.getString("password"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return user;
    }

    // 新規ユーザー登録
    public boolean registerUser(User user) {
        String sql = "INSERT INTO users (username, password) VALUES (?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, user.getUsername());
            pstmt.setString(2, user.getPassword()); // ハッシュ化済みパスワード
            
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // パスワード変更
    public boolean updatePassword(int userId, String newPasswordHash) {
        String sql = "UPDATE users SET password = ? WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, newPasswordHash);
            pstmt.setInt(2, userId);
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * アカウント削除処理
     * 注意: 外部キー制約があるため、ログ -> ペット -> ユーザー の順序で削除するトランザクション処理を行います。
     */
    public boolean deleteUserAndData(int userId) {
        Connection conn = null;
        try {
            conn = DBUtil.getConnection();
            conn.setAutoCommit(false); // トランザクション開始

            // 1. 対象ユーザーのペットIDリストを取得
            String findPetsSql = "SELECT id FROM pets WHERE user_id = ?";
            List<Integer> petIds = new ArrayList<>();
            try (PreparedStatement pstmt = conn.prepareStatement(findPetsSql)) {
                pstmt.setInt(1, userId);
                ResultSet rs = pstmt.executeQuery();
                while (rs.next()) {
                    petIds.add(rs.getInt("id"));
                }
            }

            // 2. それらのペットに関連する健康記録を全て削除
            String deleteLogsSql = "DELETE FROM health_logs WHERE pet_id = ?";
            try (PreparedStatement pstmt = conn.prepareStatement(deleteLogsSql)) {
                for (int pid : petIds) {
                    pstmt.setInt(1, pid);
                    pstmt.executeUpdate();
                }
            }

            // 3. ペット情報を削除
            String deletePetsSql = "DELETE FROM pets WHERE user_id = ?";
            try (PreparedStatement pstmt = conn.prepareStatement(deletePetsSql)) {
                pstmt.setInt(1, userId);
                pstmt.executeUpdate();
            }

            // 4. ユーザー情報を削除
            String deleteUserSql = "DELETE FROM users WHERE id = ?";
            try (PreparedStatement pstmt = conn.prepareStatement(deleteUserSql)) {
                pstmt.setInt(1, userId);
                int rows = pstmt.executeUpdate();
                
                // 全ての削除が成功した場合のみコミット
                conn.commit();
                return rows > 0;
            }

        } catch (SQLException e) {
            e.printStackTrace();
            try {
                if (conn != null) conn.rollback(); // エラー時はロールバック
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            return false;
        } finally {
            try {
                if (conn != null) {
                    conn.setAutoCommit(true); // 設定を戻す
                    conn.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}