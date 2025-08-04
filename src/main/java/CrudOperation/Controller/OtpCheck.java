package CrudOperation.Controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;


@WebServlet("/otpCheck")
public class OtpCheck extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public OtpCheck() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String userotp = request.getParameter("userotp");
		String orOtp = request.getParameter("orOtp");
		String email = request.getParameter("email");
		if(userotp.equals(orOtp)) {
			request.setAttribute("email", email);
			RequestDispatcher rd = request.getRequestDispatcher("UpdatePass.jsp");
			rd.forward(request, response);
			
		}
		else {
			request.setAttribute("wrong", "not correct!!");
			RequestDispatcher rd = request.getRequestDispatcher("Otpphase.jsp");
			rd.forward(request, response);
		}
	
	}

}
