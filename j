<!DOCTYPE html>
<html>
<head>
  <title>Click the Target</title>
  <style>
    body {
      text-align: center;
      font-family: Arial, sans-serif;
      background: #111;
      color: white;
    }
    #gameArea {
      width: 600px;
      height: 400px;
      border: 2px solid white;
      margin: 20px auto;
      position: relative;
      background: #222;
    }
    #target {
      width: 50px;
      height: 50px;
      background: red;
      position: absolute;
      cursor: pointer;
    }
  </style>
</head>
<body>

<h1>Click the Target</h1>
<p>Score: <span id="score">0</span></p>
<p>Time Left: <span id="time">30</span>s</p>

<div id="gameArea">
  <div id="target"></div>
</div>

<script>
  let score = 0;
  let timeLeft = 30;

  const target = document.getElementById("target");
  const gameArea = document.getElementById("gameArea");
  const scoreText = document.getElementById("score");
  const timeText = document.getElementById("time");

  function moveTarget() {
    const maxX = gameArea.clientWidth - 50;
    const maxY = gameArea.clientHeight - 50;

    target.style.left = Math.random() * maxX + "px";
    target.style.top = Math.random() * maxY + "px";
  }

  target.onclick = () => {
    score++;
    scoreText.textContent = score;
    moveTarget();
  };

  moveTarget();

  const timer = setInterval(() => {
    timeLeft--;
    timeText.textContent = timeLeft;

    if (timeLeft <= 0) {
      clearInterval(timer);
      target.style.display = "none";
      alert("Game Over! Your score: " + score);
    }
  }, 1000);
</script>

</body>
</html>
