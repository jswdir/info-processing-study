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
function editForm() {
	if(frm.guest_code.value == ''){
		alert('예약번호가 입력되지 않았습니다!');
		frm.guest_code.focus();
		return;
	}
	frm.submit()
}

</script>
<body>
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
	<h2>숲길예약조회</h2>
	<form action="editForm.jsp" name="frm" style="display: inline-block;">
		<table border="1">
			<tr>
				<th>예약번호를 입력하시오</th>
				<td><input type="text" name="guest_code"></td>
				<td>예)R001~R004</td>
			</tr>
			<tr>
				<td colspan="3" align="center">
					<input type="button" value="예약수정" onclick="editForm()">
				</td>
			</tr>
		</table>
	</form>
</section>
</body>
</html>
<%@include file="footer.jsp"%>