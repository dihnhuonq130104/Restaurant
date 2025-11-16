<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Restaurant Login</title>
    <style>
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background-color: #f8f9fa; color: #343a40; margin: 0; line-height: 1.6; }
        .login-body { display: flex; justify-content: center; align-items: center; height: 100vh; }
        .login-container { padding: 40px; background-color: white; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.15); width: 100%; max-width: 400px; }
        .login-container h1 { text-align: center; color: #0056b3; margin-top: 0; margin-bottom: 24px; border-bottom: 2px solid #e9ecef; padding-bottom: 0.5rem; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; font-weight: bold; margin-bottom: 0.5rem; }
        .form-control { width: 100%; padding: 12px; font-size: 16px; border: 1px solid #ced4da; border-radius: 5px; box-sizing: border-box; }
        .btn { display: inline-block; padding: 12px 20px; font-size: 16px; font-weight: bold; text-align: center; cursor: pointer; border: none; border-radius: 5px; transition: background-color 0.2s; }
        .btn-primary { background-color: #007bff; color: #ffffff; }
        .btn-primary:hover { background-color: #0056b3; }
        .message-error { padding: 15px; margin-bottom: 20px; border-radius: 5px; font-weight: bold; background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; text-align: center; }
    </style>
</head>
<body class="login-body">
<div class="login-container">
    <h1>Management Login</h1>
    <form action="login" method="post">
        <c:if test="${not empty error}">
            <p class="message-error">${error}</p>
        </c:if>
        <div class="form-group">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" class="form-control" required>
        </div>
        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" class="form-control" required>
        </div>
        <button type="submit" class="btn btn-primary" style="width:100%;">Login</button>
    </form>
</div>
</body>
</html>