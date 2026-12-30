<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Error - Gated Community Complaint Tracker</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
	<div class="container mt-5" style="max-width: 480px;">
		<div class="card shadow-sm border-danger">
			<div class="card-body p-4 text-center">
				<h3 class="text-danger mb-3">Something Went Wrong</h3>

				<%
					String errorMessage = (String) request.getAttribute("errorMessage");
					String displayMessage = (errorMessage != null && !errorMessage.isBlank())
							? errorMessage
							: "An unexpected error occurred while processing your request.";
				%>
				<div class="alert alert-danger" role="alert"><%= displayMessage %></div>

				<div class="d-flex justify-content-center gap-2 mt-3">
					<a href="${pageContext.request.contextPath}/login" class="btn btn-primary">Back to Login</a>
					<a href="${pageContext.request.contextPath}/register" class="btn btn-outline-secondary">Register</a>
				</div>
			</div>
		</div>
	</div>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>