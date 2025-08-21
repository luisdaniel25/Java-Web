<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="java.util.*, modelo.Mascota"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Listado de Mascotas</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	background-color: #f8f9fa;
}

.container {
	margin-top: 50px;
}
</style>
</head>
<body>
	<div class="container">
		<div class="card shadow-sm">
			<div class="card-header bg-primary text-white text-center">
				<h2 class="mb-0">Listado de Mascotas</h2>
			</div>
			<div class="card-body">
				<div class="text-end mb-3">
					<a href="MascotaControlador?accion=nuevo" class="btn btn-success">
						Nueva Mascota </a>
				</div>

				<table
					class="table table-bordered table-hover table-striped align-middle">
					<thead class="table-dark">
						<tr>
							<th scope="col">ID</th>
							<th scope="col">Nombre</th>
							<th scope="col">Especie</th>
							<th scope="col">Edad</th>
							<th scope="col" class="text-center">Acciones</th>
						</tr>
					</thead>
					<tbody>
						<%
						List<Mascota> mascotas = (List<Mascota>) request.getAttribute("mascotas");
						if (mascotas != null && !mascotas.isEmpty()) {
							for (Mascota mascota : mascotas) {
						%>
						<tr>
							<td><%=mascota.getId()%></td>
							<td><%=mascota.getNombre()%></td>
							<td><%=mascota.getEspecie()%></td>
							<td><%=mascota.getEdad()%></td>
							<td class="text-center"><a
								href="MascotaControlador?accion=editar&id=<%=mascota.getId()%>"
								class="btn btn-sm btn-warning me-1"
								onclick="return confirm('¿Estás seguro de editar esta mascota?');">
									Editar </a> <a
								href="MascotaControlador?accion=eliminar&id=<%=mascota.getId()%>"
								class="btn btn-sm btn-danger"
								onclick="return confirm('¿Estás seguro de eliminar esta mascota?');">
									Eliminar </a></td>

						</tr>
						<%
						}
						} else {
						%>
						<tr>
							<td colspan="5" class="text-center text-muted">No hay
								mascotas registradas.</td>
						</tr>
						<%
						}
						%>
					</tbody>
				</table>
			</div>
			<div class="card-footer text-muted text-center">Desarrollado
				por Luis Jimenez</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
