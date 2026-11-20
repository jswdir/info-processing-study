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
	if(frm.custom_code.value == ''){
		alert('고객번호가 입력되지 않았습니다!');
		frm.custom_code.focus();
		return;
	}
	frm.submit()
}

</script>
<body>
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
	<h2>전기요금납부</h2>
	<form action="editForm.jsp" name="frm" style="display: inline-block;">
		<table border="1">
			<tr>
				<th>고객번호를 입력하시오</th>
				<td><input type="text" name="custom_code"></td>
				<td>예)A001~C002</td>
			</tr>
			<tr>
				<td colspan="3" align="center">
					<input type="button" value="조회" onclick="editForm()">&nbsp;
					<input type="button" value="취소" onclick="location.href='index.jsp';">
				</td>
			</tr>
		</table>
	</form>
</section>
</body>
</html>
<%@include file="footer.jsp"%>