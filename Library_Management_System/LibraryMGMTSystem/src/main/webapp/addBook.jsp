<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Book - Library Management</title>
    <style>
        /* Reset & basic styling */
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background-color: #f4f6f9; display: flex; justify-content: center; align-items: center; min-height: 100vh; }

        /* Card container */
        .card {
            background-color: #fff;
            width: 400px;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        }

        h2 { text-align: center; margin-bottom: 25px; color: #333; }

        /* Form styling */
        form input[type="text"], form input[type="number"] {
            width: 100%;
            padding: 10px;
            margin: 10px 0 20px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 15px;
        }

        form input[type="submit"] {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 5px;
            background-color: #007BFF;
            color: white;
            font-size: 16px;
            cursor: pointer;
            transition: background 0.3s;
        }

        form input[type="submit"]:hover { background-color: #0056b3; }

        /* Buttons / Links */
        .links {
            margin-top: 20px;
            text-align: center;
        }
        .links a {
            display: inline-block;
            padding: 10px 18px;
            margin: 5px;
            color: white;
            background-color: #007BFF;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 500;
            transition: background 0.3s;
        }
        .links a:hover { background-color: #0056b3; }

        .links a.delete { background-color: #dc3545; }
        .links a.delete:hover { background-color: #a71d2a; }

        /* Messages */
        .message {
            padding: 12px;
            border-radius: 5px;
            margin-bottom: 15px;
            text-align: center;
            font-weight: 500;
        }
        .success { background-color: #d4edda; color: #155724; }
        .error { background-color: #f8d7da; color: #721c24; }
    </style>
</head>
<body>
<div class="card">
    <h2>Add Book</h2>

    <%
        String message = "";
        String messageClass = "";
        if(request.getMethod().equalsIgnoreCase("POST")) {
            String title = request.getParameter("title");
            String author = request.getParameter("author");
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/librarydb?allowPublicKeyRetrieval=true&useSSL=false&serverTimezone=UTC",
                        "root",
                        "yourpassword"
                );
                PreparedStatement ps = conn.prepareStatement(
                        "INSERT INTO books(title, author, quantity) VALUES(?,?,?)"
                );
                ps.setString(1, title);
                ps.setString(2, author);
                ps.setInt(3, quantity);
                ps.executeUpdate();
                conn.close();
                message = "Book added successfully!";
                messageClass = "success";
            } catch(Exception e) {
                message = "Error: " + e.getMessage();
                messageClass = "error";
            }
        }
        if(!message.isEmpty()) {
    %>
    <div class="message <%= messageClass %>"><%= message %></div>
    <% } %>

    <form method="post">
        <input type="text" name="title" placeholder="Book Title" required>
        <input type="text" name="author" placeholder="Author Name" required>
        <input type="number" name="quantity" placeholder="Quantity" required>
        <input type="submit" value="Add Book">
    </form>

    <div class="links">
        <a href="viewBooks.jsp">View All Books</a>
        <a href="issueBook.jsp">Issue Book</a>
        <a href="viewIssued.jsp">View Issued Books</a>
        <a href="deleteBook.jsp" class="delete">Delete Book</a>
    </div>
</div>
</body>
</html>
