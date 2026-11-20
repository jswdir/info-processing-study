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
<%
String pcode = request.getParameter("pcode");
String name = null;
if(pcode.equals("C001")) name="냉장고";
else if(pcode.equals("C002")) name="에어컨";
else if(pcode.equals("C003")) name="세탁기";
else if(pcode.equals("C004")) name="노트북";
sql = "select saleno,custno,amount,to_char(sum(pcost*amount),'999,999,999')||'원'"
+" from TBL_MONEY_202503 where pcode = ?"
+" group by saleno,custno,amount";
pstmt = con.prepareStatement(sql);
pstmt.setString(1, pcode);
rs = pstmt.executeQuery();
if(rs.next()){
%>
<section style="position: fixed; top: 100px; width: 100%; text-align: center;">
	<h2>[<%=name %>]상품매출조회</h2>
	<form action="search.jsp" name="frm" style="display: inline-block;">
		<table border="1" style="width: 400px;">
			<tr>
				<th>판매번호</th>
				<th>회원성명</th>
				<th>수량</th>
				<th>매출액</th>
			</tr>
			<%
			do{
			%>
			<tr>
				<td><%=rs.getString(1) %></td>
				<td><%=rs.getString(2) %></td>
				<td><%=rs.getString(3) %></td>
				<td align="right"><%=rs.getString(4) %></td>
			</tr>
			<%
			}while(rs.next());
			%>
		</table>
		<br>
	<input type="submit" value="뒤로가기">
	</form>
</section>
<%
}else{
%>
<section style="position: fixed; top: 100px; width: 100%; text-align: center;">
	<h2>상품매출조회</h2>
	<form action="search.jsp" name="frm" style="display: inline-block;">
		<h2>존재하지 않는 과목코드입니다.</h2>
	<input type="submit" value="뒤로가기">
	</form>
</section>
<%
}
%>
</body>
</html>
<%@include file="footer.jsp" %>