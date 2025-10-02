<html><body>
<h2>Available Events</h2>
<c:forEach var="event" items="${events}">
    <p>
        ${event.name} - ${event.date} at ${event.location}
        <a href="/book/${event.id}">Book</a>
    </p>
</c:forEach>
</body></html>
