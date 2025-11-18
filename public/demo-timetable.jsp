<jsp:include page="includes/header.jsp" />

<h2>Book a Care Service</h2>

<form action="processBooking.jsp" method="post">
    <table border="1" cellpadding="10">
        <tr>
            <th>Select</th>
            <th>Day</th>
            <th>Available Slots</th>
        </tr>

        <%
            String[] days = {"Monday","Tuesday","Wednesday","Thursday","Friday","Saturday","Sunday"};
            for (String d : days) {
        %>
        <tr>
            <td><input type="radio" name="day" value="<%= d %>" required></td>
            <td><%= d %></td>
            <td>9AM – 12PM, 2PM – 5PM</td>
        </tr>
        <% } %>
    </table>

    <br>
    <label>Special requests:</label><br>
    <textarea name="note" rows="3" cols="40"></textarea>

    <br><br>
    <button type="submit">Confirm Booking</button>
</form>

<jsp:include page="includes/footer.jsp" />
