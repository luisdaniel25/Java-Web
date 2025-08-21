package modelo;

import javax.swing.JOptionPane;

public class Test {

	public static void main(String[] args) {
		Conexion conectarBD = new Conexion();

		if (conectarBD.conectarBD() != null) {
			System.out.println("Conectado a la base datos");
		} else {
			JOptionPane.showMessageDialog(null, "No conectado a la base datos");
		}

	}

}
