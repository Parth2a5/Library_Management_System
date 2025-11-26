<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">

    <title>Issue Book - Library Management</title>
    <style>
        /* Reset & basic styling */
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background-color: #f4f6f9; min-height: 100vh; display: flex; justify-content: center; align-items: center; padding: 50px 20px; }

        /* Card container */
        .card {
            background-color: #fff;
            width: 400px;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.2);
            animation: fadeIn 1s ease-in-out;
        }

        @keyframes fadeIn {
            0% { opacity: 0; transform: translateY(-20px); }
            100% { opacity: 1; transform: translateY(0); }
        }

        h2 { text-align: center; margin-bottom: 25px; color: #333; }

        /* Form styling */
        form input[type="number"], form input[type="text"] {
            width: 100%;
            padding: 10px;
            margin: 10px 0 20px 0;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 15px;
            transition: border 0.3s, box-shadow 0.3s;
        }
        form input[type="number"]:focus, form input[type="text"]:focus {
            border-color: #007BFF;
            box-shadow: 0 0 5px rgba(0,123,255,0.5);
            outline: none;
        }

        form input[type="submit"] {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 6px;
            background-color: #28a745;
            color: white;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            transition: background 0.3s, transform 0.2s;
        }
        form input[type="submit"]:hover {
            background-color: #1e7e34;
            transform: scale(1.03);
        }

        /* Messages */
        .message {
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 15px;
            text-align: center;
            font-weight: 500;
        }
        .success { background-color: #d4edda; color: #155724; }
        .error { background-color: #f8d7da; color: #721c24; }

        /* Links */
        .links { text-align: center; margin-top: 20px; }
        .links .btn {
            display: inline-block;
            padding: 10px 20px;
            margin: 5px;
            text-decoration: none;
            color: #fff;
            border-radius: 6px;
            font-weight: 500;
            transition: background 0.3s, transform 0.2s;
        }
        .btn:hover { transform: scale(1.05); }
        .btn.view { background-color: #007BFF; }
        .btn.view:hover { background-color: #0056b3; }
        .btn.issued { background-color: #17a2b8; }
        .btn.issued:hover { background-color: #117a8b; }
    </style>
</head>
<body>
<div class="card">
    <h2>Issue Book</h2>

    <%
        String message = "";
        String messageClass = "";
        if(request.getMethod().equalsIgnoreCase("POST")) {
            int bookId = Integer.parseInt(request.getParameter("book_id"));
            String issuedTo = request.getParameter("issued_to");
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/librarydb?allowPublicKeyRetrieval=true&useSSL=false&serverTimezone=UTC",
                        "root",
                        "yourpassword"
                );

                // Check quantity
                PreparedStatement check = conn.prepareStatement("SELECT quantity FROM books WHERE id=?");
                check.setInt(1, bookId);
                ResultSet rs = check.executeQuery();

                if(rs.next() && rs.getInt("quantity") > 0) {
                    // Insert into issue_books
                    PreparedStatement ps = conn.prepareStatement(
                            "INSERT INTO issue_books(book_id, issued_to, issue_date) VALUES(?,?,CURDATE())"
                    );
                    ps.setInt(1, bookId);
                    ps.setString(2, issuedTo);
                    ps.executeUpdate();

                    // Update book quantity
                    PreparedStatement update = conn.prepareStatement(
                            "UPDATE books SET quantity = quantity - 1 WHERE id=?"
                    );
                    update.setInt(1, bookId);
                    update.executeUpdate();

                    message = "Book issued successfully!";
                    messageClass = "success";
                } else {
                    message = "Book is out of stock!";
                    messageClass = "error";
                }
                conn.close();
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
        <input type="number" name="book_id" placeholder="Enter Book ID" required>
        <input type="text" name="issued_to" placeholder="Borrower's Name" required>
        <input type="submit" value="Issue Book">
    </form>

    <div class="links">
        <a href="viewBooks.jsp" class="btn view">View Books</a>
        <a href="viewIssued.jsp" class="btn issued">View Issued Books</a>
    </div>
</div>
</body>
</html>
