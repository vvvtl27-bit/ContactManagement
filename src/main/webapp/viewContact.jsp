<%@ page import="java.util.*,com.wipro.contact.Contact" %>
 
<!DOCTYPE html>
<html>
<head>
    <title>View Contacts</title>
 
    <!-- FIXED Bootstrap link -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>
 
<body class="container mt-5">
 
    <h2 class="mb-4">Contact List</h2>
 
    <table class="table table-striped table-bordered">
 
        <thead class="table-dark">
            <tr>
                <th>Name</th>
                <th>Email</th>
                <th>Phone</th>
            </tr>
        </thead>
 
        <tbody>
 
        <%
            List<Contact> list =
                (List<Contact>) request.getAttribute("contacts");
 
            if (list != null) {
                for (Contact c : list) {
        %>
 
            <tr>
                <td><%= c.getName() %></td>
                <td><%= c.getEmail() %></td>
                <td><%= c.getPhone() %></td>
            </tr>
 
        <%
                }
            }
        %>
 
        </tbody>
 
    </table>
 
    <a href="index.jsp" class="btn btn-secondary">Back</a>
 
</body>
</html>