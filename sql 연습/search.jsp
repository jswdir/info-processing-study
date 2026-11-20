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
<section style="position: fixed;  top: 120px; width: 100%; text-align: center;">
    <form action="searchList.jsp" style="display: inline-block;">
    <h3>상품매출조회</h3>
    	<table border="1">
    		<tr>
    			<th>상품코드</th>
    			<td><input type="text" name="pcode"></td>
    			<td>예)C001~C004</td>
    		</tr>
    		<tr>
    			<td colspan="3">
    				<input type="submit" value="조회">
    			</td>
    		</tr>
    	</table>
    </form>
</section>
</body>
</html>
<%@include file="footer.jsp" %>