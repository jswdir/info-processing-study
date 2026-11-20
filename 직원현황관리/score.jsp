<%@page import="java.text.DecimalFormat"%>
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
	<h2>성적현황</h2>
	<form action="" style="display: inline-block;">
		<table border="1">
			<tr>
				<th>학번</th>
				<th>성명</th>
				<th>교과목</th>
				<th>교과목코드</th>
				<th>담당교수</th>
				<th>중간</th>
				<th>기말</th>
				<th>출석</th>
				<th>레포트</th>
				<th>기타</th>
				<th>평균</th>
				<th>총점</th>
				<th>학점</th>
			</tr>
			<%
				sql="select st.stuid, st.sname, su.subname, sc.subcode, su.proname, sc.midscore, sc.finalscore, sc.attend, sc.report, sc.etc,"
						+" to_char((midscore+finalscore+attend+report+etc)/5, '999') as avg,"
						+" to_char((midscore*0.3+finalscore*0.3+attend*0.2+report*0.1+etc*0.1),'999.9') as total,"
						+" (midscore*0.3+finalscore*0.3+attend*0.2+report*0.1+etc*0.1) as grade"
						+" from TBL_STUDENT_202210 st, TBL_SCORE_202210 sc, TBL_SUBJECT_202210 su"
						+" where st.stuid = sc.sid and su.subcode = sc.subcode"
						+" order by sname asc";
				pstmt = con.prepareStatement(sql);
				rs = pstmt.executeQuery();
				while(rs.next()){
					String grade = null;
					if(rs.getInt(13)>=95){
						grade = "A+";
					}else if(rs.getInt(13)>=90){
						grade = "A";
					}else if(rs.getInt(13)>=85){
						grade = "B+";
					}else if(rs.getInt(13)>=80){
						grade = "B";
					}else if(rs.getInt(13)>=75){
						grade = "C+";
					}else if(rs.getInt(13)>=70){
						grade = "C";
					}else if(rs.getInt(13)>=65){
						grade = "D+";
					}else if(rs.getInt(13)>=60){
						grade = "D";
					}else {
						grade = "F";
					}
			%>
			<tr>
				<td><%=rs.getString(1) %></td>
				<td><%=rs.getString(2) %></td>
				<td><%=rs.getString(3) %></td>
				<td><%=rs.getString(4) %></td>
				<td><%=rs.getString(5) %></td>
				<td><%=rs.getString(6) %></td>
				<td><%=rs.getString(7) %></td>
				<td><%=rs.getString(8) %></td>
				<td><%=rs.getString(9) %></td>
				<td><%=rs.getString(10) %></td>
				<td><%=rs.getString(11) %></td>
				<td><%=rs.getString(12) %></td>
				<td align="right"><%=grade %></td>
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