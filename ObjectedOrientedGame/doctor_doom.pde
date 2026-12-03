// this section handles player 2 (doctor doom)
// arrow keys for movement
// p ,  [ ,  ; , ' for actions



class player2 {
  
boolean P2inAir; // checking if you're in the air or not
boolean P2punching; // checking if you're punching or not
boolean P2kicking; // checking if you're kicking or not
boolean P2guarding; // checking if you're guarding or not
boolean P2right; // are you facing right? y/n
boolean P2left; // are you facing left? y/n
boolean P2jumped; // did the player jump?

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
