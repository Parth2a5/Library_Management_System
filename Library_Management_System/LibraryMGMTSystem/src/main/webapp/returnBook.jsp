<%@ page import="java.sql.*" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/librarydb?allowPublicKeyRetrieval=true&useSSL=false&serverTimezone=UTC",
                "root",
                "yourpassword"
        );

        // Get book_id
        PreparedStatement ps1 = conn.prepareStatement("SELECT book_id FROM issue_books WHERE id=?");
        ps1.setInt(1, id);
        ResultSet rs = ps1.executeQuery();
        if(rs.next()) {
            int bookId = rs.getInt("book_id");

            // Update return_date
            PreparedStatement ps2 = conn.prepareStatement("UPDATE issue_books SET return_date=CURDATE() WHERE id=?");
            ps2.setInt(1, id);
            ps2.executeUpdate();

            // Increment book quantity
            PreparedStatement ps3 = conn.prepareStatement("UPDATE books SET quantity = quantity + 1 WHERE id=?");
            ps3.setInt(1, bookId);
            ps3.executeUpdate();
        }
        conn.close();
    } catch(Exception e) {
        System.out.println("Error: " + e.getMessage());
    }
    response.sendRedirect("viewIssued.jsp");
%>
