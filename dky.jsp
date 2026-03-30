<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*" errorPage="" %>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/qltv", "root", "");request.setCharacterEncoding("utf-8");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Untitled Document</title>
</head>
<body>
<%
if(request.getParameter("Submit")!= null){
    String name = request.getParameter("fullname");
	String email = request.getParameter("email");
	String pw = request.getParameter("pw");
	String pw2 = request.getParameter("pw2");

String sql = "insert into nguoidung (username,password,email,vaitro) values (?,?,?,'Member')";
PreparedStatement ps = conn.prepareStatement(sql);

ps.setString(1,name);
ps.setString(2,pw);
ps.setString(3,email);

ps.executeUpdate();

ps.close();
conn.close();
out.println("<script>alert('Ðang ký thành công')</script>");
}
%>
<form id="form1" name="form1" method="post" action="">
  <table width="305" border="1" align="center">
    <tr>
      <td colspan="2" bgcolor="#FF99FF"><div align="center">&#272;&#258;NG K&Yacute;</div></td>
    </tr>
    <tr>
      <td width="123">T&agrave;i kho&#7843;n</td>
      <td width="166"><label>
        <input name="fullname" type="text" id="fullname" />
      </label></td>
    </tr>
    <tr>
      <td>Email</td>
      <td><input name="email" type="text" id="email" /></td>
    </tr>
    <tr>
      <td>M&#7853;t kh&#7849;u</td>
      <td><input name="pw" type="password" id="pw" /></td>
    </tr>
    <tr>
      <td>X&aacute;c nh&#7853;n m&#7853;t kh&#7849;u</td>
      <td><input name="pw2" type="password" id="pw2" /></td>
    </tr>
    <tr>
      <td colspan="2" bgcolor="#FF99FF"><label>
        <div align="center">
          <input type="submit" name="Submit" value="&#272;&#259;ng K&yacute;" />
          </div>
      </label></td>
    </tr>
  </table>
</form>
</body>
</html>
