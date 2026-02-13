package com.geckolog.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.geckolog.model.Pet;
import com.geckolog.util.DBUtil;

/**
 * PetDAO
 * 'pets' テーブルに対するCRUD操作を提供します。
 */
public class PetDAO {

    /**
     * ログインユーザーに紐づく全てのペット情報を取得します。
     * @param userId ログインユーザーのID
     * @return ペット情報のリスト
     */
    public List<Pet> getAllPets(int userId) {
        List<Pet> petList = new ArrayList<>();
        String sql = "SELECT * FROM pets WHERE user_id = ? ORDER BY birthday ASC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Pet pet = new Pet();
                    pet.setId(rs.getInt("id"));
                    pet.setUserId(rs.getInt("user_id"));
                    pet.setName(rs.getString("name"));
                    pet.setBirthday(rs.getDate("birthday"));
                    pet.setNotes(rs.getString("notes"));
                    
                    petList.add(pet);
                }
            }
        } catch (SQLException e) {
            System.err.println("ペットリストの取得中にエラーが発生しました。");
            e.printStackTrace();
        }
        return petList;
    }
    
    /**
     * 新しいペット情報を登録します。
     */
    public void addPet(Pet pet) {
        String sql = "INSERT INTO pets (user_id, name, birthday, notes) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, pet.getUserId());
            pstmt.setString(2, pet.getName());
            pstmt.setDate(3, pet.getBirthday());
            pstmt.setString(4, pet.getNotes());
            
            pstmt.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    /**
     * IDを指定してペット情報を取得します。
     */
    public Pet getPetById(int id) {
        Pet pet = null;
        String sql = "SELECT * FROM pets WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, id);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    pet = new Pet();
                    pet.setId(rs.getInt("id"));
                    pet.setUserId(rs.getInt("user_id"));
                    pet.setName(rs.getString("name"));
                    pet.setBirthday(rs.getDate("birthday"));
                    pet.setNotes(rs.getString("notes"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return pet;
    }
    
    /**
     * ペット情報を更新します。
     */
    public void updatePet(Pet pet) {
        String sql = "UPDATE pets SET name = ?, birthday = ?, notes = ? WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, pet.getName());
            pstmt.setDate(2, pet.getBirthday());
            pstmt.setString(3, pet.getNotes());
            pstmt.setInt(4, pet.getId());

            pstmt.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    /**
     * ペット情報を削除します。
     */
    public void deletePet(int id) {
        String sql = "DELETE FROM pets WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, id);
            pstmt.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}