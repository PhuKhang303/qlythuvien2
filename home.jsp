<%@ page contentType="text/html; charset=utf-8" language="java" import="java.sql.*" errorPage="" %>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/qltv", "root", "");
request.setCharacterEncoding("utf-8");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Untitled Document</title>
</head>

<body>
<%
    // Lấy username từ session
    Integer id = (Integer) session.getAttribute("id");

    if (id != null) {
        String sql = "SELECT * FROM nguoidung WHERE id = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            out.print("<h3>Thông tin cá nhân</h3>");
            out.print("Tên: " + rs.getString("username") + "<br>");
            out.print("Email: " + rs.getString("email") + "<br>");
            out.print("Vai trò: " + rs.getString("vaitro") + "<hr>");
            
        }
    }
%>
</body>
</html>
