<%@ page import="java.util.*" %>
<%
  int productId = Integer.parseInt(request.getParameter("productId"));
  Map<Integer, Map<String, Object>> cart = (Map<Integer, Map<String, Object>>) session.getAttribute("cart");
  if (cart != null) { cart.remove(productId); session.setAttribute("cart", cart); }
  response.sendRedirect("cart.jsp");
%>
