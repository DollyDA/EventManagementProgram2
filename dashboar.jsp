<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <style>
        :root {
            --pink: #ec407a;
            --dark-pink: #b71c5c;
            --hover-pink: #d81b60;
            --light-bg: #fce4ec;
            --night-bg: #121212;
            --night-container: #1e1e1e;
            --night-text: #e0e0e0;
            --night-accent: #f48fb1;
            .
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            height: 100vh;
            background: linear-gradient(to bottom right, #ffffff, var(--light-bg));
            display: flex;
            justify-content: center;
            align-items: center;
            transition: background 0.5s ease, color 0.5s ease;
        }

        body.night-mode {
            background: var(--night-bg);
            color: var(--night-text);
        }

        .dashboard-container {
            width: 450px;
            padding: 40px 35px;
            border-radius: 20px;
            background-color: white;
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
            text-align: center;
            animation: twistIn 1s ease-in-out;
            transition: all 0.5s ease;
        }

        body.night-mode .dashboard-container {
            background-color: var(--night-container);
            color: var(--night-text);
            box-shadow: 0 15px 40px rgba(255, 255, 255, 0.05);
        }

        h2 {
            font-size: 28px;
            color: var(--dark-pink);
            margin-bottom: 12px;
        }

        body.night-mode h2 {
            color: var(--night-accent);
        }

        p {
            font-size: 14px;
            margin-bottom: 25px;
            color: #555;
        }

        body.night-mode p {
            color: #ccc;
        }

        ul {
            list-style: none;
            margin: 20px 0;
        }

        li {
            margin: 16px 0;
        }

        a {
            display: inline-block;
            padding: 12px 25px;
            font-size: 15px;
            background-color: var(--pink);
            color: white;
            border-radius: 10px;
            text-decoration: none;
            transition: transform 0.3s ease, background-color 0.3s;
        }

        a:hover {
            background-color: var(--hover-pink);
            transform: translateY(-2px) scale(1.05);
        }

        body.night-mode a {
            background-color: var(--night-accent);
        }

        body.night-mode a:hover {
            background-color: var(--hover-pink);
        }

        .logout-link {
            margin-top: 10px;
            background-color: #e57373;
        }

        .logout-link:hover {
            background-color: #c62828;
        }

        body.night-mode .logout-link {
            background-color: #f48fb1;
        }

        body.night-mode .logout-link:hover {
            background-color: #ad1457;
        }

        .toggle-container {
            text-align: right;
            margin-bottom: 20px;
        }

        .toggle-label {
            font-weight: bold;
            color: var(--dark-pink);
            margin-right: 10px;
            cursor: pointer;
            transition: color 0.5s ease;
        }

        body.night-mode .toggle-label {
            color: var(--night-accent);
        }

        .toggle-switch {
            position: relative;
            display: inline-block;
            width: 50px;
            height: 24px;
        }

        .toggle-switch input {
            opacity: 0;
            width: 0;
            height: 0;
        }

        .slider {
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background-color: #ccc;
            border-radius: 34px;
            transition: 0.4s;
        }

        .slider:before {
            content: "";
            position: absolute;
            height: 18px;
            width: 18px;
            left: 3px;
            bottom: 3px;
            background-color: white;
            border-radius: 50%;
            transition: 0.4s;
        }

        input:checked + .slider {
            background-color: var(--pink);
        }

        input:checked + .slider:before {
            transform: translateX(26px);
        }

        .profile-img {
            width: 90px;
            height: 90px;
            object-fit: cover;
            border-radius: 50%;
            border: 3px solid var(--pink);
            margin-bottom: 15px;
            animation: popIn 1s ease-in-out;
        }

        @keyframes popIn {
            0% { opacity: 0; transform: scale(0.5); }
            100% { opacity: 1; transform: scale(1); }
        }

        @keyframes twistIn {
            0% {
                transform: rotateY(90deg) scale(0.8);
                opacity: 0;
            }
            100% {
                transform: rotateY(0) scale(1);
                opacity: 1;
            }
        }
    </style>
</head>
<body>

    <div class="dashboard-container">

        <div class="toggle-container">
            <label class="toggle-label" for="nightModeToggle">🌙 Night Mode</label>
            <label class="toggle-switch">
                <input type="checkbox" id="nightModeToggle" />
                <span class="slider"></span>
            </label>
        </div>

        <!-- Profile Image -->
        <img src="/uploads/${sessionScope.loggedInUser.photo}" class="profile-img" alt="User Profile" />

        <h2>Hello, ${sessionScope.loggedInUser.name}</h2>
        <p>Logged in as: ${sessionScope.loggedInUser.email}</p>

        <ul>
            <li><a href="/create-event">🎉 Create New Event</a></li>
            <li><a href="/view-events">📋 View All Events</a></li>
            <li><a href="/my-profile">👤 My Profile</a></li>
        </ul>

        <a href="/logout" class="logout-link">🚪 Logout</a>
    </div>

    <script>
        const toggle = document.getElementById('nightModeToggle');
        const body = document.body;

        // Load saved mode from localStorage
        if (localStorage.getItem('nightMode') === 'enabled') {
            body.classList.add('night-mode');
            toggle.checked = true;
        }

        toggle.addEventListener('change', () => {
            if (toggle.checked) {
                body.classList.add('night-mode');
                localStorage.setItem('nightMode', 'enabled');
            } else {
                body.classList.remove('night-mode');
                localStorage.setItem('nightMode', 'disabled');
            }
        });
    </script>

</body>
</html>
