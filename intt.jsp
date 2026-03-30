<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %> 
<%
Class.forName("com.mysql.cj.jdbc.Driver");
Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/qlsv", "root", "");

%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Bảng điểm sinh viên</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eee;
        }

        .container {
            width: 900px;
            margin: 30px auto;
            background: #fff;
            padding: 20px;
            border: 2px dashed #999;
        }

        .header {
            display: flex;
            justify-content: space-between;
            font-size: 14px;
            text-align: center;
        }

        .header-left {
            font-weight: bold;
        }

        .header-right {
            font-weight: bold;
        }

        .title {
            text-align: center;
            margin-top: 10px;
        }

        .title h3 {
            margin: 5px;
        }

        .title p {
            margin: 5px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th, td {
            border: 1px solid #999;
            padding: 6px;
            text-align: center;
            font-size: 13px;
        }

        th {
            background: #4fd1c5;
            color: #000;
        }

        td.text-left {
            text-align: left;
        }

        .footer {
            margin-top: 20px;
            font-size: 13px;
        }

        .footer .right {
            float: right;
            text-align: center;
        }

        .note {
            margin-top: 10px;
            font-size: 13px;
        }

        .caption {
            text-align: center;
            margin-top: 10px;
            font-style: italic;
        }
    </style>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"></head>
<body>

<div class="container">

    <div class="header">
        <div class="header-left">
            TRƯỜNG CAO ĐẲNG CẦN THƠ<br>
            KHOA KỸ THUẬT CÔNG NGHỆ - MÔI TRƯỜNG
        </div>
        <div class="header-right">
            CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br>
            Độc lập - Tự do - Hạnh phúc
        </div>
    </div>

    <div class="title">
        <h3>BẢNG ĐIỂM BỘ PHẬN HỆ CAO ĐẲNG</h3>
        <p>Lớp: Hệ Thống Thông Tin K42</p>
    </div>
    <div>
        <a href="add.jsp">ADD</a>
    </div>
	<%
	// 1. Lấy giá trị người dùng vừa chọn từ dropdown
    String loai = request.getParameter("loai");
    
    // 2. Tạo câu lệnh SQL mặc định (lấy hết)
    String sql = "SELECT * FROM sinhvien";

    // 3. Nếu người dùng có chọn lọc, thì cộng thêm điều kiện WHERE vào SQL
    // Công thức: (DiemKTTX + DiemCC + DiemGK) / 3
   	if (loai != null && !loai.equals("tatca") && !loai.equals("")){
        if (loai.equals("gioi")) {
            sql += " WHERE (DiemKTTX + DiemCC + DiemGK) / 3 >= 8";
        } else if (loai.equals("kha")) {
            sql += " WHERE (DiemKTTX + DiemCC + DiemGK) / 3 >= 6.5 AND (DiemKTTX + DiemCC + DiemGK) / 3 < 8";
        } else if (loai.equals("trungbinh")) {
            sql += " WHERE (DiemKTTX + DiemCC + DiemGK) / 3 >= 5 AND (DiemKTTX + DiemCC + DiemGK) / 3 < 6.5";
        } else if (loai.equals("rot")) {
            sql += " WHERE (DiemKTTX + DiemCC + DiemGK) / 3 < 5";
        }
    }
	%>
	<div style="margin-bottom: 20px;">
    <form method="get" action=""> Chọn xếp loại: 
        <select name="loai" onchange="this.form.submit()">
            <option value="tatca">-- Tất cả --</option>
            <option value="gioi" <%= loai.equals("gioi") ? "selected" : "" %>>Giỏi</option>
            <option value="kha">Khá</option>
            <option value="trungbinh">Trung bình</option>
            <option value="rot">Rớt</option>
        </select>
    </form>
	</div>
    <table>
        <tr>
            <th>Mã số sinh viên</th>
            <th>Họ và tên</th>
            <th>Nữ</th>
            <th>Ngày sinh</th>
            <th>Nơi sinh</th>
            <th>Điểm KTTX</th>
            <th>Điểm CC</th>
            <th>Điểm Giữa kỳ</th>
            <th>Ghi chú</th>
        </tr>
<%

PreparedStatement ps = conn.prepareStatement(sql);
ResultSet rs = ps.executeQuery();
int count = 0;
while(rs.next()){
    count ++;
    double dtb = (rs.getInt("DiemKTTX")+rs.getInt("DiemCC")+rs.getInt("DiemGK"))/3.0;
    String note ="";
    if(dtb>=8){
        note = "Giỏi";
    }else if(dtb>=6.5){
        note = "Khá";
    }else if(dtb>=5){
        note = "Trung bình";
    }else{
        note = "Rớt";
    }
%>
        <tr>
            <td><%=rs.getString("MSSV")%></td>
            <td class="text-left"><%=rs.getString("Hoten")%></td>
            <td><%=rs.getString("Phai")%></td>
            <td><%=rs.getString("Ngaysinh")%></td>
            <td><%=rs.getString("Noisinh")%></td>
            <td><%=rs.getString("DiemKTTX")%></td>
            <td><%=rs.getString("DiemCC")%></td>
            <td><%=rs.getString("DiemGK")%></td>
            <td><%=note%></td>
        </tr>
<%}%>
    </table>

    <div class="note">
        Danh sách có <b><%=count%></b> sinh viên.
    </div>

    <div class="footer">
        <div class="right">
            Cần Thơ, ngày .... tháng .... năm 2020<br><br>
            Người lập danh sách
        </div>
        <div style="clear: both;"></div>
    </div>

</div>

<div class="caption">Hình 1</div>

</body>
</html>