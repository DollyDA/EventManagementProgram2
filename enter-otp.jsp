<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Enter OTP</title>
</head>
<body>
    <h2>OTP Verification</h2>
    <form method="post" action="/verify-otp">
        <label for="otp">Enter OTP:</label>
        <input type="text" name="otp" id="otp" required />
        <button type="submit">Verify</button>
    </form>

    <c:if test="${not empty error}">
        <p style="color:red">${error}</p>
    </c:if>
</body>
</html>
