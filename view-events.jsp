<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>All Events</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to bottom right, #ffffff, #fce4ec);
        }

        .container {
            max-width: 900px;
            margin: 60px auto;
            background-color: #ffffff;
            border-radius: 12px;
            padding: 40px;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
            animation: fadeIn 1s ease;
        }

        h2 {
            text-align: center;
            color: #b71c5c;
            margin-bottom: 30px;
        }

        table {
            border-collapse: collapse;
            width: 100%;
            margin-top: 20px;
            background-color: #fff;
        }

        th, td {
            border: 1px solid #f8bbd0;
            padding: 12px 15px;
            text-align: left;
            font-size: 15px;
        }

        th {
            background-color: #fce4ec;
            color: #333;
            font-weight: 600;
        }

        tr:nth-child(even) {
            background-color: #fff7f9;
        }

        a {
            display: inline-block;
            margin-top: 30px;
            text-decoration: none;
            background-color: #ec407a;
            color: white;
            padding: 10px 20px;
            border-radius: 8px;
            font-size: 14px;
            transition: background-color 0.3s ease;
        }

        a:hover {
            background-color: #d81b60;
        }

        p {
            text-align: center;
            color: #777;
            margin-top: 40px;
            font-size: 16px;
        }

        @keyframes fadeIn {
            0% {
                opacity: 0;
                transform: translateY(20px);
            }
            100% {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>
<body>
<div class="container">
    <h2>List of Events</h2>

    <c:if test="${empty events}">
        <p>No events to display yet.</p>
    </c:if>

    <c:if test="${not empty events}">
        <table>
            <tr>
                <th>Title</th>
                <th>Date</th>
                <th>Time</th>
                <th>Location</th>
            </tr>
            <c:forEach var="event" items="${events}">
                <tr>
                    <td>${event.title}</td>
                    <td>${event.date}</td>
                    <td>${event.time}</td>
                    <td>${event.location}</td>
                </tr>
            </c:forEach>
        </table>
    </c:if>

    <a href="/dashboard">Back to Dashboard</a>
</div>
</body>
</html>
