package EventManagement;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/RequestDeleteServlet")
public class RequestDeleteServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));  // Get the id as an int
            boolean isDeleted = EventManageControl.deleteRequestById(id);

            if (isDeleted) {
                response.sendRedirect("RequestGetAllServlet");
            } else {
                response.getWriter().println("Error deleting the request.");
            }
        } catch (NumberFormatException e) {
            response.getWriter().println("Invalid request ID.");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("An error occurred while deleting the request.");
        }
    }
}
