<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
String sql = "select mo.saleno, me.custname, mo.amount, '￦'||to_char(mo.pcost * mo.amount, '999,999,999')"
+" from TBL_MONEY_202603 mo"
+" join TBL_MEMBER_202603 me on me.custno = mo.custno "
+" where mo.pcode = ?"
+" order by mo.saleno";
pstmt = con.prepareStatement(sql);
pstmt.setString(1, pcode);
rs = pstmt.executeQuery();
if(rs.next()){
%>

<section style="position: fixed;  top: 120px; width: 100%; text-align: center;">

	<h2>상품매출조회</h2>
    <form action="searchList.jsp" style="display: inline-block;">
    	<table border="1">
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
				<td><%=rs.getString(4) %></td>
    		</tr>
    		<%
    		}
    		while(rs.next());
    		%>
    	</table>
    	
    </form>
</section>
<%
}else{
%>
<section style="position: fixed;  top: 120px; width: 100%; text-align: center;">
    <form action="search.jsp" style="display: inline-block;">
    	<h2>존재하지 않는 과목코드입니다.</h2>
    	<br><br>
    	<input type="submit" value="뒤로가기">
    </form>
</section>
<%
}
%>
</body>
</html>
<%@include file="footer.jsp" %>