<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@include file="header.jsp" %>
	<%@include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>납부 처리</title>
</head>
<body>
<%
	String custom_code = request.getParameter("custom_code");
	sql = "update TBL_PAY_2025 set custom_check='Y' where custom_code=?";
	pstmt = con.prepareStatement(sql);
	pstmt.setString(1, custom_code);
	pstmt.executeUpdate();
%>
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
    <h2>전기요금납부가 완료되었습니다.</h2>
    <br><br>
    <input type="button" value="뒤로가기" onclick="location.href='index.jsp'">
</section>
</body>
</html>
<%@include file="footer.jsp"%>