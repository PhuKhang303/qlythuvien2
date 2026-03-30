<%@ page contentType="text/html; charset=utf-8" language="java" import="java.sql.*" errorPage="" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Untitled Document</title>
</head>
<%
    // Lấy ra dưới dạng Object rồi chuyển thành String cho chắc
    Object objId = session.getAttribute("id");
    
    if (objId != null) {
        // Chuyển từ Object/String sang số nguyên int
        int id = Integer.parseInt(objId.toString());

        // Câu lệnh SQL lấy sách đang mượn dựa trên id_nguoimuon (là số)
        String sql = "SELECT s.tensach, m.ngaymuon " +
                     "FROM sach s " +
                     "JOIN muontra m ON s.id_sach = m.id_sach " +
                     "WHERE m.id_nguoimuon = ?";
        
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, id); // Truyền vào số nguyên
        
        ResultSet rs = ps.executeQuery();
        
        out.print("<h3>Danh sách sách bạn đang mượn:</h3>");
        while(rs.next()) {
            out.print("- " + rs.getString("tensach") + "<br>");
        }
    } else {
        out.print("Vui lòng đăng nhập!");
    }
%>
<body>
</body>
</html>
