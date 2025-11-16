package com.restaurant.controller;

import com.restaurant.dao.ComboDAO;
import com.restaurant.dao.ComboDishDAO;
import com.restaurant.dao.DishDAO;
import com.restaurant.model.Combo;
import com.restaurant.model.ComboDish;
import com.restaurant.model.Dish;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "ComboCON", urlPatterns = {"/combo"})
public class ComboCON extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        if (action == null) { action = "list"; }

        HttpSession session = request.getSession();
        ComboDAO comboDAO = new ComboDAO();

        switch (action) {
            case "list":
                request.setAttribute("comboList", comboDAO.getAllCombos());
                request.getRequestDispatcher("ManageCombo.jsp").forward(request, response);
                break;
            case "searchDish":
                String keyword = request.getParameter("keyword");
                DishDAO dishDAO = new DishDAO();
                request.setAttribute("dishList", dishDAO.searchDish(keyword));
                request.getRequestDispatcher("AddNewCombo.jsp").forward(request, response);
                break;
            case "addDishToCombo":
                handleAddDishToCombo(request, response, session);
                break;
            case "saveCombo":
                handleSaveCombo(request, response, session, comboDAO);
                break;
            case "clear":
                session.removeAttribute("selectedDishes");
                session.removeAttribute("flashMessage");
                response.sendRedirect("AddNewCombo.jsp");
                break;
            default:
                request.setAttribute("comboList", comboDAO.getAllCombos());
                request.getRequestDispatcher("ManageCombo.jsp").forward(request, response);
                break;
        }
    }

    private void handleAddDishToCombo(HttpServletRequest request, HttpServletResponse response, HttpSession session) throws IOException {
        int dishId = Integer.parseInt(request.getParameter("dishId"));
        DishDAO dishDAO = new DishDAO();
        Dish dish = dishDAO.getDishDetails(dishId);

        @SuppressWarnings("unchecked")
        List<ComboDish> selectedDishes = (List<ComboDish>) session.getAttribute("selectedDishes");
        if (selectedDishes == null) {
            selectedDishes = new ArrayList<>();
        }

        boolean dishFoundAndIncremented = false;
        for (ComboDish cd : selectedDishes) {
            if (cd.getDish().getId() == dishId) {
                cd.setQuantity(cd.getQuantity() + 1);
                dishFoundAndIncremented = true;
                break;
            }
        }

        if (!dishFoundAndIncremented) {
            ComboDish newComboDish = new ComboDish();
            newComboDish.setDish(dish);
            newComboDish.setQuantity(1);
            newComboDish.setPrice(dish.getPrice());
            selectedDishes.add(newComboDish);
        }

        session.setAttribute("selectedDishes", selectedDishes);
        session.setAttribute("flashMessage", "Added '" + dish.getDishName() + "' successfully!");
        response.sendRedirect("AddNewCombo.jsp");
    }

    private void handleSaveCombo(HttpServletRequest request, HttpServletResponse response, HttpSession session, ComboDAO comboDAO) throws ServletException, IOException {
        String comboName = request.getParameter("comboName");
        float price = Float.parseFloat(request.getParameter("price"));
        String description = request.getParameter("description");

        @SuppressWarnings("unchecked")
        List<ComboDish> selectedDishes = (List<ComboDish>) session.getAttribute("selectedDishes");

        if (selectedDishes == null || selectedDishes.isEmpty()) {
            request.setAttribute("flashMessage", "Please select at least one dish for the combo.");
            request.setAttribute("messageType", "error");
            request.getRequestDispatcher("AddNewCombo.jsp").forward(request, response);
            return;
        }

        if (comboDAO.checkComboByName(comboName)) {
            request.setAttribute("flashMessage", "A combo with the name '" + comboName + "' already exists. Please choose a different name.");
            request.setAttribute("messageType", "error");
            request.getRequestDispatcher("AddNewCombo.jsp").forward(request, response);
            return;
        }

        String duplicateComboName = comboDAO.checkDuplicateComboByDishes(selectedDishes);
        if (duplicateComboName != null) {
            request.setAttribute("flashMessage", "This set of dishes is identical to an existing combo: '" + duplicateComboName + "'.");
            request.setAttribute("messageType", "error");
            request.getRequestDispatcher("AddNewCombo.jsp").forward(request, response);
            return;
        }

        Combo combo = new Combo();
        combo.setComboName(comboName);
        combo.setPrice(price);
        combo.setDescription(description);

        int comboId = comboDAO.saveCombo(combo);

        if (comboId > 0) {
            ComboDishDAO comboDishDAO = new ComboDishDAO();
            for (ComboDish cd : selectedDishes) {
                comboDishDAO.saveComboDish(cd, comboId);
            }
        }
        session.removeAttribute("selectedDishes");

        request.setAttribute("comboList", comboDAO.getAllCombos());
        request.setAttribute("message", "New combo created successfully!");
        request.getRequestDispatcher("ManageCombo.jsp").forward(request, response);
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