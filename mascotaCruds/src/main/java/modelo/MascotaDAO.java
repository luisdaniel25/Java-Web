package modelo;

import java.sql.*;
import java.util.*;

public class MascotaDAO {

	public List<Mascota> listar() {
		List<Mascota> lista = new ArrayList<>();
		String sql = "SELECT * FROM mascotas";

		try (Connection con = Conexion.conectarBD()) {
			if (con == null) {
				System.err.println("Conexión nula al listar mascotas.");
				return lista;
			}
			try (Statement stmt = con.createStatement(); ResultSet rs = stmt.executeQuery(sql)) {
				while (rs.next()) {
					Mascota mascota = new Mascota();
					mascota.setId(rs.getInt("id"));
					mascota.setNombre(rs.getString("nombre"));
					mascota.setEspecie(rs.getString("especie"));
					mascota.setEdad(rs.getInt("edad"));
					lista.add(mascota);
				}
			}
		} catch (SQLException e) {
			System.err.println("Error al listar mascotas: " + e.getMessage());
		}
		return lista;
	}

	public void insertar(Mascota mascota) {
		String sql = "INSERT INTO mascotas (nombre, especie, edad) VALUES (?, ?, ?)";

		try (Connection con = Conexion.conectarBD()) {
			if (con == null) {
				System.err.println("Conexión nula al insertar mascota.");
				return;
			}
			try (PreparedStatement ps = con.prepareStatement(sql)) {
				ps.setString(1, mascota.getNombre());
				ps.setString(2, mascota.getEspecie());
				ps.setInt(3, mascota.getEdad());
				ps.executeUpdate();
			}
		} catch (SQLException e) {
			System.err.println("Error al insertar mascota: " + e.getMessage());
		}
	}

	public Mascota obtenerPorId(int id) {
		Mascota mascota = null;
		String sql = "SELECT * FROM mascotas WHERE id = ?";

		try (Connection con = Conexion.conectarBD()) {
			if (con == null) {
				System.err.println("Conexión nula al obtener mascota por ID.");
				return null;
			}
			try (PreparedStatement ps = con.prepareStatement(sql)) {
				ps.setInt(1, id);
				try (ResultSet rs = ps.executeQuery()) {
					if (rs.next()) {
						mascota = new Mascota();
						mascota.setId(rs.getInt("id"));
						mascota.setNombre(rs.getString("nombre"));
						mascota.setEspecie(rs.getString("especie"));
						mascota.setEdad(rs.getInt("edad"));
					}
				}
			}
		} catch (SQLException e) {
			System.err.println("Error al obtener mascota por ID: " + e.getMessage());
		}
		return mascota;
	}

	public void actualizar(Mascota mascota) {
		String sql = "UPDATE mascotas SET nombre=?, especie=?, edad=? WHERE id=?";

		try (Connection con = Conexion.conectarBD()) {
			if (con == null) {
				System.err.println("Conexión nula al actualizar mascota.");
				return;
			}
			try (PreparedStatement ps = con.prepareStatement(sql)) {
				ps.setString(1, mascota.getNombre());
				ps.setString(2, mascota.getEspecie());
				ps.setInt(3, mascota.getEdad());
				ps.setInt(4, mascota.getId());
				ps.executeUpdate();
			}
		} catch (SQLException e) {
			System.err.println("Error al actualizar mascota: " + e.getMessage());
		}
	}

	public void eliminar(int id) {
		String sql = "DELETE FROM mascotas WHERE id=?";

		try (Connection con = Conexion.conectarBD()) {
			if (con == null) {
				System.err.println("Conexión nula al eliminar mascota.");
				return;
			}
			try (PreparedStatement ps = con.prepareStatement(sql)) {
				ps.setInt(1, id);
				ps.executeUpdate();
			}
		} catch (SQLException e) {
			System.err.println("Error al eliminar mascota: " + e.getMessage());
		}
	}
}
