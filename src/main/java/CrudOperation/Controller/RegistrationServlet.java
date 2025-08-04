package CrudOperation.Controller;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import CrudOperation.Model.Pintrest;
import CrudOperation.Model.PintrestDao;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/RegisterServlet")
public class RegistrationServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String name = request.getParameter("firstname") + " "+ request.getParameter("lastname");
		String email = request.getParameter("email");
		long number = Long.parseLong(request.getParameter("contactn"));
		String password = request.getParameter("password");
		String hashPass = BCrypt.hashpw(password, BCrypt.gensalt());
		PintrestDao dao = new PintrestDao();
		Pintrest us = new Pintrest(name, number,email, hashPass);
		int i = dao.insert(us);
		if(i!=0) {
			response.sendRedirect("Login.jsp");
		}else {
			request.setAttribute("msg", "Sorry, try again...!!");
			RequestDispatcher rd = request.getRequestDispatcher("register.jsp");
			rd.forward(request, response);

		}
		
	}
}
