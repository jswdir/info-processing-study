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
String custno = request.getParameter("custno");
String custname = request.getParameter("custname");
String gender = request.getParameter("gender");
String phone = request.getParameter("phone");
String joindate = request.getParameter("joindate");
String grade = request.getParameter("grade");

sql = "insert into TBL_MEMBER_202503 values(?,?,?,?,?,?)";
pstmt = con.prepareStatement(sql);
pstmt.setString(1, custno);
pstmt.setString(2, custname);
pstmt.setString(3, gender);
pstmt.setString(4, phone);
pstmt.setString(5, joindate);
pstmt.setString(6, grade);
int check = pstmt.executeUpdate();
if(check>0) System.out.print("insert ok");

%>
</body>
</html>