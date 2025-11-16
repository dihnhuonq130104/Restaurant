package com.restaurant.dao;
import com.restaurant.model.ComboDish; import java.sql.PreparedStatement;
public class ComboDishDAO extends DAO {
    public ComboDishDAO() { super(); }
    public boolean saveComboDish(ComboDish comboDish, int comboId) {
        String sql = "INSERT INTO tblcombodish(dishId, comboId, quantity, price) VALUES(?,?,?,?)";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, comboDish.getDish().getId()); ps.setInt(2, comboId); ps.setInt(3, comboDish.getQuantity()); ps.setFloat(4, comboDish.getPrice());
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }
}