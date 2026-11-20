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
<%
String subcode = request.getParameter("subcode");
sql = "select stuid, sname, major,"
+" to_char((sc.midscore*0.2+sc.finalscore*0.3+sc.attend*0.2+sc.report*0.2+sc.etc), '999.9') as tot,"
+" (sc.midscore*0.2+sc.finalscore*0.3+sc.attend*0.2+sc.report*0.2+sc.etc) as grade"
+" from TBL_STUDENT_202605 st, TBL_SCORE_202605 sc"
+" where st.stuid = sc.sid and sc.subcode = ?"
+" order by tot desc";
pstmt = con.prepareStatement(sql);
pstmt.setString(1, subcode);
rs = pstmt.executeQuery();
String subname = subcode;
if(subname.equals("A001")){
	subname = "자바";
}else if(subname.equals("A002")){
	subname = "C언어";
}else if(subname.equals("A003")){
	subname = "데이터베이스";
}else if(subname.equals("A004")){
	subname = "웹프로그래밍";
}else if(subname.equals("A005")){
	subname = "알고리즘";
}
if(rs.next()){
	String score = null;
	if(rs.getInt(5)>=90){
		score = "최우수";
	}else if(rs.getInt(5)>=80){
		score = "우수";
	}else if(rs.getInt(5)>=70){
		score = "보통";
	}else{
		score = "미이수";
	}
%>
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
	<h2>*<%=subname %>*과목별 성적 조회</h2>
	<form action="search.jsp" name="frm" style="display: inline-block;">
		<table border="1">
			<tr>
				<th>학번</th>
				<th>성명</th>
				<th>학과</th>
				<th>총점</th>
				<th>학점</th>
			</tr>
			<%
			do{
				
			%>
			<tr>
				<td><%=rs.getString(1) %></td>
				<td><%=rs.getString(2) %></td>
				<td><%=rs.getString(3) %></td>
				<td><%=rs.getString(4) %></td>
				<td><%=score %></td>
			</tr>
			<%
			}while(rs.next()); 
			%>
		</table>
		<br>
		<br>
		<input type="submit" value="뒤로가기">
	</form>
</section>
<%
} else {
%>
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
		<form action="search.jsp" name="frm" style="display: inline-block;">
			<h2>존재하지 않는 과목코드입니다.</h2>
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