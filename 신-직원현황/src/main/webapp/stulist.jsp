<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@include file="header.jsp" %>
    <%@include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
	<h2>학생정보현황</h2>
	<form action="" name="frm" style="display: inline-block;">
		<table border="1">
			<tr>
				<th>학번</th>
				<th>이름</th>
				<th>주민번호</th>
				<th>학과명</th>
				<th>성별</th>
				<th>전화번호</th>
				<th>입학월</th>
			</tr>
			<%
				sql = "select stuid, sname, substr(jumin,1,6)||'-'||substr(jumin,7,13) as jumin, major, decode(substr(jumin,7,1),'3','남자','4','여자'), substr(phone,1,3)||'-'||substr(phone,4,4)||'-'||substr(phone,8,4) as phone,"
						+" to_char(e_date,'yyyy')||'년'||to_char(e_date,'mm')||'월'"
						+" from TBL_STUDENT_202605";
				pstmt = con.prepareStatement(sql);
				rs = pstmt.executeQuery();
				while(rs.next()){
			%>
			<tr>
				<td><%=rs.getString(1) %></td>
				<td><%=rs.getString(2) %></td>
				<td><%=rs.getString(3) %></td>
				<td align="left"><%=rs.getString(4) %></td>
				<td><%=rs.getString(5) %></td>
				<td><%=rs.getString(6) %></td>
				<td><%=rs.getString(7) %></td>
			</tr>
			<%
				}
			%>
		</table>
	</form>
</section>
</body>
</html>
<%@include file="footer.jsp"%>