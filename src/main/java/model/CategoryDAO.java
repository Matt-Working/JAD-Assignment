

package model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CategoryDAO {

    // TODO: change these to your actual DB settings
    private String jdbcURL  = "jdbc:postgresql://YOUR_HOST/YOUR_DB";
    private String jdbcUser = "YOUR_USERNAME";
    private String jdbcPass = "YOUR_PASSWORD";

    public List<Category> getAllCategories() {
        List<Category> list = new ArrayList<>();

        String sql = "SELECT id, name, description FROM categories ORDER BY id";

        try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUser, jdbcPass);
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Category c = new Category();
                c.setId(rs.getInt("id"));
                c.setName(rs.getString("name"));
                c.setDescription(rs.getString("description"));
                list.add(c);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}