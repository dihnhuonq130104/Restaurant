<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Combo</title>
    <style>
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background-color: #f8f9fa; color: #343a40; margin: 0; line-height: 1.6; }
        .container { max-width: 1200px; margin: 20px auto; padding: 25px; background-color: #ffffff; border-radius: 8px; box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05); }
        .header-nav { text-align: right; padding: 15px 25px; background-color: #e9ecef; border-bottom: 1px solid #dee2e6; margin: -25px -25px 25px -25px; border-radius: 8px 8px 0 0; }
        .header-nav strong { color: #0056b3; }
        h1, h3 { color: #0056b3; margin-top: 0; margin-bottom: 1rem; border-bottom: 2px solid #e9ecef; padding-bottom: 0.5rem; }
        a { color: #007bff; text-decoration: none; }
        a:hover { text-decoration: underline; }
        .btn { display: inline-block; padding: 10px 20px; font-size: 16px; font-weight: bold; text-align: center; cursor: pointer; border: none; border-radius: 5px; transition: background-color 0.2s; text-decoration: none !important; }
        .btn-secondary { background-color: #6c757d; color: #ffffff; }
        .btn-secondary:hover { background-color: #5a6268; }
        .btn-success { background-color: #28a745; color: white; }
        .btn-success:hover { background-color: #218838; }
        .form-actions { margin-top: 20px; display: flex; gap: 10px; }
        .data-table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        .data-table th, .data-table td { padding: 12px 15px; border: 1px solid #dee2e6; text-align: left; }
        .data-table thead th { background-color: #007bff; color: #ffffff; font-weight: bold; border-color: #0056b3; }
        .data-table tbody tr:nth-child(even) { background-color: #f8f9fa; }
        .data-table tbody tr:hover { background-color: #e9ecef; }
        .data-table .action-link { font-weight: bold; }
        .message-success { padding: 15px; margin-bottom: 20px; border-radius: 5px; font-weight: bold; background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
    </style>
</head>
<body>
<div class="container">
<div class="header-nav">
    Welcome, <strong>${sessionScope.user.fullName}</strong> | <a href="logout">Logout</a>
</div>
<h1>Manage Combos</h1>
<c:if test="${not empty message}"><p class="message-success">${message}</p></c:if>
    <div class="form-actions" style="justify-content: space-between; margin-bottom: 20px;">
        <a href="combo?action=clear" class="btn btn-success">Add New Combo</a>
        <a href="ManagementStaff.jsp" class="btn btn-secondary">Back</a>
    </div>

    <h3>Existing Combos</h3>
    <table class="data-table">
        <thead>
        <tr><th>ID</th><th>Combo Name</th><th>Price (VND)</th><th>Description</th><th>Action</th></tr>
        </thead>
        <tbody>
        <c:forEach var="combo" items="${comboList}">
            <tr>
                <td>${combo.id}</td>
                <td>${combo.comboName}</td>
                <td><fmt:formatNumber value="${combo.price}" type="number" groupingUsed="true"/></td>
                <td>${combo.description}</td>
                <td><a href="#" class="action-link">Edit</a></td>
            </tr>
        </c:forEach>
        <c:if test="${empty comboList}">
            <tr><td colspan="5" style="text-align: center;">No combos found. Click 'Add New Combo' to create one.</td></tr>
        </c:if>
        </tbody>
    </table>
</div>
</body>
</html>