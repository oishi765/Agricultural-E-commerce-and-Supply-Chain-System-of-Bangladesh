<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // বর্তমান সেশনটিকে শেষ বা অবৈধ করে দেওয়া হচ্ছে
    session.invalidate();

    // ব্যবহারকারীকে লগইন পেজে ফেরত পাঠানো হচ্ছে
    // *** "login.jsp" এর জায়গায় আপনার আসল লগইন পেজের নাম দিন ***
    response.sendRedirect("login.jsp");
%>