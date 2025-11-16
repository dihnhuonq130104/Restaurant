package com.restaurant.controller;

import com.restaurant.dao.DishDAO;
import com.restaurant.model.Dish;
import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "DishCON", urlPatterns = {"/dish"})
public class DishCON extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        DishDAO dishDAO = new DishDAO();

        if ("search".equalsIgnoreCase(action)) {
            String dishName = request.getParameter("dishName");
            ArrayList<Dish> dishList = dishDAO.searchDish(dishName);
            request.setAttribute("dishList", dishList);
            request.setAttribute("searchKeyword", dishName);
            request.getRequestDispatcher("SearchDish.jsp").forward(request, response);

        } else if ("edit".equalsIgnoreCase(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Dish dish = dishDAO.getDishDetails(id);
            request.setAttribute("dish", dish);
            request.getRequestDispatcher("EditDishInformation.jsp").forward(request, response);

        } else if ("update".equalsIgnoreCase(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String dishName = request.getParameter("dishName");
            float price = Float.parseFloat(request.getParameter("price"));
            String category = request.getParameter("category");
            String description = request.getParameter("description");

            Dish dishToUpdate = new Dish();
            dishToUpdate.setId(id);
            dishToUpdate.setDishName(dishName);
            dishToUpdate.setPrice(price);
            dishToUpdate.setCategory(category);
            dishToUpdate.setDescription(description);

            // Cập nhật món ăn
            if (dishDAO.updateDish(dishToUpdate)) {
                request.setAttribute("message", "Updated successfully!");
                request.setAttribute("messageType", "success"); // Dùng để tạo style màu xanh
            } else {
                request.setAttribute("message", "Error updating dish.");
                request.setAttribute("messageType", "error"); // Dùng để tạo style màu đỏ
            }

            // Lấy lại thông tin món ăn đã cập nhật để hiển thị trên form
            Dish updatedDish = dishDAO.getDishDetails(id);
            request.setAttribute("dish", updatedDish);

            request.getRequestDispatcher("EditDishInformation.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest r, HttpServletResponse s) throws ServletException, IOException {
        processRequest(r, s);
    }

    @Override
    protected void doPost(HttpServletRequest r, HttpServletResponse s) throws ServletException, IOException {
        processRequest(r, s);
    }
}