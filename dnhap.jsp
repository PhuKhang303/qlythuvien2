<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*" errorPage="" %>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/qltv", "root", "");
request.setCharacterEncoding("utf-8");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Untitled Document</title>
</head>

<body>
<%
if(request.getParameter("Submit")!=null){
 String email = request.getParameter("email");
 String pass = request.getParameter("pw");
 
 String sql = "Select * from nguoidung where email = ? and password = ?";
 PreparedStatement ps = conn.prepareStatement(sql);
   ps.setString(1,email);
   ps.setString(2,pass);
   
   ResultSet rs = ps.executeQuery();
   if(rs.next()){
    session.setAttribute("user",rs.getString("username"));
	session.setAttribute("role", rs.getString("vaitro"));
	session.setAttribute("id",rs.getInt("id"));
	
	out.print("<script>alert('Chào " + session.getAttribute("user") + "'); location.href='home.jsp';</script>");
   }
   rs.close();
   ps.close();
   conn.close();
}
%>
<form id="form1" name="form1" method="post" action="">
  <table width="291" border="1" align="center">
    <tr>
      <td colspan="2" bgcolor="#FF66FF"><div align="center">&#272;&#258;NG NH&#7852;P</div></td>
    </tr>
    <tr>
      <td width="110">Email</td>
      <td width="165"><label>
        <input name="email" type="text" id="email" />
      </label></td>
    </tr>
    <tr>
      <td>M&#7853;t kh&#7849;u</td>
      <td><input name="pw" type="text" id="pw" /></td>
    </tr>
    <tr>
      <td colspan="2" bgcolor="#FF66FF"><label>
        <div align="center">
          <input type="submit" name="Submit" value="&#272;&#259;ng nh&#7853;p" />
          <input type="submit" name="Submit2" value="&#272;&#259;ng k&yacute;" />
          </div>
      </label>        <div align="center"></div></td>
    </tr>
  </table>
</form>
</body>
</html>
