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
<script type="text/javascript">
function updateForm() {
	if(frm.guest_date.value == ''){
		alert('예약일자가 입력되지 않았습니다!');
		frm.guest_date.focus();
		return;
	}
	if(frm.guest_pay.value == ''){
		alert('예약금이 입력되지 않았습니다!');
		frm.guest_pay.focus();
		return;
	}
	alert("수정이 완료되었습니다");
	frm.submit();
}
</script>
<body>
<!-- geust_code=>road_code로바꿔 -->
<%
String guest_code = request.getParameter("guest_code");
if(guest_code != null) guest_code = guest_code.trim();
sql = "select p.road_code, g.guest_code, g.guest_name, g.guest_date, g.guest_pay"
+" from TBL_GUEST_202507 g, TBL_PAY_202507 p"
+" where g.guest_code = p.guest_code and g.guest_code = ?";
pstmt = con.prepareStatement(sql);
pstmt.setString(1, guest_code);
rs = pstmt.executeQuery();
if(rs.next()){
%>
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
	<h2>숲길예약조회</h2>
	<form action="editPro.jsp" name="frm" style="display: inline-block;">
		<table border="1">
			<%
			do{
			%>
			<tr>
				<th>예약번호</th>
				<td>
					<input type="text" name="guest_code" value="<%=rs.getString(2) %>" readonly="readonly">
				</td>
				<td>
					예)R001~R004
				</td>
			</tr>
			<tr>
				<th>예약자명</th>
				<td>
					<input type="text" name="guest_name" value="<%=rs.getString(3) %>" readonly="readonly">
				</td>
			</tr>
			<tr>
				<th width="100px">숲길이름</th>
				<td><input type="text" name="road_code" value="<%=rs.getString(1) %>" readonly="readonly"></td>
			</tr>
			<tr>
				<th>예약일자</th>
				<td>
					<input type="text" name="guest_date" value="<%=rs.getString(4) %>">
				</td>
				<td>
					예)202510
				</td>
			</tr>
			<tr>
				<th>예약금</th>
				<td>
					<input type="text" name="guest_pay" value="<%=rs.getString(5) %>">
				</td>
			</tr>
			<tr>
				<td colspan="3" align="center">
					<input type="button" value="수정" onclick="updateForm()">
				</td>
			</tr>
			<%
			}while(rs.next()); 
			%>
		</table>
	</form>
</section>
<%
} else {
%>
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
		<form action="edit.jsp" name="frm" style="display: inline-block;">
			<h2>개인별예약이 조회되지 않습니다.</h2>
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