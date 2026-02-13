package com.geckolog.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.geckolog.dao.PetDAO;

@WebServlet("/deletePet")
public class DeletePetServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            int id = Integer.parseInt(idStr);
            
            // データの削除実行
            PetDAO dao = new PetDAO();
            dao.deletePet(id);
        }
        
        // 処理完了後、リスト画面を再読み込み
        response.sendRedirect("petList");
    }
}