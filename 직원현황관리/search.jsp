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
function searchBtn() {
	alert("조회가 완료되었습니다.");
	frm.submit();
}
</script>
<body>
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
	<h2>과목별 성적 조회</h2>
	<form action="searchList.jsp" name="frm" style="display: inline-block;">
		<table border="1">
			<tr>
				<th>과목코드</th>
				<td><input type="text" name="subcode"></td>
				<td><input type="button" value="조회" onclick="searchBtn()"></td>
			</tr>
		</table>
	</form>
</section>
</body>
</html>
<%@include file="footer.jsp"%>