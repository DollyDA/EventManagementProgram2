<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Create New Event</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(-45deg, #a8e6cf, #dcedc1, #aed581, #81c784);
            background-size: 400% 400%;
            animation: gradientMove 12s ease infinite;
        }

        @keyframes gradientMove {
            0% {background-position: 0% 50%;}
            50% {background-position: 100% 50%;}
            100% {background-position: 0% 50%;}
        }

        .form-container {
            background-color: rgba(255, 255, 255, 0.95);
            padding: 40px 50px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            width: 450px;
            animation: fadeIn 0.8s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h2 {
            text-align: center;
            color: #2e7d32;
            margin-bottom: 30px;
        }

        label {
            font-weight: bold;
            color: #4e4e4e;
            display: block;
            margin-bottom: 6px;
        }

        input[type="text"],
        input[type="date"],
        input[type="time"] {
            width: 100%;
            padding: 10px 12px;
            margin-bottom: 20px;
            border-radius: 8px;
            border: 1px solid #c8e6c9;
            background-color: #f9fff9;
            font-size: 15px;
            transition: all 0.3s ease;
        }

        input:focus {
            outline: none;
            border-color: #81c784;
            box-shadow: 0 0 6px rgba(129, 199, 132, 0.5);
        }

        input[type="submit"] {
            background-color: #43a047;
            color: white;
            padding: 12px;
            font-size: 16px;
            border: none;
            border-radius: 10px;
            width: 100%;
            cursor: pointer;
            transition: background-color 0.3s ease, transform 0.2s ease;
        }

        input[type="submit"]:hover {
            background-color: #2e7d32;
            transform: translateY(-2px);
            box-shadow: 0 6px 14px rgba(0, 0, 0, 0.1);
        }

        .btn-secondary {
            display: inline-block;
            margin-top: 15px;
            text-align: center;
            background-color: #c8e6c9;
            padding: 10px 20px;
            border-radius: 8px;
            text-decoration: none;
            color: #2e7d32;
            font-weight: 500;
            transition: background 0.3s ease, transform 0.2s ease;
        }

        .btn-secondary:hover {
            background-color: #a5d6a7;
            transform: scale(1.03);
        }

        .message {
            margin-bottom: 20px;
            padding: 10px;
            background-color: #f1f8e9;
            color: #2e7d32;
            border: 1px solid #c5e1a5;
            border-radius: 6px;
            font-size: 14px;
        }
    </style>
</head>
<body>

<div class="form-container">
    <h2>Create New Event</h2>

    <c:if test="${not empty error}">
        <div class="message" style="background-color: #ffebee; color: #c62828; border-color: #ef9a9a;">
            ${error}
        </div>
    </c:if>

    <c:if test="${not empty message}">
        <div class="message">
            ${message}
        </div>
    </c:if>

    <form action="/create-event" method="post">
        <label for="title">Event Title:</label>
        <input type="text" name="title" id="title" required>

        <label for="date">Date:</label>
        <input type="date" name="date" id="date" required>

        <label for="time">Time:</label>
        <input type="time" name="time" id="time" required>

        <label for="location">Location:</label>
        <input type="text" name="location" id="location" required>

        <input type="submit" value="Create Event">
    </form>

    <div style="text-align:center;">
        <a href="/dashboard" class="btn-secondary">⬅ Back to Dashboard</a>
    </div>
</div>

</body>
</html>
