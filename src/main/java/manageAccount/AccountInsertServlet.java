package manageAccount;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import UserPackage.UserController;


@WebServlet("/AccountInsertServlet")
public class AccountInsertServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String NIC = request.getParameter("NIC");
        String password = request.getParameter("password");

        boolean isSuccess = AccountController.insertAccount(name, email, phone, NIC, password);

        if (isSuccess) {
            // If account is successfully created, redirect to the list of accounts
            response.sendRedirect("AccountGetAllServlet");
        } else {
            // If insertion fails, forward to AccountCreate.jsp with error message
            request.setAttribute("errorMessage", "Account creation failed. Please try again.");
            RequestDispatcher dispatcher = request.getRequestDispatcher("AccountCreate.jsp");
            dispatcher.forward(request, response);
        }
    }

}
