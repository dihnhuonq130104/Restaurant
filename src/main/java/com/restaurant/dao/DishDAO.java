package com.restaurant.dao;
import com.restaurant.model.Dish; import java.sql.PreparedStatement; import java.sql.ResultSet; import java.util.ArrayList;
public class DishDAO extends DAO {
    public DishDAO() { super(); }
    public ArrayList<Dish> searchDish(String key) {
        ArrayList<Dish> result = new ArrayList<>(); String sql = "SELECT * FROM tbldish WHERE dishName LIKE ?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, "%" + key + "%"); ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Dish dish = new Dish(); dish.setId(rs.getInt("id")); dish.setDishName(rs.getString("dishName")); dish.setPrice(rs.getFloat("price")); dish.setCategory(rs.getString("category")); dish.setDescription(rs.getString("description")); result.add(dish);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return result;
    }
    public Dish getDishDetails(int id) {
        Dish dish = null; String sql = "SELECT * FROM tbldish WHERE id = ?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id); ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                dish = new Dish(); dish.setId(rs.getInt("id")); dish.setDishName(rs.getString("dishName")); dish.setPrice(rs.getFloat("price")); dish.setCategory(rs.getString("category")); dish.setDescription(rs.getString("description"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return dish;
    }
    public boolean updateDish(Dish dish) {
        String sql = "UPDATE tbldish SET dishName = ?, price = ?, category = ?, description = ? WHERE id = ?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, dish.getDishName()); ps.setFloat(2, dish.getPrice()); ps.setString(3, dish.getCategory()); ps.setString(4, dish.getDescription()); ps.setInt(5, dish.getId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }
}