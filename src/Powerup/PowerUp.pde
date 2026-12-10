class PowerUp {

  float x, y;
  float speed;
  char type;
  boolean isHit;

  PowerUp(float x, float y, char type) {
    this.x = x;
    this.y = y;
    this.speed = 2.0;
    this.type = type;
    this.isHit = false;
  }

  void display() {
    if (type == 'H') {
      fill(50, 230, 80); 
    } else {
      fill(50, 200, 255); 
    }
    stroke(255);
    strokeWeight(2);
    ellipse(x, y, 26, 26);
    noStroke();

    fill(0);
    textAlign(CENTER, CENTER);
    textSize(14);
    text(type == 'H' ? "+" : "S", x, y - 1);
  }

  void move() {
    y += speed;
    if (y > height - 13 || y < 13) {
      speed *= -1;
    }
  }

  boolean checkCollision(float targetX, float targetY, float radius) {
    float distance = dist(x, y, targetX, targetY);
    if (distance < 13 + radius) {
      isHit = true;
      return true;
    }
    return false;
  }
}
