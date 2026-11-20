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
<section style="position: fixed; top: 100px; width: 100%; text-align: center;">
	<h2>회원매출조회</h2>
	<form action="" name="frm" style="display: inline-block;">
		<table border="1" style="width: 500px;">
			<tr>
				<th>회원번호</th>
				<th>회원성명</th>
				<th>회원등급</th>
				<th>매출액</th>
			</tr>
			<%
				sql = "select me.custno,custname,decode(grade,'A','VIP','B','일반','C','직원') as grade,to_char(sum(pcost*amount),'999,999,999')||'원'"
						+" from TBL_MEMBER_202503 me, TBL_MONEY_202503 mo"
						+" where me.custno = mo.custno"
						+" group by me.custno,custname,grade"
						+" order by sum(pcost*amount) desc";
				pstmt = con.prepareStatement(sql);
				rs = pstmt.executeQuery();
				while(rs.next()){
			%>
			<tr>
				<td><%=rs.getString(1) %></td>
				<td><%=rs.getString(2) %></td>
				<td><%=rs.getString(3) %></td>
				<td align="right">￦<%=rs.getString(4) %></td>
			</tr>
			<%
				}
			%>
		</table>
	</form>
</section>
</body>
</html>
<%@include file="footer.jsp" %>