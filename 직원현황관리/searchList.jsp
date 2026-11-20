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
	sql="select stuid, sname, dept_name, su.subname, sc.midscore, sc.finalscore, sc.attend, sc.report, sc.etc,"
			+" to_char((midscore*0.3+finalscore*0.3+attend*0.2+report*0.1+etc*0.1),'999.9') as total,"
			+" (midscore*0.3+finalscore*0.3+attend*0.2+report*0.1+etc*0.1) as grade"
			+" from TBL_STUDENT_202210 st, TBL_SCORE_202210 sc, TBL_SUBJECT_202210 su"
			+" where st.stuid = sc.sid and su.subcode = sc.subcode"
			+" and sc.subcode = ?"
			+" order by stuid asc";
	pstmt = con.prepareStatement(sql);
	pstmt.setString(1, subcode);
	rs = pstmt.executeQuery();
	if(rs.next()){
	%>
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
	<h2>과목별 성적 조회</h2>
	<form action="search.jsp" name="frm" style="display: inline-block;">
		<table border="1">
			<tr>
				<th>학번</th>
				<th>성명</th>
				<th>학과</th>
				<th>과목</th>
				<th>중간</th>
				<th>기말</th>
				<th>출석</th>
				<th>레포트</th>
				<th>기타</th>
				<th>총점</th>
				<th>학점</th>
			</tr>
			
				<%
				    do{
				        String grade = null;
				        if(rs.getInt(11)>=95){
				            grade = "A+";
				        }else if(rs.getInt(11)>=90){
				            grade = "A";
				        }else if(rs.getInt(11)>=85){
				            grade = "B+";
				        }else if(rs.getInt(11)>=80){
				            grade = "B";
				        }else if(rs.getInt(11)>=75){
				            grade = "C+";
				        }else if(rs.getInt(11)>=70){
				            grade = "C";
				        }else if(rs.getInt(11)>=65){
				            grade = "D+";
				        }else if(rs.getInt(11)>=60){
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
				        <td align="right"><%=grade %></td>
				    </tr>
				<%
				    } while(rs.next());
				%>
				</table>
						<br><br>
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