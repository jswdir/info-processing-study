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
String guest_date = request.getParameter("guest_date");
String guest_pay = request.getParameter("guest_pay");

sql = "update TBL_GUEST_202507 set guest_date=?,guest_pay=? where guest_code=?";
pstmt = con.prepareStatement(sql);
pstmt.setString(1, guest_date);
pstmt.setString(2, guest_pay);
pstmt.setString(3, guest_code);
pstmt.executeUpdate();

response.sendRedirect("index.jsp");
%>
</body>
</html>