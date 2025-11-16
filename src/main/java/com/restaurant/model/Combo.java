package com.restaurant.model;
import java.io.Serializable;
import java.util.ArrayList;
public class Combo implements Serializable {
    private int id; private String comboName; private float price; private String description; private ArrayList<ComboDish> comboDishes;
    public Combo() { comboDishes = new ArrayList<>(); }
    public int getId() { return id; } public void setId(int id) { this.id = id; } public String getComboName() { return comboName; } public void setComboName(String comboName) { this.comboName = comboName; } public float getPrice() { return price; } public void setPrice(float price) { this.price = price; } public String getDescription() { return description; } public void setDescription(String description) { this.description = description; } public ArrayList<ComboDish> getComboDishes() { return comboDishes; } public void setComboDishes(ArrayList<ComboDish> comboDishes) { this.comboDishes = comboDishes; }
}