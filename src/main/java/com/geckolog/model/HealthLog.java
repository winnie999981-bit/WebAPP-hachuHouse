package com.geckolog.model;

import java.sql.Date;

/**
 * 健康記録（HealthLog）モデルクラス
 * データベースの 'health_logs' テーブルのレコードに対応します。
 */
public class HealthLog {
    private int id;
    private int petId;      // 外部キー：この記録が紐づくペットのID
    private Date logDate;   // 記録日
    private double weight;  // 体重 (g)
    private String foodLog; // 食事内容
    private String toiletLog; // 排泄状況
    private String sheddingLog; // 脱皮状況
    private String photoUrl;  // 写真URL (将来的な拡張用)
    private String notes;     // 備考・メモ

    // デフォルトコンストラクタ
    public HealthLog() {}

    // フィールド初期化用コンストラクタ
    public HealthLog(int id, int petId, Date logDate, double weight, String foodLog, String toiletLog, String photoUrl, String notes) {
        this.id = id;
        this.petId = petId;
        this.logDate = logDate;
        this.weight = weight;
        this.foodLog = foodLog;
        this.toiletLog = toiletLog;
        this.photoUrl = photoUrl;
        this.notes = notes;
    }

    // --- Getters and Setters ---

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getPetId() { return petId; }
    public void setPetId(int petId) { this.petId = petId; }

    public Date getLogDate() { return logDate; }
    public void setLogDate(Date logDate) { this.logDate = logDate; }

    public double getWeight() { return weight; }
    public void setWeight(double weight) { this.weight = weight; }

    public String getFoodLog() { return foodLog; }
    public void setFoodLog(String foodLog) { this.foodLog = foodLog; }

    public String getToiletLog() { return toiletLog; }
    public void setToiletLog(String toiletLog) { this.toiletLog = toiletLog; }
    
    public String getSheddingLog() { return sheddingLog; }
    public void setSheddingLog(String sheddingLog) { this.sheddingLog = sheddingLog; }

    public String getPhotoUrl() { return photoUrl; }
    public void setPhotoUrl(String photoUrl) { this.photoUrl = photoUrl; }

    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }
}