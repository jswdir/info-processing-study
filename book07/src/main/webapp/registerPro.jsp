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
String custom_code = request.getParameter("custom_code");
String custom_name = request.getParameter("custom_name");
String custom_mail = request.getParameter("custom_mail");
String custom_phone = request.getParameter("custom_phone");
String custom_grade = request.getParameter("custom_grade");

sql = "insert into TBL_CUSTOM_2025 values(?,?,?,?,?)";
pstmt = con.prepareStatement(sql);
pstmt.setString(1, custom_code);
pstmt.setString(2, custom_name);
pstmt.setString(3, custom_mail);
pstmt.setString(4, custom_phone);
pstmt.setString(5, custom_grade);
int cnt = pstmt.executeUpdate();
if(cnt>0) System.out.print("insert ok");

response.sendRedirect("index.jsp");
%>
</body>
</html>