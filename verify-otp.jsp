<form method="POST" action="/verify-otp">
    <label>Enter OTP:</label>
    <input type="text" name="enteredOtp" required />
    <button type="submit">Verify OTP</button>
</form>

<c:if test="${not empty error}">
    <p style="color:red;">${error}</p>
</c:if>
