<%@page import="java.text.NumberFormat.Style"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
	<%@include file="header.jsp" %>
	<%@include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>전기요금납부</title>
</head>
<body>

<%
String custom_code = request.getParameter("custom_code");
if(custom_code != null) custom_code = custom_code.trim();
sql = "select c.custom_code, custom_name, custom_phone, custom_grade,"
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
            +" else"
    		   +" (case custom_grade"
        		   +" when 'A' then (elec_use*150)"
            		   +" when 'B' then (elec_use*100)"
            	       +" else (elec_use*50)"
            +" end)"
		+" end,"
		+" '999,999'"
		+" )||'원',custom_check"
		+" from TBL_CUSTOM_2025 c, TBL_ELEC_2025 e,TBL_PAY_2025 p"
		+" where c.custom_code = e.custom_code and e.custom_code=p.custom_code"
		+" and c.custom_code=?";

pstmt = con.prepareStatement(sql);
pstmt.setString(1, custom_code);
rs = pstmt.executeQuery();
if(rs.next()){
	String custom_check = rs.getString(7);
	if("Y".equals(custom_check)){
%>
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
    <h2>전기요금납부가 완료되었습니다.</h2>
    <br><br>
    <input type="button" value="뒤로가기" onclick="location.href='index.jsp'">
</section>
<%
	}
	
	if("N".equals(custom_check)){
		String grade = "";
		if(rs.getString(4).equals("A")){ 
			grade = "일반"; 
		}
		else if(rs.getString(4).equals("B")){
			grade = "법인"; 
		}
		else if(rs.getString(4).equals("C")){ 
			grade = "교육기관"; 
		}
%>
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
	<h2>전기요금납부</h2>
	<form action="editPro.jsp" name="frm" method="post" style="display: inline-block;">
		<table border="1">
			<tr>
				<th>고객번호</th>
				<td><input type="text" name="custom_code" value="<%=rs.getString(1) %>" readonly="readonly"></td>
			</tr>
			<tr>
				<th>고객이름</th>
				<td><input type="text" name="custom_name" value="<%=rs.getString(2) %>" readonly="readonly"></td>
			</tr>
			<tr>
				<th>고객연락처</th>
				<td><input type="text" name="custom_phone" value="<%=rs.getString(3) %>" readonly="readonly"></td>
			</tr>
			<tr>
				<th>고객분류[A:일반,B:법인,C:교육기관]</th>
				<td><input type="text" name="custom_grade" value="<%=grade %>" readonly="readonly"></td>
			</tr>
			<tr>
				<th>할인조건</th>
				<td><input type="text" name="discount" value="<%=rs.getString(5) %>" readonly="readonly"></td>
			</tr>
			<tr>
				<th>총요금</th>
				<td><input type="text" name="total_pay" value="<%=rs.getString(6) %>" readonly="readonly"></td>
			</tr>
			<tr>
				<td colspan="2" align="center">
					<input type="submit" value="납부">
				</td>
			</tr>
		</table>
		<br>
		<input type="button" value="돌아가기" onclick="location.href='edit.jsp'">
	</form>
</section>
<%
}
}else {

%>
<section style="position: fixed; top: 120px; width: 100%; text-align: center;">
	<h2>고객정보가 조회되지 않습니다.</h2>
	<br><br>
	<input type="button" value="뒤로가기" onclick="location.href='edit.jsp'">
</section>


<%
}
%>
</body>
</html>
<%@include file="footer.jsp"%>