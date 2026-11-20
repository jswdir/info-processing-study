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
    			<th>회원성별</th>
    			<th>전화번호</th>
    			<th>가입일자</th>
    			<th>고객등급</th>
    		</tr>
    		<%
    		String sql = "select custno, custname, decode(gender,'M','남','F','여') as gender, substr(phone,1,3)||'-'||substr(phone,4,4)||'-'||substr(phone,8,4),"
    				+" substr(to_char(joindate,'YYYYMMDD'),1,4)||'년'||substr(to_char(joindate,'YYYYMMDD'),5,2)||'월'||substr(to_char(joindate,'YYYYMMDD'),7,2)||'일',"
    				+" decode(grade,'A','VIP','B','일반','C','직원') as grade"
    				+" from TBL_MEMBER_202603";
    		pstmt = con.prepareStatement(sql);
    		rs = pstmt.executeQuery();
    		while(rs.next()){
    		%>
    		<tr>
    			<td><%=rs.getString(1) %></td>
    			<td><%=rs.getString(2) %></td>
    			<td><%=rs.getString(3) %></td>
    			<td><%=rs.getString(4) %></td>
    			<td><%=rs.getString(5) %></td>
    			<td><%=rs.getString(6) %></td>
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