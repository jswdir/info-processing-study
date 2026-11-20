<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
	//1.파라미터저장(7개)
	String sid = request.getParameter("sid");
	String subcode = request.getParameter("subcode");
	String midscore = request.getParameter("midscore");
	String finalscore = request.getParameter("finalscore");
	String attend = request.getParameter("attend");
	String report = request.getParameter("report");
	String etc = request.getParameter("etc");
	//2.데이터베이스 명령(tbl_score-테이블에 추가)
	String sql = "insert into TBL_SCORE_202210 values(?,?,?,?,?,?,?)";
	pstmt = con.prepareStatement(sql);
	pstmt.setString(1, sid);
	pstmt.setString(2, subcode);
	pstmt.setString(3, midscore);
	pstmt.setString(4, finalscore);
	pstmt.setString(5, attend);
	pstmt.setString(6, report);
	pstmt.setString(7, etc);
	// int cnt = pstmt.executeUpdate();
	// if(cnt > 0) System.out.print("insert ok");
	//3.페이지 이동(index.jsp or register.jsp)
	response.sendRedirect("index.jsp");
%>
</body>
</html>