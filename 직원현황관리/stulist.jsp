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
	<form action="" style="display: inline-block;">
		<table border="1">
			<tr>
				<th>학번</th>
				<th>이름</th>
				<th>주민번호</th>
				<th>학과명</th>
				<th>성별</th>
				<th>전화번호</th>
				<th>이메일</th>
			</tr>
			<% 
				sql = "select stuid, sname, jumin, dept_name, phone, email from TBL_STUDENT_202210";
				pstmt = con.prepareStatement(sql);
				rs = pstmt.executeQuery();
				while(rs.next()){
					String jumin = rs.getString(3).substring(0,6)+"-"+rs.getString(3).substring(6,13);
					String gender = rs.getString(3).substring(6,7);
//					if(gender.equals("3")) gender="남자"; else gender = "여자";
			%>
			<tr>
				<td><%=rs.getString(1) %></td>
				<td><%=rs.getString(2) %></td>
				<td><%=jumin %></td>
				<td><%=rs.getString(4) %></td>
				<td><%=gender.equals("3")?"남자":"여자" %></td>
				<td><%=rs.getString(5) %></td>
				<td align="left"><%=rs.getString(6) %></td>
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