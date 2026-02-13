package com.geckolog.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.geckolog.dao.PetDAO;
import com.geckolog.model.Pet;

@WebServlet("/editPet")
public class EditPetServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            int id = Integer.parseInt(idStr);
            
            // 既存データの取得
            PetDAO dao = new PetDAO();
            Pet existingPet = dao.getPetById(id);
            
            // リクエストスコープへ保存
            request.setAttribute("pet", existingPet);
            
            // 編集画面へフォワード
            request.getRequestDispatcher("editPet.jsp").forward(request, response);
        } else {
            response.sendRedirect("petList");
        }
    }
}