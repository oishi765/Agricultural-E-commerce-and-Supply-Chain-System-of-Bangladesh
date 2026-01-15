<%@ page import="java.util.*" %>
<%
  request.setCharacterEncoding("UTF-8");
  int productId = Integer.parseInt(request.getParameter("productId"));
  String productName = request.getParameter("productName");
  double productPrice = Double.parseDouble(request.getParameter("productPrice"));
  int quantity = 1;
  try { quantity = Integer.parseInt(request.getParameter("quantity")); } catch(Exception e){}

  Map<Integer, Map<String, Object>> cart = (Map<Integer, Map<String, Object>>) session.getAttribute("cart");
  if (cart == null) cart = new LinkedHashMap<>();

  if (cart.containsKey(productId)) {
    Map<String,Object> item = cart.get(productId);
    int cur = (int) item.get("quantity");
    item.put("quantity", cur + quantity);
  } else {
    Map<String,Object> item = new HashMap<>();
    item.put("name", productName);
    item.put("price", productPrice);
    item.put("quantity", quantity);
    cart.put(productId, item);
  }

  session.setAttribute("cart", cart);
  response.sendRedirect("cart.jsp");
%>
