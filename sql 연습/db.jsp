<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
	Connection con = null;
	PreparedStatement pstmt = null;
	ResultSet rs = null;

    String url ="jdbc:oracle:thin:@localhost:1521:xe";
    String user ="system";
    String password ="1234";
    Class.forName("oracle.jdbc.OracleDriver");
    con = DriverManager.getConnection(url, user, password);
 	if(con != null) System.out.println("db ok");
 	else System.out.println("fail");
%>