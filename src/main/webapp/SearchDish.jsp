<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Dish</title>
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
        .form-control { width: 100%; padding: 10px; font-size: 16px; border: 1px solid #ced4da; border-radius: 5px; box-sizing: border-box; }
        .form-inline { display: flex; gap: 10px; align-items: center; margin-bottom: 20px; }
        .form-inline .form-control { width: auto; flex-grow: 1; }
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
    <h1>Search Dish to Edit</h1>
    <form action="dish" method="post" class="form-inline">
        <input type="hidden" name="action" value="search">
        <input type="text" name="dishName" value="${searchKeyword}" class="form-control" placeholder="Enter dish name...">
        <button type="submit" class="btn btn-primary">Search</button>
    </form>

    <c:if test="${not empty message}">
        <p class="message-success">${message}</p>
    </c:if>

    <table class="data-table">
        <thead>
        <tr><th>ID</th><th>Dish Name</th><th>Category</th><th>Description</th><th>Price (VND)</th><th>Action</th></tr>
        </thead>
        <tbody>
        <c:forEach var="dish" items="${dishList}">
            <tr>
                <td>${dish.id}</td>
                <td>${dish.dishName}</td>
                <td>${dish.category}</td>
                <td>${dish.description}</td>
                <td><fmt:formatNumber value="${dish.price}" type="number" groupingUsed="true"/></td>
                <td><a href="dish?action=edit&id=${dish.id}" class="action-link">Edit</a></td>
            </tr>
        </c:forEach>
        <c:if test="${empty dishList}">
            <tr><td colspan="6" style="text-align: center;">No dishes found. Please try another search.</td></tr>
        </c:if>
        </tbody>
    </table>
    <br/>
    <a href="ManageDishInformation.jsp" class="btn btn-secondary">Back</a>
</div>
</body>
</html>