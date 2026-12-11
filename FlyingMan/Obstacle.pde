class Obstacle {
PVector position;
PVector velocity;
PVector acceleration;
float radius;
boolean scored = false;

  Obstacle(float startX, float startY, float startRadius) {
    position = new PVector(startX, startY);
    velocity = new PVector(-8, 0);
    acceleration = new PVector(0, 0);
    radius = startRadius;
  }

  void update() {
    velocity.add(acceleration);
    position.add(velocity);
  }
  
  void display() {
    noStroke();
    fill(128,128,128);
    circle(position.x, position.y, radius*2);
  }
}
