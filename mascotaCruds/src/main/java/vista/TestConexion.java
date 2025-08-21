package vista;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.Conexion;

import java.io.IOException;

@WebServlet("/TestConexion")
public class TestConexion extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public TestConexion() {
		super();
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		Conexion conectarBD = new Conexion();

		boolean conexionExitosa = conectarBD.conectarBD() != null;

		request.setAttribute("estadoConexion", conexionExitosa);
		request.getRequestDispatcher("vistas/conexion.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}
}
