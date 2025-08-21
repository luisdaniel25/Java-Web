<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="modelo.Mascota"%>

<%
Mascota mascota = (Mascota) request.getAttribute("mascota");
boolean esEdicion = mascota != null;
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title><%=esEdicion ? "Editar Mascota" : "Nueva Mascota"%></title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
body {
	background-color: #f8f9fa;
}

.card {
	border-radius: 12px;
}
</style>
</head>
<body>
	<div class="container mt-5">
		<div class="card shadow">
			<div class="card-header bg-info text-white text-center">
				<h3 class="mb-0">
					<%=esEdicion ? "✏️ Editar Mascota" : " Nueva Mascota"%>
				</h3>
			</div>
			<div class="card-body">
				<form action="MascotaControlador" method="post">
					<%
					if (esEdicion) {
					%>
					<input type="hidden" name="id" value="<%=mascota.getId()%>">
					<%
					}
					%>

					<div class="mb-3">
						<label for="nombre" class="form-label">Nombre</label> <input
							type="text" class="form-control" id="nombre" name="nombre"
							required value="<%=esEdicion ? mascota.getNombre() : ""%>">
					</div>

					<div class="mb-3">
						<label for="especie" class="form-label">Especie</label> <input
							type="text" class="form-control" id="especie" name="especie"
							required value="<%=esEdicion ? mascota.getEspecie() : ""%>">
					</div>

					<div class="mb-3">
						<label for="edad" class="form-label">Edad</label> <input
							type="number" class="form-control" id="edad" name="edad" required
							min="0" value="<%=esEdicion ? mascota.getEdad() : ""%>">
					</div>

					<div class="d-flex justify-content-between">
						<a href="MascotaControlador" class="btn btn-secondary">⬅️
							Volver</a>
						<button type="submit" class="btn btn-primary">Guardar</button>
					</div>
				</form>
			</div>
			<div class="card-footer text-center text-muted">Desarrollado
				por Luis Jimenez</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
F
