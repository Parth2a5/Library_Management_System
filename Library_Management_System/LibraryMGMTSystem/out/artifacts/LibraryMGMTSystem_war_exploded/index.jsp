<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Library Home</title>
    <style>
        /* Reset & basic styling */
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background-color: #f4f6f9; display: flex; justify-content: center; align-items: center; min-height: 100vh; }

        /* Card container */
        .card {
            background-color: #fff;
            width: 400px;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.2);
            text-align: center;
        }

        h2 {
            color: #333;
            margin-bottom: 30px;
            font-size: 28px;
        }

        /* Buttons / Links */
        .btn {
            display: block;
            width: 80%;
            margin: 15px auto;
            padding: 12px 0;
            text-decoration: none;
            background-color: #007BFF;
            color: #fff;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 500;
            transition: background 0.3s;
        }

        .btn:hover {
            background-color: #0056b3;
        }

        .footer {
            margin-top: 20px;
            font-size: 14px;
            color: #555;
        }
    </style>
</head>
<body>

<div class="card">
    <h2>Welcome to the Library</h2>
    <a href="addBook.jsp" class="btn">Add Book</a>
    <a href="viewBooks.jsp" class="btn">View Books</a>

    <div class="footer">
        &copy; 2025 Library Management System
    </div>
</div>

</body>
</html>
