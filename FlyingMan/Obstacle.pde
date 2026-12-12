//this is me making my obstacle class
class Obstacle {
PVector position;
PVector velocity;
PVector acceleration;
float radius;
boolean scored = false;
//the boolean above this is for the scoring system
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
  //in the display() we gotta mult the radius by 2 cause we need a diameter to draw a circle not a radius
  void display() {
    noStroke();
    fill(128,128,128);
    circle(position.x, position.y, radius*2);
  }
}
