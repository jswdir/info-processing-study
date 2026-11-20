<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<jsp:include page="header.jsp"></jsp:include>
<script type="text/javascript">
	function checkForm() {
		if(frm.sid.value == ''){
			alert('학번이 입력되지 않았습니다!');
			frm.sid.focus();
			return;
		}
		if(frm.subcode.value.length == 0){
			alert('교과코드이 입력되지 않았습니다!');
			frm.subcode.focus();
			return;
		}
		if(frm.midscore.value == ''){
			alert('중간이 입력되지 않았습니다!');
			frm.midscore.focus();
			return;
		}
		if(frm.finalscore.value == ''){
			alert('기말이 입력되지 않았습니다!');
			frm.finalscore.focus();
			return;
		}
		if(frm.attend.value == ''){
			alert('출석이 입력되지 않았습니다!');
			frm.attend.focus();
			return;
		}
		if(frm.report.value == ''){
			alert('레포트가 입력되지 않았습니다!');
			frm.report.focus();
			return;
		}
		if(frm.etc.value == ''){
			alert('기타가 입력되지 않았습니다!');
			frm.etc.focus();
			return;
		}
		
		alert('성적입력이 완료되었습니다');
		frm.submit();
	}
	
	function resetForm() {
		alert('처음부터 다시 입력합니다');
		frm.reset();
		frm.sid.focus();
	}
</script>
<section style="position: fixed; top: 70px; width: 100%; height: 100%; text-align: center;">
	<h2>성적입력</h2>
	<form action="registerPro.jsp" name="frm" style="display: inline-block;">
		<table border="1">
			<tr>
				<th style="width: 100px;">학번</th>
				<td>
					<input type="text" name="sid">
				</td>
			</tr>
			<tr>
				<th>교과코드</th>
				<td>
					<select name="subcode">
						<option value="">교과코드</option>
						<option value="A001">A001-자바</option>
						<option value="A002">A002-C언어</option>
						<option value="A003">A003-데이터베이스</option>
						<option value="A004">A004-웹프로그래밍</option>
						<option value="A005">A005-영어</option>
					</select>
				</td>
			</tr>
			<tr>
				<th>중간</th>
				<td>
					<input type="text" name="midscore">
				</td>
			</tr>
			<tr>
				<th>기말</th>
				<td>
					<input type="text" name="finalscore">
				</td>
			</tr>
			<tr>
				<th>출석</th>
				<td>
					<input type="text" name="attend">
				</td>
			</tr>
			<tr>
				<th>레포트</th>
				<td>
					<input type="text" name="report">
				</td>
			</tr>
			<tr>
				<th>기타</th>
				<td>
					<input type="text" name="etc">
				</td>
			</tr>
			<tr>
				<td colspan="2" align="center">
					<input type="button" value="등록" onclick="checkForm()">&nbsp;
					<input type="button" value="취소" onclick="resetForm()">
				</td>
			</tr>
		</table>
	</form>
</section>

<jsp:include page="footer.jsp"></jsp:include>
</body>
</html>