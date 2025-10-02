<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Profile</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to bottom right, #e6f4ea, #d0f0c0);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .profile-container {
            background-color: #ffffff;
            padding: 40px 35px;
            border-radius: 16px;
            box-shadow: 0 12px 25px rgba(0, 128, 0, 0.15);
            width: 420px;
            text-align: center;
            animation: fadeIn 1s ease;
        }

        h2 {
            color: #2e7d32;
            font-size: 28px;
            margin-bottom: 25px;
        }

        p {
            font-size: 16px;
            color: #2f4f2f;
            margin: 10px 0;
        }

        strong {
            color: #1b5e20;
        }

        .btn {
            text-decoration: none;
            background-color: #81c784;
            color: white;
            padding: 10px 22px;
            border-radius: 8px;
            font-size: 14px;
            display: inline-block;
            margin: 10px 8px;
            transition: background-color 0.3s ease, transform 0.2s ease;
        }

        .btn:hover {
            background-color: #4caf50;
            transform: scale(1.05);
        }

        .photo-box {
            margin-bottom: 20px;
        }

        .photo-box img {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            border: 4px solid #c8e6c9;
            object-fit: cover;
        }

        .upload-form {
            margin-top: 10px;
        }

        .upload-form input[type="file"] {
            margin-top: 8px;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @media (max-width: 500px) {
            .profile-container {
                width: 90%;
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>

<div class="profile-container">
    <h2>🌿 My Profile</h2>

    <div class="photo-box">
        <c:choose>
            <c:when test="${not empty user.photoPath}">
                <img src="${pageContext.request.contextPath}/uploads/${user.photoPath}" alt="Profile Photo"/>
            </c:when>
            <c:otherwise>
                <img src="${pageContext.request.contextPath}/resources/images/default-profile.png" alt="Default Photo"/>
            </c:otherwise>
        </c:choose>

        <!-- Upload photo form -->
        <form method="post" action="${pageContext.request.contextPath}/uploadPhoto" enctype="multipart/form-data" class="upload-form">
            <input type="file" name="file" accept="image/*" required />
            <br/>
            <button type="submit" class="btn">📤 Upload New Photo</button>
        </form>
    </div>

    <p><strong>Username:</strong> ${user.username}</p>
    <p><strong>Email:</strong> ${user.email}</p>

    <a href="/dashboard" class="btn">⬅ Dashboard</a>
    <a href="/edit-profile" class="btn">✏️ Edit Profile</a>
    <a href="/logout" class="btn">🚪 Logout</a>
</div>

</body>
</html>
