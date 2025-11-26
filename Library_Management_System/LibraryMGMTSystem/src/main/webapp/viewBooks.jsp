<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Books - Library Management</title>
    <style>
        /* Reset & basic styling */
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background-color: #f4f6f9; display: flex; justify-content: center; align-items: flex-start; min-height: 100vh; padding-top: 50px; }

        /* Card container */
        .card {
            background-color: #fff;
            width: 90%;
            max-width: 900px;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.2);
        }

        h2 { text-align: center; margin-bottom: 25px; color: #333; }

        /* Table styling */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th { background-color: #007BFF; color: #fff; }
        tr:nth-child(even) { background-color: #f9f9f9; }
        tr:hover { background-color: #f1f1f1; }

        /* Buttons / Links */
        .btn {
            display: inline-block;
            padding: 8px 15px;
            margin: 0 3px;
            text-decoration: none;
            color: #fff;
            border-radius: 5px;
            font-weight: 500;
            transition: background 0.3s;
        }
        .btn.add { background-color: #007BFF; }
        .btn.add:hover { background-color: #0056b3; }
        .btn.issue { background-color: #28a745; }
        .btn.issue:hover { background-color: #1e7e34; }
        .btn.delete { background-color: #dc3545; }
        .btn.delete:hover { background-color: #a71d2a; }

        .footer {
            margin-top: 20px;
            text-align: center;
            color: #555;
            font-size: 14px;
        }

        .error-message {
            text-align: center;
            color: #721c24;
            background-color: #f8d7da;
            padding: 10px;
            border-radius: 5px;
            margin-top: 15px;
        }
    </style>
</head>
<body>
<div class="card">
    <h2>Books in Library</h2>

    <div style="text-align:center; margin-bottom: 15px;">
        <a href="addBook.jsp" class="btn add">Add New Book</a>
        <a href="issueBook.jsp" class="btn issue">Issue Book</a>
        <a href="viewIssued.jsp" class="btn issue">View Issued Books</a>
    </div>

    <table>
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Author</th>
            <th>Quantity</th>
            <th>Actions</th>
        </tr>

        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/librarydb?allowPublicKeyRetrieval=true&useSSL=false&serverTimezone=UTC",
                        "root",
                        "yourpassword"
                );

                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM books");

                while(rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("author") %></td>
            <td><%= rs.getInt("quantity") %></td>
            <td>
                <a href="issueBook.jsp?book_id=<%= rs.getInt("id") %>" class="btn issue">Issue</a>
                <a href="deleteBook.jsp?id=<%= rs.getInt("id") %>" class="btn delete">Delete</a>
            </td>
        </tr>
        <%
            }
            conn.close();
        } catch(Exception e) {
        %>
        <tr>
            <td colspan="5" class="error-message">Error: <%= e.getMessage() %></td>
        </tr>
        <%
            }
        %>
    </table>

    <div class="footer">
        &copy; 2025 Library Management System
    </div>
</div>
</body>
</html>
