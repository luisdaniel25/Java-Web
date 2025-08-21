<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Prueba de Conexión</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
body {
	background-color: #f8f9fa;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.card {
	max-width: 500px;
	margin: 80px auto;
	border-radius: 12px;
}

.emoji {
	font-size: 3rem;
}

.footer {
	text-align: center;
	margin-top: 60px;
	color: #888;
	font-size: 0.9rem;
}
</style>
</head>
<body>

	<div class="card shadow text-center">
		<div class="card-body py-5">
			<%
			Boolean estado = (Boolean) request.getAttribute("estadoConexion");
			if (estado != null && estado) {
			%>
			<div class="emoji mb-3">Conexion Buena</div>
			<h4 class="text-success">Conexión exitosa a la base de datos!</h4>
			<%
			} else {
			%>
			<div class="emoji mb-3">Conexion Mala</div>
			<h4 class="text-danger">Error al conectar con la base de datos.</h4>
			<p class="text-muted">Verifica tu configuración de conexión.</p>
			<%
			}
			%>
			<a href="index.jsp" class="btn btn-primary mt-4"> Volver al
				inicio</a> <a href="TestConexion" class="btn btn-outline-primary mt-3">🔄
				Reintentar conexión</a>
		</div>
	</div>

	<div class="footer">Desarrollado por SENA  &middot; 2025</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
