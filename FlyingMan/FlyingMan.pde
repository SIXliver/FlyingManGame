Player player;

void setup() {
  size(600, 400);
  player = new Player(120, 200);
}

void draw() {
  background(199, 229, 240);
  player.update();      
  player.display();
}
