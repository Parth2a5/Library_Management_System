<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Issued Books - Library Management</title>
    <style>
        /* Reset & basic styling */
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background-color: #f4f6f9; min-height: 100vh; display: flex; justify-content: center; align-items: flex-start; padding-top: 50px; }

        /* Card container */
        .card {
            background-color: #fff;
            width: 95%;
            max-width: 1000px;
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

        /* Table styling */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            animation: tableFade 1s ease-in-out;
        }

        @keyframes tableFade {
            0% { opacity: 0; }
            100% { opacity: 1; }
        }

        th, td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #ddd;
            transition: background 0.3s, transform 0.2s;
        }

        th {
            background-color: #007BFF;
            color: #fff;
        }

        tr:nth-child(even) { background-color: #f9f9f9; }
        tr:hover { background-color: #e9f0ff; transform: scale(1.01); }

        /* Buttons / Links */
        .btn {
            display: inline-block;
            padding: 8px 18px;
            margin: 5px;
            text-decoration: none;
            color: #fff;
            border-radius: 6px;
            font-weight: 500;
            transition: background 0.3s, transform 0.2s;
        }

        .btn:hover { transform: scale(1.05); }

        .btn.add { background-color: #007BFF; }
        .btn.add:hover { background-color: #0056b3; }

        .btn.view { background-color: #17a2b8; }
        .btn.view:hover { background-color: #117a8b; }

        .btn.return { background-color: #28a745; }
        .btn.return:hover { background-color: #1e7e34; }

        .error-message {
            text-align: center;
            color: #721c24;
            background-color: #f8d7da;
            padding: 10px;
            border-radius: 5px;
            margin-top: 15px;
        }

        /* Footer links */
        .links { text-align: center; margin-top: 20px; }
    </style>
</head>
<body>
<div class="card">
    <h2>Issued Books</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Book Title</th>
            <th>Issued To</th>
            <th>Issue Date</th>
            <th>Return Date</th>
            <th>Action</th>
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
                ResultSet rs = stmt.executeQuery(
                        "SELECT i.id, b.title, i.issued_to, i.issue_date, i.return_date " +
                                "FROM issue_books i JOIN books b ON i.book_id = b.id"
                );

                while(rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("issued_to") %></td>
            <td><%= rs.getDate("issue_date") %></td>
            <td><%= rs.getDate("return_date") != null ? rs.getDate("return_date") : "-" %></td>
            <td>
                <%
                    if(rs.getDate("return_date") == null) {
                %>
                <a href="returnBook.jsp?id=<%= rs.getInt("id") %>" class="btn return">Return</a>
                <%
                    }
                %>
            </td>
        </tr>
        <%
            }
            conn.close();
        } catch(Exception e) {
        %>
        <tr>
            <td colspan="6" class="error-message">Error: <%= e.getMessage() %></td>
        </tr>
        <%
            }
        %>
    </table>

    <div class="links">
        <a href="addBook.jsp" class="btn add">Add Book</a>
        <a href="viewBooks.jsp" class="btn view">View Books</a>
    </div>
</div>
</body>
</html>
