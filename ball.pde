class Ball {
  float x, y, speed, radius;

  Ball() {
    radius = 32;
    reset();
  }

  void reset() {
    x = 100;
    y = height/2;
    speed = 4;
  }

  void move() {
    x += speed;
    if (x >= width-radius) {
      x = width-radius;
      speed = -speed;
    }
    if (x <= radius) {
      x = radius;
      speed = -speed;
    }
  }

  void display() {
    noStroke();
    fill(0, 150, 255, 55);
    ellipse(x, y, radius*3, radius*3);
    fill(0, 150, 255);
    ellipse(x, y, radius*2, radius*2);
  }

  boolean contains(float px, float py) {
    return dist(px, py, x, y) <= radius;
  }
}
