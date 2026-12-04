// this section handles player 2 (doctor doom)
// arrow keys for movement
// p ,  [ ,  ; , ' for actions

class player2 {
  
// input actions
boolean P2light; //  if you're doing a light attack or not
boolean P2heavy; //  if you're doing a heavy attack
boolean P2special; //  if you're doing a special or not
boolean P2specialCooldown; // is the special on cooldown? 
boolean P2guarding; // checking if you're guarding or not; if true, don't take damage from specific hits in specific states
boolean P2taunting; // is the player taunting? if true 
boolean P2tauntSuccess; // if the player taunted successfully, they gain a damage buff for a bit

// movement states
boolean P2inAir; // checking if you're in the air or not
boolean P2right; // are you facing right? y/n
boolean P2left; // are you facing left? y/n
boolean P2crouching; // are you pressing down? y/n
boolean P2jumped; // did the player jump? y/n

// round function states
boolean P2hurt; // is the player getting hit? if true, and not guarding, lose health
boolean P2hitting; // is the player beating someone's ass right now? y/n
boolean P2knocked; // did the player just get slumped? y/n
boolean P2winstate; // is the player the winner? y/n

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
