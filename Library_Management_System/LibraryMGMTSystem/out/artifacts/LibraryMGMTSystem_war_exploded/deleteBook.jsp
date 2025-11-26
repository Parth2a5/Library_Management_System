<%@ page import="java.sql.*" %>
<%
    String id = request.getParameter("id");
    if(id != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/librarydb?allowPublicKeyRetrieval=true&useSSL=false&serverTimezone=UTC",
                    "root",
                    "yourpassword"
            );
            PreparedStatement ps = conn.prepareStatement("DELETE FROM books WHERE id=?");
            ps.setInt(1, Integer.parseInt(id));
            ps.executeUpdate();
            conn.close();
            response.sendRedirect("viewBooks.jsp");
        } catch(Exception e) {
            System.out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
    } else {
        System.out.println("<p style='color:red;'>No book ID provided.</p>");
    }
%>
