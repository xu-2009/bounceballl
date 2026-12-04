// Computer Programming 1 A1: screen manager and score panel.
// AI assistance: ChatGPT helped draft this integration; review and test it.
char screen = 's'; // start, play, win, game over
int score = 0;
int targetScore = 3;
int playStartedAt = 0;
int secondsLeft = 5;
Ball ball;
PGraphics outcomeImage;

void setup() {
  size(800, 600);
  ball = new Ball();
  outcomeImage = createGraphics(160, 160);
  outcomeImage.beginDraw();
  outcomeImage.background(20, 38, 65, 0);
  outcomeImage.noStroke();
  outcomeImage.fill(255, 204, 89);
  outcomeImage.ellipse(80, 75, 125, 125);
  outcomeImage.fill(20, 38, 65);
  outcomeImage.ellipse(80, 75, 54, 54);
  outcomeImage.endDraw();
}

void draw() {
  background(20, 38, 65);
  switch (screen) {
  case 's': drawStart(); break;
  case 'p': drawPlay(); break;
  case 'w': drawWin(); break;
  case 'g': drawGameOver(); break;
  }
}

void drawStart() {
  textAlign(CENTER, CENTER);
  fill(255, 204, 89);
  textSize(48);
  text("BOUNCEBALL", width/2, 180);
  fill(255);
  textSize(24);
  text("Click the moving ball 3 times in 5 seconds", width/2, 265);
  drawButton("SPACE OR CLICK TO START", 390);
}

void drawPlay() {
  int elapsed = millis() - playStartedAt;
  secondsLeft = max(0, ceil((5000 - elapsed) / 1000.0f));
  if (elapsed >= 5000) {
    screen = 'g';
    return;
  }
  ball.move();
  ball.display();
  drawScorePanel();
  fill(215, 230, 245);
  textAlign(CENTER, CENTER);
  textSize(20);
  text("Click the blue ball while it moves", width/2, 530);
}

void drawScorePanel() {
  noStroke();
  fill(35, 60, 91);
  rect(20, 18, width-40, 84, 18);
  fill(255);
  textSize(24);
  textAlign(LEFT, CENTER);
  text("Score: " + score + " / " + targetScore, 44, 60);
  textAlign(RIGHT, CENTER);
  fill(secondsLeft <= 2 ? color(255, 135, 125) : color(111, 224, 210));
  text("Time: " + secondsLeft + "s", width-44, 60);
}

void drawWin() {
  drawConclusion("YOU WIN!", "You caught the ball!", color(111, 224, 210));
}

void drawGameOver() {
  drawConclusion("TIME'S UP", "Try to catch the ball again.", color(255, 169, 111));
}

void drawConclusion(String title, String subtitle, int accent) {
  imageMode(CENTER);
  image(outcomeImage, width/2, 185);
  imageMode(CORNER);
  fill(accent);
  textAlign(CENTER, CENTER);
  textSize(48);
  text(title, width/2, 315);
  fill(255);
  textSize(23);
  text(subtitle, width/2, 370);
  text("Final score: " + score + " / " + targetScore, width/2, 415);
  drawButton("SPACE OR CLICK TO REPLAY", 505);
}

void drawButton(String label, float y) {
  rectMode(CENTER);
  noStroke();
  fill(73, 208, 197);
  rect(width/2, y, 355, 62, 16);
  fill(20, 38, 65);
  textAlign(CENTER, CENTER);
  textSize(20);
  text(label, width/2, y-2);
  rectMode(CORNER);
}

void startPlay() {
  score = 0;
  secondsLeft = 5;
  ball.reset();
  playStartedAt = millis();
  screen = 'p';
}

void keyPressed() {
  if (key == ' ' && screen != 'p') startPlay();
}

void mousePressed() {
  if (screen == 's' || screen == 'w' || screen == 'g') {
    startPlay();
  } else if (screen == 'p' && millis() - playStartedAt < 5000) {
    if (ball.contains(mouseX, mouseY)) {
      score++;
      if (score >= targetScore) screen = 'w';
    }
  }
}
