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
String road_code = request.getParameter("road_code");
sql = "select ro.road_code, gu.guest_code, gu.guest_name, gu.guest_date, to_char(gu.guest_pay,'999,999')||'원',"
+" to_char((ro.road_fee*pa.adult+ro.road_fee*pa.youth*0.5+ro.road_fee*pa.baby*0.3)-5000+gu.guest_pay,'999,999')||'원',"
+" to_char((ro.road_fee*pa.adult+ro.road_fee*pa.youth*0.5+ro.road_fee*pa.baby*0.3)-5000,'999,999')||'원'"
+" from TBL_GUEST_202507 gu, TBL_ROAD_202507 ro, TBL_PAY_202507 pa"
+" where gu.guest_code = pa.guest_code and ro.road_code = pa.road_code"
+" and ro.road_code = ?";
pstmt = con.prepareStatement(sql);
pstmt.setString(1, road_code);
rs = pstmt.executeQuery();
if(rs.next()){
%>
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
	<h2>숲길예약조회</h2>
	<form action="search.jsp" name="frm" style="display: inline-block;">
		<table border="1">
			<tr>
				<th>숲길이름</th>
				<th>예약번호</th>
				<th>예약자명</th>
				<th>예약일자</th>
				<th>예약금</th>
				<th>총요금</th>
				<th>추가금</th>				
			</tr>
			<%
			do{
			%>
			<tr>
				<td><%=rs.getString(1) %></td>
				<td><%=rs.getString(2) %></td>
				<td><%=rs.getString(3) %></td>
				<td><%=rs.getString(4) %></td>
				<td align="right"><%=rs.getString(5) %></td>
				<td align="right"><%=rs.getString(6) %></td>
				<td align="right"><%=rs.getString(7) %></td>
			</tr>
			<%
			}while(rs.next()); 
			%>
		</table>
		<br><br>
        <input type="submit" value="뒤로가기">
	</form>
</section>
<%
} else {
%>
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
		<form action="search.jsp" name="frm" style="display: inline-block;">
			<h2>숲길 예약정보가 존재하지 않습니다.</h2>
			<br><br>
                 <input type="submit" value="뒤로가기">
		</form>
</section>
<%
}
%>
</body>
</html>
<%@include file="footer.jsp"%>