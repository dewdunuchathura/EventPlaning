package manageAccount;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AccountUpdateServlet")
public class AccountUpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Show the update form with existing data
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        AccountUserModel account = AccountController.getAccountById(id);
        request.setAttribute("account", account);
        RequestDispatcher dispatcher = request.getRequestDispatcher("AccountUpdate.jsp");
        dispatcher.forward(request, response);
    }

    // Process form submission
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");  // Account ID (this is not updated)
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String NIC = request.getParameter("NIC");
        String password = request.getParameter("password");

        try {
            // Update account
            boolean isTrue = AccountController.updateAccount(id, name, email, phone, NIC, password);

            if (isTrue) {
                response.getWriter().println("<script>alert('Account updated successfully'); window.location.href='AccountGetAllServlet';</script>");
            } else {
                RequestDispatcher dispatcher = request.getRequestDispatcher("wrong.jsp");
                dispatcher.forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            RequestDispatcher dispatcher = request.getRequestDispatcher("wrong.jsp");
            dispatcher.forward(request, response);
        }
    }
}
