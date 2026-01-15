<%@ page import="java.util.*" %>
<%
  request.setCharacterEncoding("UTF-8");
  int productId = Integer.parseInt(request.getParameter("productId"));
  String op = request.getParameter("op"); // increase | decrease | set
  Map<Integer, Map<String, Object>> cart = (Map<Integer, Map<String, Object>>) session.getAttribute("cart");
  if (cart != null && cart.containsKey(productId)) {
    Map<String,Object> item = cart.get(productId);
    int qty = (int) item.get("quantity");
    if ("increase".equals(op)) qty++;
    else if ("decrease".equals(op)) { if (qty>1) qty--; else { cart.remove(productId); session.setAttribute("cart", cart); response.sendRedirect("cart.jsp"); return; } }
    else {
      try { qty = Integer.parseInt(request.getParameter("quantity")); if (qty < 1) { cart.remove(productId); session.setAttribute("cart", cart); response.sendRedirect("cart.jsp"); return; } } catch(Exception e){}
    }
    item.put("quantity", qty);
    session.setAttribute("cart", cart);
  }
  response.sendRedirect("cart.jsp");
%>
