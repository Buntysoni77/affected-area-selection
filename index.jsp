<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Pandemic Zone Detection</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>
  <div class="container">
    <h1>🧬 Pandemic Zone Detection System</h1>
    <p>Click on the boxes below to mark infected 🦠 or healthy 💚</p>

  <form action="detect" method="post">
    <textarea name="gridInput" rows="5" cols="30" placeholder="Enter infection grid (e.g., 11000,01010,00100)"></textarea>
    <br><br>
    <input type="submit" value="Detect Pandemic Zones">
</form>
  </div>

  <script>
    const gridSize = 5;
    const gridEl = document.getElementById('grid');
    const gridData = Array(gridSize).fill().map(() => Array(gridSize).fill(0));

    for (let i = 0; i < gridSize; i++) {
      for (let j = 0; j < gridSize; j++) {
        const cell = document.createElement('div');
        cell.className = 'cell healthy';
        cell.textContent = '💚';
        cell.onclick = () => {
          gridData[i][j] = gridData[i][j] === 0 ? 1 : 0;
          cell.className = gridData[i][j] ? 'cell infected' : 'cell healthy';
          cell.textContent = gridData[i][j] ? '🦠' : '💚';
        };
        gridEl.appendChild(cell);
      }
    }

    document.getElementById('gridForm').onsubmit = function() {
      const gridString = gridData.map(r => r.join('')).join(',');
      document.getElementById('gridInput').value = gridString;
    };
  </script>
</body>
</html>
