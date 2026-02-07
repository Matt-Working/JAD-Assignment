
package model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ServiceDAO {

    // Same DB settings as CategoryDAO
    private String jdbcURL  = "jdbc:postgresql://YOUR_HOST/YOUR_DB";
    private String jdbcUser = "YOUR_USERNAME";
    private String jdbcPass = "YOUR_PASSWORD";

    public List<Service> getServicesByCategory(int categoryId) {
        List<Service> list = new ArrayList<>();

        String sql = "SELECT id, category_id, name, description " +
                     "FROM services WHERE category_id = ? ORDER BY id";

        try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUser, jdbcPass);
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, categoryId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Service s = new Service();
                s.setId(rs.getInt("id"));
                s.setCategoryId(rs.getInt("category_id"));
                s.setName(rs.getString("name"));
                s.setDescription(rs.getString("description"));
                list.add(s);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}