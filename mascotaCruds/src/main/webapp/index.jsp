<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Gestión de Mascotas</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	background-color: #f1f3f5;
}

.card {
	border-radius: 16px;
}

.card-header {
	border-top-left-radius: 16px;
	border-top-right-radius: 16px;
}

.btn-lg {
	font-size: 1.1rem;
	padding: 0.75rem 1.25rem;
}

.footer {
	background-color: #ffffff;
	padding: 1rem;
	font-size: 0.9rem;
	border-top: 1px solid #dee2e6;
	margin-top: 3rem;
	text-align: center;
}

hr {
	border-top: 1px solid #dee2e6;
}
</style>
</head>
<body>
	<div class="container-md mt-5">
		<div class="card shadow-sm">
			<div class="card-header bg-primary text-white text-center py-4">
				<h2 class="mb-0">Sistema de Gestión de Mascotas</h2>
			</div>
			<div class="card-body text-center py-5">
				<p class="lead mb-4">
					Bienvenido al sistema <strong>CRUD de mascotas</strong>. Selecciona
					una acción para comenzar:
				</p>

				<div class="d-grid gap-3 col-10 col-md-6 mx-auto mb-4">
					<a href="MascotaControlador?accion=listar"
						class="btn btn-success btn-lg"> Listar Mascotas</a> <a
						href="MascotaControlador?accion=nuevo"
						class="btn btn-info btn-lg text-white"> Nueva Mascota</a>
				</div>

				<hr class="my-4">

				<div class="mt-4">
					<h4 class="mb-3">Prueba de conexión a la base de datos</h4>
					<a href="TestConexion"
						class="btn btn
					-outline-secondary btn-lg">Probar
						conexión</a>
				</div>
			</div>
			<div class="card-footer text-muted text-center">
				Desarrollado por <strong>SENA </strong> &middot; 2025
			</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
