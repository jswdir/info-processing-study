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
<script type="text/javascript">
function submitBtn(){
	if(frm.custname.value == ""){
		frm.custname.focus();
		alert("회원성명이 입력되지 않았습니다!");
		return;
	}
	if(!frm.gender[0].checked && !frm.gender[1].checked){
		frm.custname.focus();
		alert("회원성별이 입력되지 않았습니다!");
		return;
	}
	if(frm.phone.value == ""){
		frm.phone.focus();
		alert("회원전화가 입력되지 않았습니다!");
		return;
	}
	if(frm.joindate.value == ""){
		frm.joindate.focus();
		alert("가입일자가 입력되지 않았습니다!");
		return;
	}
	if(frm.grade.value == ""){
		frm.grade.focus();
		alert("고객등급이 입력되지 않았습니다!");
		return;
	}
	
	alert("매출등록이 완료되었습니다");
	frm.submit();
	location.href = "member.jsp";
}

function resetBtn(){
	alert("처음부터 다시 입력합니다");
	frm.reset();
}
</script>
<%
	sql = "select max(custno)+1 from TBL_MEMBER_202503";
	pstmt = con.prepareStatement(sql);
	rs = pstmt.executeQuery();
	while(rs.next()){
		String custno = rs.getString(1);
%>
<section style="position: fixed; top: 100px; width: 100%; text-align: center;">
	<h2>회원등록</h2>
	<form action="registerPro.jsp" name="frm" style="display: inline-block;">
		<table border="1">
			<tr>
				<th>회원번호(자동)</th>
				<td align="left">
					<input type="text" name="custno" value="<%=custno %>" readonly="readonly">
				</td>
			</tr>
			<tr>
				<th>회원성명</th>
				<td align="left">
					<input type="text" name="custname">
				</td>
			</tr>
			<tr>
				<th>회원성별</th>
				<td align="left">
					<input type="radio" name="gender" value="M">남
					<input type="radio" name="gender" value="F">여
				</td>
			</tr>
			<tr>
				<th>회원전화</th>
				<td align="left">
					<input type="text" name="phone">
					예)01011117777
				</td>
			</tr>
			<tr>
				<th>가입일자</th>
				<td align="left">
					<input type="text" name="joindate">
					예)20250506
				</td>
			</tr>
			<tr>
				<th>고객등급[A:VIP,B:일반,C:직원]</th>
				<td align="left">
					<input type="text" name="grade">
				</td>
			</tr>
			<tr>
				<td colspan="2">
					<input type="button" value="회원등록" onclick="submitBtn()">&nbsp;&nbsp;&nbsp;
					<input type="button" value="다시쓰기" onclick="resetBtn()">
				</td>
			</tr>
		</table>
	</form>
</section>
<%} %>
</body>
</html>
<%@include file="footer.jsp" %>