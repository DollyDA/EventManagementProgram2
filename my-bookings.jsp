<html><body>
<h2>My Bookings</h2>
<c:forEach var="b" items="${bookings}">
    <p>${b.event.name} on ${b.bookingDate}</p>
</c:forEach>
</body></html>
