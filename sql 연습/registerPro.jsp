<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@include file="db.jsp" %>
<%
String custno = request.getParameter("custno");
String custname = request.getParameter("custname");
String gender = request.getParameter("gender");
String phone = request.getParameter("phone");
String joindate = request.getParameter("joindate");
String grade = request.getParameter("grade");

String sql = "insert into tbl_member_202603 values(?,?,?,?,?,?)";
pstmt = con.prepareStatement(sql);
pstmt.setString(1, custno);
pstmt.setString(2, custname);
pstmt.setString(3, gender);
pstmt.setString(4, phone);
pstmt.setString(5, joindate);
pstmt.setString(6, grade);
%>