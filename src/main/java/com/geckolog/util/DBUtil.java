package com.geckolog.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/*
 * データベース接続管理クラス
 * JDBCドライバのロードと接続の取得を行います。
 */
public class DBUtil {

    // データベース接続設定
    // XAMPP環境のデフォルト設定に合わせています
    private static final String URL = "jdbc:mysql://localhost:3306/gecko_db?useSSL=false&serverTimezone=Asia/Tokyo";
    private static final String USER = "root";
    private static final String PASSWORD = ""; // パスワード設定がある場合はここを変更
    
    // データベースに接続する準備。
    // Class.forName()メソッドにJDBCドライバ名を与えJDBCドライバをロード
    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("JDBCドライバのロードに失敗しました。");
            e.printStackTrace();
        }
    }
    
    /**
     * データベースへの新しい接続を取得します。
     * @return Connection オブジェクト
     * @throws SQLException
     */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}