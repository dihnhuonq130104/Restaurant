package com.restaurant.model;
import java.io.Serializable;
public class Dish implements Serializable {
    private int id; private String dishName; private float price; private String category; private String description;
    public Dish() {}
    public int getId() { return id; } public void setId(int id) { this.id = id; } public String getDishName() { return dishName; } public void setDishName(String dishName) { this.dishName = dishName; } public float getPrice() { return price; } public void setPrice(float price) { this.price = price; } public String getCategory() { return category; } public void setCategory(String category) { this.category = category; } public String getDescription() { return description; } public void setDescription(String description) { this.description = description; }
}