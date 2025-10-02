<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Upload Profile Photo</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #e0f2f1, #a5d6a7);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .upload-container {
            background-color: #fff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
            width: 400px;
            text-align: center;
        }

        h2 {
            color: #2e7d32;
            margin-bottom: 20px;
        }

        input[type="file"] {
            margin: 20px 0;
            padding: 10px;
        }

        .btn {
            background-color: #4caf50;
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
            transition: 0.3s ease;
        }

        .btn:hover {
            background-color: #388e3c;
        }

        .message {
            margin-top: 20px;
            font-size: 14px;
            color: green;
        }

        .error {
            margin-top: 20px;
            font-size: 14px;
            color: red;
        }
    </style>
</head>
<body>

<div class="upload-container">
    <h2>📤 Upload Your Profile Photo</h2>

<form action="${pageContext.request.contextPath}/uploadPhoto" method="post" enctype="multipart/form-data">
    <input type="file" name="photo" required />
    <button type="submit">Upload</button>
</form>

   
        <input type="file" name="photo" accept="image/*" required /><br>
        <button class="btn" type="submit">Upload Photo</button>
    </form>

    <c:if test="${not empty message}">
        <p class="message">${message}</p>
    </c:if>

    <c:if test="${not empty error}">
        <p class="error">${error}</p>
    </c:if>

    <br>
    <a href="/my-profile" class="btn">Back to Profile</a>
</div>

</body>
</html>
