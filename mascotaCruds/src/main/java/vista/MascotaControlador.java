package vista;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.Mascota;
import modelo.MascotaDAO;

import java.io.IOException;
import java.util.List;

@WebServlet("/MascotaControlador")
public class MascotaControlador extends HttpServlet {
	private static final long serialVersionUID = 1L;
	MascotaDAO dao = new MascotaDAO();

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String accion = request.getParameter("accion");

		if (accion == null || accion.equals("listar")) {
			List<Mascota> lista = dao.listar();
			request.setAttribute("mascotas", lista);
			request.getRequestDispatcher("vistas/listar.jsp").forward(request, response);

		} else if (accion.equals("nuevo")) {
			request.getRequestDispatcher("vistas/formulario.jsp").forward(request, response);

		} else if (accion.equals("editar")) {
			try {
				int id = Integer.parseInt(request.getParameter("id"));

				Mascota m = dao.obtenerPorId(id);
				request.setAttribute("mascota", m);
				request.getRequestDispatcher("vistas/formulario.jsp").forward(request, response);
			} catch (NumberFormatException e) {
				response.sendRedirect("MascotaControlador?accion=listar");
			}

		} else if (accion.equals("eliminar")) {
			try {
				int id = Integer.parseInt(request.getParameter("id"));
				dao.eliminar(id);
			} catch (NumberFormatException e) {

			}
			response.sendRedirect("MascotaControlador");
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String nombre = request.getParameter("nombre");
		String especie = request.getParameter("especie");
		String edadStr = request.getParameter("edad");
		String idStr = request.getParameter("id");

		Mascota mascota = new Mascota();
		mascota.setNombre(nombre != null ? nombre.trim() : "");
		mascota.setEspecie(especie != null ? especie.trim() : "");

		try {
			mascota.setEdad(Integer.parseInt(edadStr));
		} catch (NumberFormatException e) {
			mascota.setEdad(0);
		}

		if (idStr != null && !idStr.trim().isEmpty()) {
			try {
				mascota.setId(Integer.parseInt(idStr.trim()));
				dao.actualizar(mascota);
			} catch (NumberFormatException e) {

			}
		} else {
			dao.insertar(mascota);
		}
		request.setAttribute("Mensaje", "Mascota Registrada Con Exito ");
		response.sendRedirect("index.jsp");
	}
}
