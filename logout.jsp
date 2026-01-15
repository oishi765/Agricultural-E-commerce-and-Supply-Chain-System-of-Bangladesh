<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    session.invalidate(); // সেশন ডিলেট করে দিবে
    response.sendRedirect("login.jsp"); // এরপর লগইন পেজে পাঠিয়ে দিবে (আপনার লগইন পেজের নাম দিন)
%>