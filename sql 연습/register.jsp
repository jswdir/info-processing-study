<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
		alert("회원성명이 입력되지 않았습니다!");
		frm.custname.focus();
		return;
	}
	if(!frm.gender[0].checked && !frm.gender[1].checked){
		alert("회원성별이 입력되지 않았습니다!");
		frm.gender.focus();
		return;
	}
	if(frm.phone.value == ""){
		alert("회원전화가 입력되지 않았습니다!");
		frm.phone.focus();
		return;
	}
	if(frm.joindate.value == ""){
		alert("가입일자가 입력되지 않았습니다!");
		frm.joindate.focus();
		return;
	}
	if(frm.grade.value == ""){
		alert("고객등급이 입력되지 않았습니다!");
		frm.grade.focus();
		return;
	}
	else{
		frm.submit();
		alert("매출등록이 완료되었습니다");
		location.href = "mList.jsp";
	}
}

function resetBtn(){
	alert("처음부터 다시 입력합니다");
	frm.reset();
}
</script>
<%
String sql = "select max(custno)+1 from tbl_member_202603";
pstmt = con.prepareStatement(sql);
rs = pstmt.executeQuery();
String custno = null;
while(rs.next()){custno = rs.getString(1);}
%>
<section style="position: fixed;  top: 120px; width: 100%; text-align: center;">
    <h3>회원등록</h3>
    <form action="registerPro.jsp" name="frm" style="display: inline-block;">
    	<table border="1">
    		<tr>
	    		<th>회원번호(자동)</th>
    			<td><input type="text" name="<%=custno %>" value="1006" readonly="readonly"></td>
    		</tr>
    		<tr>
	    		<th>회원성명</th>
    			<td><input type="text" name="custname"></td>
    		</tr>
    		<tr>
	    		<th>회원성별</th>
    			<td><input type="radio" name="gender" value="M">남
    			<input type="radio" name="gender" value="F">여</td>
    		</tr>
    		<tr>
	    		<th>회원전화</th>
    			<td><input type="text" name="phone"></td>
    			<td>예)01011119999</td>
    		</tr>
    		<tr>
	    		<th>가입일자</th>
    			<td><input type="text" name="joindate"></td>
    			<td>예)20260301</td>
    		</tr>
    		<tr>
	    		<th>고객등급[A:VIP,B:일반,C:직원]</th>
    			<td><input type="text" name="grade"></td>
    		</tr>
    		<tr>
    			<td colspan="3">
	    			<input type="button" value="회원등록" onclick="submitBtn()">
	    			<input type="button" value="다시쓰기" onclick="resetBtn()">
    			</td>
    		</tr>
    	</table>
    </form>
</section>
</body>
</html>
<%@include file="footer.jsp" %>