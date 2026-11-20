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
	if(frm.guest_code.value == ''){
		alert('예약번호가 입력되지 않았습니다!');
		frm.guest_code.focus();
		return;
	}
	if(frm.guest_name.value == ''){
		alert('예약자명이 입력되지 않았습니다!');
		frm.guest_name.focus();
		return;
	}
	if(frm.guest_date.value == ''){
		alert('예약일자가 입력되지 않았습니다!');
		frm.finalscore.focus();
		return;
	}
	if(frm.guest_pay.value == ''){
		alert('예약금이 입력되지 않았습니다!');
		frm.guest_pay.focus();
		return;
	}
	
	alert('사용자 정보등록이 완료되었습니다');
	frm.submit();
}

function resetForm() {
	alert('처음부터 다시 입력합니다!');
	frm.reset();
	frm.road_code.focus();
}
</script>
<body>
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
	<h2>성적입력</h2>
	<form action="registerPro.jsp" name="frm" style="display: inline-block;">
		<table border="1">
			<tr>
				<th width="100px">숲길이름</th>
				<td><input type="text" name="road_code"></td>
			</tr>
			<tr>
				<th>예약번호</th>
				<td>
					<input type="text" name="guest_code">
				</td>
				<td>
					예)R001~R004
				</td>
			</tr>
			<tr>
				<th>예약자명</th>
				<td>
					<input type="text" name="guest_name">
				</td>
				<td>
					예)강선수
				</td>
			</tr>
			<tr>
				<th>예약일자</th>
				<td>
					<input type="text" name="guest_date">
				</td>
				<td>
					예)202510
				</td>
			</tr>
			<tr>
				<th>예약금</th>
				<td>
					<input type="text" name="guest_pay">
				</td>
			</tr>
			<tr>
				<td colspan="3" align="center">
					<input type="button" value="등록" onclick="checkForm()">&nbsp;
					<input type="button" value="취소" onclick="resetForm()">
				</td>
			</tr>
		</table>
	</form>
</section>
</body>
</html>
<%@include file="footer.jsp"%>