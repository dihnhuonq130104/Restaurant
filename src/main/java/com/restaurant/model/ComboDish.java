package com.restaurant.model;

import java.io.Serializable;
import java.util.Objects; // Import lớp Objects

public class ComboDish implements Serializable {
    private int id;
    private Dish dish;
    private int quantity;
    private float price;

    public ComboDish() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public Dish getDish() { return dish; }
    public void setDish(Dish dish) { this.dish = dish; }
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
    public float getPrice() { return price; }
    public void setPrice(float price) { this.price = price; }
    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        ComboDish comboDish = (ComboDish) o;
        return dish != null ? dish.getId() == comboDish.dish.getId() : comboDish.dish == null;
    }

    @Override
    public int hashCode() {
        return Objects.hash(dish != null ? dish.getId() : 0);
    }
}