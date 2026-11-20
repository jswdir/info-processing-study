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
<section style="position: fixed;  top: 120px; width: 100%; text-align: center;">
    <h3>회원목록조회/수정</h3>
    <form name="frm" style="display: inline-block;">
    	<table border="1">
    		<tr>
    			<th>회원번호</th>
    			<th>회원성명</th>
    			<th>회원등급</th>
    			<th>매출액</th>
    		</tr>
    		<%
    		String sql = "select me.custno, me.custname, decode(me.grade,'A','VIP','B','일반','C','직원') as grade, to_char(sum(mo.pcost * mo.amount)/1000,'999,999')||'천원' total"
    				+" from TBL_MEMBER_202603 me, TBL_MONEY_202603 mo"
    				+" where me.custno = mo.custno"
    				+" group by me.custno, me.custname, me.grade"
    				+" order by grade";
    		pstmt = con.prepareStatement(sql);
    		rs = pstmt.executeQuery();
    		while(rs.next()){
    		%>
    		<tr>
    			<td><%=rs.getString(1) %></td>
    			<td><%=rs.getString(2) %></td>
    			<td><%=rs.getString(3) %></td>
    			<td><%=rs.getString(4) %></td>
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