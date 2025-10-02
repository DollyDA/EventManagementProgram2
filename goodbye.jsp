<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Goodbye</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            background: linear-gradient(to bottom right, #e8f5e9, #c8e6c9);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .goodbye-container {
            background-color: #ffffff;
            padding: 50px 60px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
            text-align: center;
            animation: fadeIn 1s ease;
        }

        h2 {
            color: #14532d;
            font-size: 26px;
            margin-bottom: 10px;
        }

        p {
            color: #444;
            font-size: 15px;
            margin-bottom: 30px;
        }

        .btn {
            margin: 10px;
            padding: 10px 25px;
            background-color: #4caf50;
            color: white;
            border: none;
            text-decoration: none;
            font-size: 15px;
            border-radius: 8px;
            transition: background-color 0.3s ease;
        }

        .btn:hover {
            background-color: #2e7d32;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>
<body>
    <div class="goodbye-container">
        <h2>Thank you for visiting</h2>
        <p>We hope to see you again soon.</p>

        <a href="login" class="btn">Login Again</a>
        <a href="register" class="btn">Register</a>
    </div>
</body>
</html>
