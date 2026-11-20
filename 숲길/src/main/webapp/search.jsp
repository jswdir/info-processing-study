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
function checkForm() {
	if(frm.road_code.value == ''){
		alert('숲길이름이 입력되지 않았습니다!');
		frm.road_code.focus();
		return;
	}
	frm.submit()
}

function resetForm(){
	location.href="index.jsp";
}
</script>
<body>
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
	<h2>숲길예약조회</h2>
	<form action="searchList.jsp" name="frm" style="display: inline-block;">
		<table border="1">
			<tr>
				<th>숲길이름을 입력하시오</th>
				<td><input type="text" name="road_code"></td>
			</tr>
			<tr>
				<td colspan="2" align="center">
					<input type="button" value="예약조회" onclick="checkForm()">&nbsp;
					<input type="button" value="홈으로" onclick="resetForm()">
				</td>
			</tr>
		</table>
	</form>
</section>
</body>
</html>
<%@include file="footer.jsp"%>