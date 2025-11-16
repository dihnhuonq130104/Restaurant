<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Dish Information</title>
    <style>
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background-color: #f8f9fa; color: #343a40; margin: 0; line-height: 1.6; }
        .container { max-width: 1200px; margin: 20px auto; padding: 25px; background-color: #ffffff; border-radius: 8px; box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05); }
        .header-nav { text-align: right; padding: 15px 25px; background-color: #e9ecef; border-bottom: 1px solid #dee2e6; margin: -25px -25px 25px -25px; border-radius: 8px 8px 0 0; }
        .header-nav strong { color: #0056b3; }
        h1 { color: #0056b3; margin-top: 0; margin-bottom: 1rem; border-bottom: 2px solid #e9ecef; padding-bottom: 0.5rem; }
        a { color: #007bff; text-decoration: none; }
        a:hover { text-decoration: underline; }
        .btn { display: inline-block; padding: 10px 20px; font-size: 16px; font-weight: bold; text-align: center; cursor: pointer; border: none; border-radius: 5px; transition: background-color 0.2s; text-decoration: none !important; }
        .btn-primary { background-color: #007bff; color: #ffffff; }
        .btn-primary:hover { background-color: #0056b3; }
        .btn-secondary { background-color: #6c757d; color: #ffffff; }
        .btn-secondary:hover { background-color: #5a6268; }
        .form-group { margin-bottom: 1.5rem; }
        .form-group label { display: block; font-weight: bold; margin-bottom: 0.5rem; }
        .form-control { width: 100%; padding: 10px; font-size: 16px; border: 1px solid #ced4da; border-radius: 5px; box-sizing: border-box; }
        textarea.form-control { resize: vertical; min-height: 80px; }
        .form-actions { margin-top: 20px; display: flex; gap: 10px; }
        .message { padding: 15px; margin-bottom: 20px; border-radius: 5px; font-weight: bold; }
        .message-success { background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .message-error { background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
    </style>
</head>
<body>
<div class="container">
    <div class="header-nav">
        Welcome, <strong>${sessionScope.user.fullName}</strong> | <a href="logout">Logout</a>
    </div>
    <h1>Edit Dish Information (ID: ${dish.id})</h1>
    <%-- KHỐI HIỂN THỊ THÔNG BÁO --%>
    <c:if test="${not empty message}">
        <p class="message message-${messageType}">${message}</p>
    </c:if>

    <c:if test="${not empty dish}">
        <form action="dish" method="post">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" value="${dish.id}">
            <div class="form-group">
                <label for="dishName">Dish Name</label>
                <input type="text" id="dishName" name="dishName" value="${dish.dishName}" class="form-control" required>
            </div>
            <div class="form-group">
                <label for="category">Category</label>
                <input type="text" id="category" name="category" value="${dish.category}" class="form-control" required>
            </div>
            <div class="form-group">
                <label for="price">Price (VND)</label>
                <input type="number" id="price" name="price" value="${dish.price}" class="form-control" required>
            </div>
            <div class="form-group">
                <label for="description">Description</label>
                <textarea id="description" name="description" class="form-control">${dish.description}</textarea>
            </div>
            <div class="form-actions">
                <button type="submit" class="btn btn-primary">Save</button>
                <a href="SearchDish.jsp" class="btn btn-secondary">Back</a>
            </div>
        </form>
    </c:if>
    <c:if test="${empty dish}">
        <p class="message message-error">Dish not found.</p>
    </c:if>
</div>
</body>
</html>