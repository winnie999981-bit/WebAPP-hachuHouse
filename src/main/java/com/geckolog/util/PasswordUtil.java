package com.geckolog.util;

import java.security.MessageDigest;
import java.util.Base64;

/**
 * パスワードのハッシュ化を行うユーティリティクラス
 * セキュリティ向上のため、平文のパスワードをSHA-256でハッシュ化します。
 */
public class PasswordUtil {

    /**
     * パスワードをSHA-256でハッシュ化します。
     * @param plainPassword 入力された平文のパスワード
     * @return Base64エンコードされたハッシュ文字列
     */
    public static String hashPassword(String plainPassword) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] hash = digest.digest(plainPassword.getBytes("UTF-8"));
            // バイト配列をデータベース保存用にBase64文字列へ変換
            return Base64.getEncoder().encodeToString(hash);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}