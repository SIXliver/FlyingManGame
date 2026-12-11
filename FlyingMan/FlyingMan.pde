boolean upHeld = false;
boolean downHeld = false;
int score = 0;
int winningScore = 10000;
float progress = score;

Player player;
ArrayList<Obstacle> obstacles;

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
  obstacles = new ArrayList<Obstacle>();
  rectMode(CORNER);
}

void draw() {
  background(199, 229, 240);
  
  player.update();      
  player.display();
  
  if (frameCount % 30 == 0) {
    obstacles.add(new Obstacle (660,random(0,height),random(20,60)));
  }
  for (int i = obstacles.size()-1; i >= 0; i--) {
    obstacles.get(i).update();
    obstacles.get(i).display();
    
    if (obstacles.get(i).position.x + obstacles.get(i).radius < player.position.x && obstacles.get(i).scored == false) {
      score += 100;
      obstacles.get(i).scored = true;
    }
    
    if (obstacles.get(i).position.x + obstacles.get(i).radius < 0) {
      obstacles.remove(i);
    }
  }
  
  fill(160, 183, 193);
  strokeWeight(1);
  stroke(0);
  rect(17, 45, 260, 12);
  
  score = constrain(score, 0, winningScore);
  progress = map(score,0,winningScore,0,260);
  
  fill(39, 150, 108);
  strokeWeight(1);
  stroke(0);
  rect(17, 45, progress, 12);
  
  displayScore();
}

void displayScore(){
  textSize(20);
  fill(0);
  text("Score: " + score + "/" + winningScore, 17, 30);
}
