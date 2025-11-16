<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add New Combo</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; padding: 20px; }
        .container { max-width: 900px; margin: auto; background: #fff; padding: 20px; border: 1px solid #ccc; }
        h1, h3 { text-align: center; margin-top: 0; }
        table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
        table, th, td { border: 1px solid #999; }
        th, td { padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
        input[type="text"], input[type="number"] { width: 100%; padding: 6px; box-sizing: border-box; border: 1px solid #999; }
        .info-table input { border: none; }
        .search-container { display: flex; width: 100%; margin-bottom: 20px; }
        .search-container input[type="text"] { flex-grow: 1; border-right: none; }
        .btn { padding: 8px 15px; border: 1px solid #005a9e; background-color: #d8e6f3; font-weight: bold; cursor: pointer; }
        .bottom-nav { display: flex; justify-content: space-between; margin-top: 20px; }
        .message { padding: 15px; margin-bottom: 20px; border-radius: 5px; font-weight: bold; text-align: center; }
        .message-success { background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .message-error { background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
    </style>
</head>
<body>
<div class="container">
    <h1>Add New Combo</h1>

    <%-- KHỐI HIỂN THỊ THÔNG BÁO LINH HOẠT --%>
    <c:choose>
        <c:when test="${not empty flashMessage}">
            <p class="message message-${not empty messageType ? messageType : 'success'}">${flashMessage}</p>
        </c:when>
        <c:when test="${not empty sessionScope.flashMessage}">
            <p class="message message-success">${sessionScope.flashMessage}</p>
            <c:remove var="flashMessage" scope="session" />
        </c:when>
    </c:choose>

    <form action="combo" method="post" id="mainComboForm">
        <input type="hidden" name="action" value="saveCombo">
        <table class="info-table">
            <thead><tr><th>Combo Name</th><th>Price(VND)</th><th>Description</th></tr></thead>
            <tbody><tr>
                <%-- Giữ lại giá trị đã nhập nếu submit lỗi --%>
                <td><input type="text" name="comboName" value="${param.comboName}" required></td>
                <td><input type="number" name="price" value="${param.price}" required></td>
                <td><input type="text" name="description" value="${param.description}"></td>
            </tr></tbody>
        </table>
    </form>

    <form action="combo" method="post">
        <input type="hidden" name="action" value="searchDish">
        <div class="search-container">
            <input type="text" name="keyword" value="${not empty param.keyword ? param.keyword : ''}" placeholder="Enter dish name to search...">
            <button type="submit" class="btn">Search</button>
        </div>
    </form>

    <h3>Dish List</h3>
    <table>
        <thead><tr><th>ID</th><th>Dish Name</th><th>Category</th><th>Description</th><th>Price(VND)</th><th>Action</th></tr></thead>
        <tbody>
        <c:forEach var="dish" items="${dishList}">
            <tr><td>${dish.id}</td><td>${dish.dishName}</td><td>${dish.category}</td><td>${dish.description}</td><td><fmt:formatNumber value="${dish.price}" type="number" groupingUsed="true"/></td><td><a href="combo?action=addDishToCombo&dishId=${dish.id}">Add</a></td></tr>
        </c:forEach>
        <c:if test="${empty dishList}"><tr><td colspan="6" style="text-align: center;">No search results.</td></tr></c:if>
        </tbody>
    </table>

    <h3>Selected Dish List</h3>
    <table>
        <thead><tr><th>ID</th><th>Dish Name</th><th>Category</th><th>Description</th><th>Price(VND)</th><th>Quantity</th></tr></thead>
        <tbody>
        <c:forEach var="cd" items="${sessionScope.selectedDishes}">
            <tr><td>${cd.dish.id}</td><td>${cd.dish.dishName}</td><td>${cd.dish.category}</td><td>${cd.dish.description}</td><td><fmt:formatNumber value="${cd.dish.price}" type="number" groupingUsed="true"/></td><td>${cd.quantity}</td></tr>
        </c:forEach>
        <c:if test="${empty sessionScope.selectedDishes}"><tr><td colspan="6" style="text-align: center;">No dishes selected yet.</td></tr></c:if>
        </tbody>
    </table>

    <div class="bottom-nav">
        <a href="combo?action=list" class="btn">Back</a>
        <button type="submit" form="mainComboForm" class="btn">Save</button>
    </div>
</div>
</body>
</html>