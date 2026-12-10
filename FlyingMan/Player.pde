class Player {
PVector position;
PVector velocity;
PVector acceleration;

  Player(float startX, float startY) {
    position = new PVector(startX, startY);
    velocity = new PVector(0, 0);
    acceleration = new PVector(0, 0);
  }

  void update() {
    if (upHeld && !downHeld) {
      acceleration.y = -0.8;
    } 
    else if (downHeld && !upHeld) {
      acceleration.y = 0.8;
    }
    else {
      acceleration.y = 0;
    }
    
    velocity.add(acceleration);
    
    velocity.mult(0.85);
    velocity.limit(6);
    
    position.add(velocity);
    position.y = constrain(position.y,35,385);
  }

  void display() {
    noStroke();
    
    fill(211,59,59);
    triangle(position.x-10,position.y-15,position.x-35,position.y+25,position.x-10,position.y+15);
    
    fill(50,101,181);
    rect(position.x-10,position.y-15,20,30);
    
    fill(235,196,160);
    circle(position.x,position.y-25,20);
  }
}
