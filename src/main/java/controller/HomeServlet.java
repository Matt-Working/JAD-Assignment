
package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import model.Category;
import model.CategoryDAO;
import model.Service;
import model.ServiceDAO;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private CategoryDAO categoryDAO = new CategoryDAO();
    private ServiceDAO serviceDAO = new ServiceDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Category> categories = categoryDAO.getAllCategories();
        Map<Integer, List<Service>> servicesMap = new HashMap<>();

        for (Category c : categories) {
            List<Service> services = serviceDAO.getServicesByCategory(c.getId());
            servicesMap.put(c.getId(), services);
        }

        request.setAttribute("categories", categories);
        request.setAttribute("servicesMap", servicesMap);

        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}