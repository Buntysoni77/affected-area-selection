<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <title>Pandemic Zone Result 🦠</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>
  <div class="container">
    <h1>🦠 Pandemic Zone Map</h1>
    <p><strong>Total Infection Clusters Detected:</strong> 
       <%= request.getAttribute("result") %></p>
    <hr>

    <%
        char[][] grid = (char[][]) request.getAttribute("grid");
        int[][] map = (int[][]) request.getAttribute("map");
        Random rand = new Random();
        Map<Integer, String> colors = new HashMap<>();
        colors.put(0, "#27ae60");
        for (int i = 1; i <= (int) request.getAttribute("result"); i++) {
            String color = String.format("#%02x%02x%02x", 255, rand.nextInt(70), rand.nextInt(70));
            colors.put(i, color);
        }
    %>

    <table>
      <%
          for (int i = 0; i < grid.length; i++) {
              out.println("<tr>");
              for (int j = 0; j < grid[0].length; j++) {
                  int id = map[i][j];
                  String bg = colors.get(id);
                  String symbol = (grid[i][j] == '1') ? "🦠" : "💚";
                  out.println("<td style='background:" + bg + ";'>" + symbol + "</td>");
              }
              out.println("</tr>");
          }
      %>
    </table>

    <div class="legend">
        <span>🦠 Infected Zone</span>
        <span>💚 Healthy Zone</span>
    </div>

    <br>
    <a href="index.jsp">🔙 Try Again</a>
  </div>
</body>
</html>
