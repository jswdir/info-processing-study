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
	<h2>고객정보등록</h2>
	<form name="frm" style="display: inline-block;">
		<table border="1" style="width: 1000px;">
			<tr>
				<th>고객번호</th>
				<th>고객이름</th>
				<th>고객메일</th>
				<th>고객분류</th>
				<th>사용량</th>
				<th>할인조건</th>
				<th>총요금</th>
			</tr>
			<%
			sql = "select c.custom_code,custom_name,custom_mail,custom_grade,elec_use||'Kw',"
					+" decode(elec_code, '1', '-', '2', '5인이상', '3', '3자녀', '4', '출산가구', '5', '생명유지장치'),"
				       +" to_char("
				    		   +" case" 
				           +" when elec_code = '2' then"
				            		   +" (case custom_grade"
				                		   +" when 'A' then (elec_use*150)"
				                       +" when 'B' then (elec_use*100)"
				                       +" else (elec_use*50)"
				                       +" end) * 0.95"
				                   +" when elec_code = '3' then"
				            		   +" (case custom_grade"
				                		   +" when 'A' then (elec_use*150)"
				                       +" when 'B' then (elec_use*100)"
				                       +" else (elec_use*50)"
				                       +" end) * 0.95"
				                   +" when elec_code = '4' then"
				            		   +" (case custom_grade"
				                		   +" when 'A' then (elec_use*150)"
				                       +" when 'B' then (elec_use*100)"
				                       +" else (elec_use*50)"
				                       +" end) * 0.90"
				                   +" when elec_code = '5' then"
				            		   +" (case custom_grade"
				                		   +" when 'A' then (elec_use*150)"
				                       +" when 'B' then (elec_use*100)"
				                       +" else (elec_use*50)"
				                       +" end) * 0.85"
				                   +" else"
				            	   +" (case custom_grade"
				                		   +" when 'A' then (elec_use*150)"
				                       +" when 'B' then (elec_use*100)"
				                       +" else (elec_use*50)"
				                       +" end)"
				                   +" end,"
				           +" '999,999'"
				           +" )||'원'"
				       +" from TBL_CUSTOM_2025 c,TBL_ELEC_2025 e"
				+" where c.custom_code = e.custom_code"
				+" order by custom_code";
			pstmt = con.prepareStatement(sql);
			rs = pstmt.executeQuery();
			while(rs.next()){
				String grade = null;
				if(rs.getString(4).equals("A")){
					grade = "일반";
				}
				if(rs.getString(4).equals("B")){
					grade = "법인";
				}
				if(rs.getString(4).equals("C")){
					grade = "교육";
				}

			%>
			<tr>
				<td><%=rs.getString(1) %></td>
				<td align="left"><%=rs.getString(2) %></td>
				<td align="left"><%=rs.getString(3) %></td>
				<td><%=grade %></td>
				<td><%=rs.getString(5) %></td>
				<td><%=rs.getString(6) %></td>
				<td align="right"><%=rs.getString(7) %></td>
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