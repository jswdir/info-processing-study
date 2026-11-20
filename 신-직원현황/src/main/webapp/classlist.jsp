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
	<h2>과목별 성적 조회</h2>
	<form action="" name="frm" style="display: inline-block;">
		<table border="1">
			<tr>
				<th>과목코드</th>
				<th>과목명</th>
				<th>수강건</th>
				<th>최저점</th>
				<th>최고점</th>
				<th>총점</th>
				<th>평균</th>
			</tr>
			<%
			sql = "select su.subcode, subname, count(*) as cnt,"
					+" to_char(min(sc.midscore*0.2+sc.finalscore*0.3+sc.attend*0.2+sc.report*0.2+sc.etc),'999.9') as min,"
					+" to_char(max(sc.midscore*0.2+sc.finalscore*0.3+sc.attend*0.2+sc.report*0.2+sc.etc),'999.9') as max,"
					+" to_char(sum(sc.midscore*0.2+sc.finalscore*0.3+sc.attend*0.2+sc.report*0.2+sc.etc),'999') as total,"
					+" to_char(avg(sc.midscore*0.2+sc.finalscore*0.3+sc.attend*0.2+sc.report*0.2+sc.etc),'999.9') as avg"
					+" from TBL_STUDENT_202605 st, TBL_SCORE_202605 sc, TBL_SUBJECT_202605 su"
					+" where st.stuid = sc.sid and sc.subcode = su.subcode"
					+" group by su.subcode, subname"
					+" order by subcode";
			pstmt = con.prepareStatement(sql);
			rs = pstmt.executeQuery();
			while(rs.next()){
				
			%>
			<tr>
				<td><%=rs.getString(1) %></td>
				<td align="left"><%=rs.getString(2) %></td>
				<td><%=rs.getString(3) %></td>
				<td><%=rs.getString(4) %></td>
				<td><%=rs.getString(5) %></td>
				<td><%=rs.getString(6) %></td>
				<td><%=rs.getString(7) %></td>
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