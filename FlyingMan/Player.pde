class Player {
  float x;
  float y;

  Player(float startX, float startY) {
    x = startX;
    y = startY;
  }

  void update() {
  }

  void display() {
    noStroke();
    
    fill(211,59,59);
    triangle(x-10,y-15,x-35,y+25,x-10,y+15);
    
    fill(50,101,181);
    rect(x-10,y-15,20,30);
    
    fill(235,196,160);
    circle(x,y-25,20);
  }
}
