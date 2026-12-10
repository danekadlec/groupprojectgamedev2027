class Dinosaur {

  float x, y;
  float w, h; 
  float speed;
  int health;
  int maxHealth;
  boolean isDead;
  boolean wasHitThisSwing = false;
  Gif avgDino;

  Dinosaur(float x, float y, Gif avgDino_primitivehunters) {
    this.x = x;
    this.y = y;
    this.w = 80; 
    this.h = 120; 
    this.speed = -2.0;
    this.health = 200;
    this.maxHealth = 200;
    this.isDead = false;
    this.avgDino = avgDino_primitivehunters;
  }

  void display() {
    imageMode(CORNER);
    if (avgDino != null) {
      image(avgDino, x, y, w, h);
    } else {
      fill(34, 139, 34);
      rect(x, y, w, h);
    }

  
    fill(50);
    rect(x + 10, y - 12, w - 20, 6);
    fill(0, 220, 80);
    float hpBar = map(health, 0, maxHealth, 0, w - 20);
    rect(x + 10, y - 12, hpBar, 6);
  }

  void move() {
    x += speed;
    if (x > width - w || x < 0) {
      speed *= -1;
    }
  }

  void takeDamage(int damage) {
    health -= damage;
    if (health <= 0) {
      isDead = true;
    }
  }


  boolean checkCollision(Caveman c) {
    float dinoCenterX = x + w / 2;
    float dinoCenterY = y + h / 2;
    float cavemanCenterX = c.playerX + c.CavemanWidth / 2;
    float cavemanCenterY = c.playerY + c.CavemanHeight / 2;

    float d = dist(dinoCenterX, dinoCenterY, cavemanCenterX, cavemanCenterY);
    return d < 35;
  }


  boolean checkAttackHit(float ax, float ay, float aw, float ah) {
    return (x < ax + aw &&
            x + w > ax &&
            y < ay + ah &&
            y + h > ay);
  }
}
