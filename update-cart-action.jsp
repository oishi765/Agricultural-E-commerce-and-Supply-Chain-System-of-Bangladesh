<%@ page import="java.util.*" %>
<%
  Map<Integer,Integer> cart = (Map<Integer,Integer>) session.getAttribute("cart");
  if (cart == null) cart = new LinkedHashMap<>();
  String sid = request.getParameter("productId");
  String op = request.getParameter("op");
  String sqty = request.getParameter("quantity");
  try {
    int pid = Integer.parseInt(sid);
    int qty = 1;
    try { qty = Integer.parseInt(sqty); } catch(Exception e){}
    if ("increase".equals(op)) {
      cart.put(pid, cart.getOrDefault(pid,0) + 1);
    } else if ("decrease".equals(op)) {
      int cur = cart.getOrDefault(pid, 1);
      cur = Math.max(1, cur - 1);
      cart.put(pid, cur);
    } else {
      // direct set from input
      cart.put(pid, Math.max(1, qty));
    }
  } catch(Exception e) {}
  session.setAttribute("cart", cart);
  response.sendRedirect("cart.jsp");
%>
