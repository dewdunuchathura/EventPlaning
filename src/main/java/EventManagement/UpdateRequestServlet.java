package EventManagement;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/UpdateRequestServlet")
public class UpdateRequestServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String status = request.getParameter("status");
        double totalPrice = Double.parseDouble(request.getParameter("totalPrice"));

        boolean result = EventManageControl.updateRequestStatusAndPrice(id, status, totalPrice);

        if (result) {
            response.sendRedirect("RequestGetAllServlet");
        } else {
            response.getWriter().println("Failed to update request.");
        }
    }
}
