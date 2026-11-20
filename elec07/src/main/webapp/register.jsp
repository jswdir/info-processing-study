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
function submitBtn(){
	if(frm.custom_code.value == ''){
		alert("고객번호가 입력되지 않았습니다!");
		frm.custom_code.focus();
		return;
	}
	if(frm.custom_name.value == ''){
		alert("고객이름이 입력되지 않았습니다!");
		frm.custom_code.focus();
		return;
	}
	if(frm.custom_mail.value == ''){
		alert("고객메일이 입력되지 않았습니다!");
		frm.custom_mail.focus();
		return;
	}
	if(frm.custom_phone.value == ''){
		alert("고객연락처가 입력되지 않았습니다!");
		frm.custom_phone.focus();
		return;
	}
	if(frm.custom_grade.value == ''){
		alert("고객분류가 입력되지 않았습니다!");
		frm.custom_grade.focus();
		return;
	}
	
	alert("고객정보등록이 완료되었습니다!");
	frm.submit();
}

function resetBtn() {
	alert("처음부터 다시 입력합니다!");
	frm.reset();
	frm.custom_code.focus();
}
</script>
<body>
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
	<h2>고객정보등록</h2>
	<form action="registerPro.jsp" name="frm" style="display: inline-block;">
		<table border="1">
			<tr>
				<th>고객번호</th>
				<td><input type="text" name="custom_code"></td>
				<td>예)A001~C002</td>
			</tr>
			<tr>
				<th>고객이름</th>
				<td><input type="text" name="custom_name"></td>
			</tr>
			<tr>
				<th>고객메일</th>
				<td><input type="text" name="custom_mail"></td>
			</tr>
			<tr>
				<th>고객연락처</th>
				<td><input type="text" name="custom_phone"></td>
			</tr>
			<tr>
				<th>고객분류[A:일반,B:법인,C:교육기관]</th>
				<td><input type="text" name="custom_grade"></td>
			</tr>
			<tr>
				<td colspan="3">
					<input type="button" value="등록" onclick="submitBtn()">&nbsp;
					<input type="button" value="다시쓰기" onclick="resetBtn()">
				</td>
			</tr>
		</table>
	</form>
</section>
</body>
</html>
<%@include file="footer.jsp"%>