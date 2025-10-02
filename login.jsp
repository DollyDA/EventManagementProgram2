<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - EventPlannerEase</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #e8f5e9, #c8e6c9);
            color: #14532d;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 100vh;
        }

        .login-box {
            background-color: #ffffff;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
            text-align: center;
            width: 350px;
        }

        h2 {
            margin-bottom: 20px;
            font-size: 2rem;
            color: #2e7d32;
        }

        label {
            display: block;
            text-align: left;
            margin-bottom: 5px;
            font-weight: bold;
            color: #1b5e20;
        }

        input[type="email"],
        input[type="password"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #81c784;
            border-radius: 8px;
            font-size: 1rem;
            background-color: #f9fbe7;
            color: #2e7d32;
        }

        input[type="email"]::placeholder,
        input[type="password"]::placeholder {
            color: #a5d6a7;
        }

        button {
            background-color: #4caf50;
            color: white;
            font-size: 1rem;
            padding: 10px 25px;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #388e3c;
        }

        .error {
            color: #d32f2f;
            font-size: 0.95rem;
            margin-bottom: 15px;
        }

        .link {
            color: #2e7d32;
            margin-top: 15px;
            display: block;
            text-decoration: none;
            font-size: 0.95rem;
        }

        .link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

    <div class="login-box">
        <h2>Login</h2>

        <c:if test="${not empty error}">
            <p class="error">${error}</p>
        </c:if>

        <form action="/login" method="post">
            <label for="email">Email:</label>
            <input type="email" name="email" placeholder="Enter your email" required>

            <label for="password">Password:</label>
            <input type="password" name="password" placeholder="Enter your password" required>

            <button type="submit">Click to Login</button>
        </form>

        <a class="link" href="/register">Don't have an account? Register</a>
    </div>

</body>
</html>
