<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
String guest_code = request.getParameter("guest_code");
String guest_name = request.getParameter("guest_name");
String guest_date = request.getParameter("guest_date");
String guest_pay = request.getParameter("guest_pay");

sql = "insert into TBL_GUEST_202507 values(?,?,?,?)";
pstmt = con.prepareStatement(sql);
pstmt.setString(1, guest_code);
pstmt.setString(2, guest_name);
pstmt.setString(3, guest_date);
pstmt.setString(4, guest_pay);
int cnt = pstmt.executeUpdate();
if(cnt>0) System.out.print("insert ok");

response.sendRedirect("index.jsp");
%>
</body>
</html>