// this section handles player 2 (doctor doom)
// arrow keys for movement
// p ,  [ ,  ; , ' for actions



class player2 {
  
boolean inAir; // checking if you're in the air or not
boolean punching; // checking if you're punching or not
boolean kicking; // checking if you're kicking or not
boolean guarding; // checking if you're guarding or not 
  
  PVector p2location;
  PVector p2velocity;
  player2() {
    p2location = new PVector(600, 600);
    p2velocity = new PVector(0, 0);
  }

  void update() {
    p2location.add(p2velocity);
  }

  void display() {
    ellipse(p2location.x, p2location.y, 16, 16);
  }

  void movement() {
    if (keyPressed) {
      if (keyCode == RIGHT) { 
        // moving right
        p2velocity.x = 5; 
    } else if (keyCode == LEFT) {
        // moving left
        p2velocity.x = -5;
    } else if (keyCode == UP) {
        // going up
        p2velocity.y = -5;  
        }     
    } else { // stopping movement when nothing pressed
      p2velocity.x = 0;
      p2velocity.y = 0;
  }
}
}
