boolean upHeld = false;
boolean downHeld = false;

Player player;
Obstacle obstacle;

void keyPressed() {
  if (keyCode == DOWN) {
    downHeld = true;
  }
  
  if (keyCode == UP) {
    upHeld = true;
  }
}

void keyReleased() {
  if (keyCode == DOWN) {
    downHeld = false;
  }
  if (keyCode == UP) {
    upHeld = false;
  }
}

void setup() {
  size(600, 400);
  player = new Player(120, 200);
  obstacle = new Obstacle(600, 200, 40);
}

void draw() {
  background(199, 229, 240);
  player.update();      
  player.display();
  obstacle.update();
  obstacle.display();
}
