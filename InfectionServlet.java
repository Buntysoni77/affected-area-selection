package com.pandemic;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class InfectionServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String input = request.getParameter("gridInput");
        if (input == null || input.trim().isEmpty()) {
            request.setAttribute("error", "Please enter the infection grid data.");
            request.getRequestDispatcher("index.jsp").forward(request, response);
            return;
        }

        // Split input rows like "11000,01010,00100"
        String[] rows = input.trim().split(",");
        int n = rows.length;
        int m = rows[0].length();
        char[][] grid = new char[n][m];

        for (int i = 0; i < n; i++) {
            grid[i] = rows[i].toCharArray();
        }

        int[][] clusterMap = InfectionLogic.markClusters(grid);

        int clusterCount = 0;
        for (int[] row : clusterMap)
            for (int val : row)
                if (val > clusterCount) clusterCount = val;

        request.setAttribute("grid", grid);
        request.setAttribute("map", clusterMap);
        request.setAttribute("result", clusterCount);

        request.getRequestDispatcher("result.jsp").forward(request, response);
    }
}
