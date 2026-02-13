package com.geckolog.controller;

import java.io.IOException;
import java.sql.Date;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.geckolog.dao.PetDAO;
import com.geckolog.model.Pet;

@WebServlet("/updatePet")
public class UpdatePetServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        try {
            // 1. パラメータの取得
            String idStr = request.getParameter("id");
            String name = request.getParameter("name");
            String birthdayStr = request.getParameter("birthday");
            String notes = request.getParameter("notes");

            // 型変換
            int id = Integer.parseInt(idStr);
            Date birthday = null;
            if (birthdayStr != null && !birthdayStr.isEmpty()) {
                birthday = Date.valueOf(birthdayStr);
            }
            
            // 2. 更新用オブジェクトの生成
            Pet pet = new Pet();
            pet.setId(id);
            pet.setName(name);
            pet.setBirthday(birthday);
            pet.setNotes(notes);

            // 3. データベースの更新実行
            PetDAO dao = new PetDAO();
            dao.updatePet(pet);
            
            // 4. ホーム画面へリダイレクト
            response.sendRedirect("petList");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("petList");
        }
    }
}