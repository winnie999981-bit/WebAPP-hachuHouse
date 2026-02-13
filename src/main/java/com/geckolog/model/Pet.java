package com.geckolog.model;

import java.sql.Date;

/**
 * ペット情報（Pet）モデルクラス
 * データベースの 'pets' テーブルのレコードに対応します。
 */
public class Pet {

    private int id;
    private int userId; // 所有者のユーザーID
    private String name;
    private Date birthday;
    private String notes;

    // デフォルトコンストラクタ
    public Pet() {}

    // データ取得用コンストラクタ
    public Pet(int id, int userId, String name, Date birthday, String notes) {
        this.id = id;
        this.userId = userId;
        this.name = name;
        this.birthday = birthday;
        this.notes = notes;
    }

    // --- Getters and Setters ---
    
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public Date getBirthday() { return birthday; }
    public void setBirthday(Date birthday) { this.birthday = birthday; }

    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }
}