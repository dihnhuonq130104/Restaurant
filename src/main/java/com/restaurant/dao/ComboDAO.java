package com.restaurant.dao;

import com.restaurant.model.Combo;
import com.restaurant.model.ComboDish;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class ComboDAO extends DAO {

    public ComboDAO() {
        super();
    }

    /**
     * KIỂM TRA MỚI: Kiểm tra xem tên combo đã tồn tại hay chưa.
     * @param name Tên combo cần kiểm tra.
     * @return true nếu tên đã tồn tại, false nếu ngược lại.
     */
    public boolean checkComboByName(String name) {
        String sql = "SELECT COUNT(*) FROM tblcombo WHERE comboName = ?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, name);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    /**
     * KIỂM TRA MỚI: Kiểm tra xem có combo nào chứa chính xác cùng một tập hợp các món ăn hay không.
     * @param dishes Danh sách các món ăn (ComboDish) cần kiểm tra.
     * @return Tên của combo bị trùng lặp nếu tìm thấy, null nếu không.
     */
    public String checkDuplicateComboByDishes(List<ComboDish> dishes) {
        // Lấy danh sách ID của các món ăn từ danh sách đầu vào và sắp xếp chúng
        List<Integer> dishIds = dishes.stream()
                .map(cd -> cd.getDish().getId())
                .sorted()
                .collect(Collectors.toList());
        int numberOfDishes = dishIds.size();

        // Câu lệnh SQL để tìm các combo có cùng số lượng món ăn
        String sql = "SELECT c.id, c.comboName " +
                "FROM tblcombo c " +
                "JOIN tblcombodish cd ON c.id = cd.comboId " +
                "GROUP BY c.id, c.comboName " +
                "HAVING COUNT(DISTINCT cd.dishId) = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, numberOfDishes);
            ResultSet rs = ps.executeQuery();

            // Duyệt qua các combo có cùng số lượng món ăn
            while (rs.next()) {
                int comboId = rs.getInt("id");
                String comboName = rs.getString("comboName");

                // Lấy danh sách ID các món ăn của combo này từ CSDL và sắp xếp
                List<Integer> existingDishIds = new ArrayList<>();
                String detailSql = "SELECT dishId FROM tblcombodish WHERE comboId = ? ORDER BY dishId";
                try (PreparedStatement detailPs = con.prepareStatement(detailSql)) {
                    detailPs.setInt(1, comboId);
                    ResultSet detailRs = detailPs.executeQuery();
                    while (detailRs.next()) {
                        existingDishIds.add(detailRs.getInt("dishId"));
                    }
                }

                // So sánh hai danh sách ID đã được sắp xếp
                if (dishIds.equals(existingDishIds)) {
                    return comboName; // Trả về tên combo bị trùng lặp
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null; // Không tìm thấy combo nào trùng lặp
    }

    // Các phương thức cũ vẫn giữ nguyên
    public ArrayList<Combo> getAllCombos() {
        ArrayList<Combo> result = new ArrayList<>();
        String sql = "SELECT * FROM tblcombo ORDER BY id DESC";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Combo combo = new Combo();
                combo.setId(rs.getInt("id"));
                combo.setComboName(rs.getString("comboName"));
                combo.setPrice(rs.getFloat("price"));
                combo.setDescription(rs.getString("description"));
                result.add(combo);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    public int saveCombo(Combo combo) {
        String sql = "INSERT INTO tblcombo(comboName, price, description) VALUES(?,?,?)";
        try (PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, combo.getComboName());
            ps.setFloat(2, combo.getPrice());
            ps.setString(3, combo.getDescription());
            ps.executeUpdate();
            ResultSet generatedKeys = ps.getGeneratedKeys();
            if (generatedKeys.next()) {
                return generatedKeys.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
}