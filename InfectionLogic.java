package com.pandemic;

public class InfectionLogic {

    public static int[][] markClusters(char[][] grid) {
        int rows = grid.length;
        int cols = grid[0].length;
        boolean[][] visited = new boolean[rows][cols];
        int[][] clusterMap = new int[rows][cols];
        int clusterId = 0;

        for (int i = 0; i < rows; i++) {
            for (int j = 0; j < cols; j++) {
                if (grid[i][j] == '1' && !visited[i][j]) {
                    clusterId++;
                    dfs(grid, visited, clusterMap, i, j, clusterId);
                }
            }
        }
        return clusterMap;
    }

    private static void dfs(char[][] grid, boolean[][] visited, int[][] map, int r, int c, int id) {
        int rows = grid.length;
        int cols = grid[0].length;

        if (r < 0 || c < 0 || r >= rows || c >= cols || visited[r][c] || grid[r][c] == '0')
            return;

        visited[r][c] = true;
        map[r][c] = id;

        dfs(grid, visited, map, r + 1, c, id);
        dfs(grid, visited, map, r - 1, c, id);
        dfs(grid, visited, map, r, c + 1, id);
        dfs(grid, visited, map, r, c - 1, id);
    }
}
