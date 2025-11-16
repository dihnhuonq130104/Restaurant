<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Dish Information</title>
    <style>
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background-color: #f8f9fa; color: #343a40; margin: 0; }
        .container { max-width: 1200px; margin: 20px auto; padding: 25px; background-color: #ffffff; border-radius: 8px; box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05); }
        .header-nav { text-align: right; padding: 15px 25px; background-color: #e9ecef; border-bottom: 1px solid #dee2e6; margin: -25px -25px 25px -25px; border-radius: 8px 8px 0 0; }
        .header-nav strong { color: #0056b3; }
        h1 { color: #0056b3; margin-top: 0; margin-bottom: 1rem; border-bottom: 2px solid #e9ecef; padding-bottom: 0.5rem; }
        a { color: #007bff; text-decoration: none; }
        a:hover { text-decoration: underline; }
        .btn { display: inline-block; padding: 10px 20px; font-size: 16px; font-weight: bold; text-align: center; cursor: pointer; border: none; border-radius: 5px; transition: background-color 0.2s; text-decoration: none !important; }
        .btn-secondary { background-color: #6c757d; color: #ffffff; }
        .btn-secondary:hover { background-color: #5a6268; }
        .menu-list { list-style: none; padding: 0; }
        .menu-list li { margin-bottom: 10px; }
        .menu-list li a { display: block; padding: 15px; background-color: #e9ecef; border-radius: 5px; font-weight: bold; text-decoration: none; }
        .menu-list li a:hover { background-color: #ced4da; color: #0056b3; }
    </style>
</head>
<body>
<div class="container">
    <div class="header-nav">
        Welcome, <strong>${sessionScope.user.fullName}</strong> | <a href="logout">Logout</a>
    </div>
    <h1>Manage Dish Information</h1>
    <ul class="menu-list">
        <li><a href="SearchDish.jsp">Edit Dish Information</a></li>
        <li><a href="#">Add Dish</a></li>
    </ul>
    <br/>
    <a href="ManagementStaff.jsp" class="btn btn-secondary">Back</a>
</div>
</body>
</html>