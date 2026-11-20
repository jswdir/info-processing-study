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
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
	<h2>학생정보현황</h2>
	<form action="" name="frm" style="display: inline-block;">
		<table border="1">
			<tr>
				<th>학번</th>
				<th>성명</th>
				<th>교과목</th>
				<th>중간</th>
				<th>기말</th>
				<th>출석</th>
				<th>레포트</th>
				<th>기타</th>
				<th>평균</th>
				<th>총점</th>
				<th>평점</th>
			</tr>
			<%
				sql = "select st.stuid, st.sname, su.subname, sc.midscore, sc.finalscore, sc.attend, sc.report, sc.etc,"
						+" to_char((sc.midscore+sc.finalscore)/2, '999.9'),"
						+" to_char((sc.midscore*0.2+sc.finalscore*0.3+sc.attend*0.2+sc.report*0.2+sc.etc), '999')"
						+" from TBL_STUDENT_202605 st, TBL_SCORE_202605 sc, TBL_SUBJECT_202605 su"
						+" where st.stuid = sc.sid and su.subcode = sc.subcode"
						+" order by to_char((sc.midscore*0.2+sc.finalscore*0.3+sc.attend*0.2+sc.report*0.2+sc.etc), '999') desc";
				pstmt = con.prepareStatement(sql);
				rs = pstmt.executeQuery();
				while(rs.next()){
					String score = null;
					if(rs.getInt(10)>=90){
						score = "최우수";
					}else if(rs.getInt(10)>=80){
						score = "우수";
					}else if(rs.getInt(10)>=70){
						score = "보통";
					}else{
						score = "미이수";
					}
			%>
			<tr>
				<td><%=rs.getString(1) %></td>
				<td><%=rs.getString(2) %></td>
				<td align="left"><%=rs.getString(3) %></td>
				<td><%=rs.getString(4) %></td>
				<td><%=rs.getString(5) %></td>
				<td><%=rs.getString(6) %></td>
				<td><%=rs.getString(7) %></td>
				<td><%=rs.getString(8) %></td>
				<td><%=rs.getString(9) %></td>
				<td><%=rs.getString(10) %></td>
				<td><%=score %></td>
			</tr>
			<%
					
				}
			%>
		</table>
	</form>
</section>
</body>
</html>
<%@include file="footer.jsp"%>