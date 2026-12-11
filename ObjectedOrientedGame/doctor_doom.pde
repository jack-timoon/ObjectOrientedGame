// this section handles player 2 (doctor doom)
// arrow keys for movement
// p ,  [ ,  ; , ' for actions

int P2frameDelay = 0;
int P2frameState = 0;
     
int P2idleframes = 8; // frames in P2's idle anim
//int P2idleP2frameState = 0; // frame start
int P2GHframes = 3; // frames in P2's ground heavy 
int P2LHframes = 10; // frames in his low heavy 
int P2walkframe = 9; // frames in his walk cycle

PImage[] P2idle = new PImage[P2idleframes];
PImage[] P2walk = new PImage[P2walkframe];
PImage[] P2gh = new PImage[P2GHframes];
PImage[] P2lh = new PImage[P2LHframes];
PImage P2crouch;

// input actions
boolean P2light; //  if you're doing a light attack or not
boolean P2heavy; //  if you're doing a heavy attack
boolean P2special; //  if you're doing a special or not
boolean P2specialCooldown; // is the special on cooldown? 
boolean P2guarding; // checking if you're guarding or not; if true, don't take damage from specific hits in specific states
boolean P2taunting; // is the player taunting? if true 
boolean P2tauntSuccess; // if the player taunted successfully, they gain a damage buff for a bit

boolean p2idle = true; // is P2 receiving any input at all?

// movement states
int P2direction = 1; // sprite facing which: if it's 1, you face left, if it's -1 you face right
boolean P2inAir; // checking if you're in the air or not
boolean P2right; // are you facing right? y/n
boolean P2left; // are you facing left? y/n
boolean P2up; // is the player aiming up? y/n
boolean P2crouching; // are you pressing down? y/n
boolean P2jumped; // did the player jump? y/n

// round function states
boolean P2hurt; // is the player getting hit? if true, and not guarding, lose health
boolean P2hitting; // is the player beating someone's ass right now? y/n
boolean P2knocked; // did the player just get slumped? y/n
boolean P2winstate; // is the player the winner? y/n
boolean P2touching; // are they colliding right now


class player2 {
  PVector P2location;
  PVector P2velocity;
  PVector P2acceleration;
  
  player2() {
    P2location = new PVector(900, 900);
    P2velocity = new PVector(0, 0);
  }

  void update() {
    println("P2 direction is: " +P2direction);
    println("P2 x velocity is: " +P2velocity.x);
    P2location.add(P2velocity);
    
        if (P2location.y < floor) { // if you're not on the ground, you're in the air
      P2inAir = true;
    }
    if (P2location.y == floor) {
      P1inAir = false;
    }
    
  }

  void display() {
    ellipse(P2location.x, P2location.y, 16, 16);
    P2frameDelay = P2frameDelay +1;
     
    if (p2idle == true){ // display doom's idle anim
   
    //println("the idle animation is at frame " + P2frameState);
    pushMatrix();
    scale(P2direction,1);
    imageMode(CENTER);
    image(P2idle[P2frameState], (P2location.x * P2direction), P2location.y, 200,200);
    popMatrix();
    
    //println("the P2 idle animation frame delay is at " + (P2frameDelay));
    
    if(P2frameDelay > 4){
      P2frameState = P2frameState + 1;
      P2frameDelay = 0;
    }
    if(P2frameState >= 7) {
      P2frameState = 0;
    }
    }
    
    if (P2left == true && p2idle == false && P2crouching == false) { // walk left
    //println("the P2 animation is at " + (P2frameState));
    imageMode(CENTER);
    image(P2walk[P2frameState], (P2location.x * P2direction), P2location.y, 200,200);
    
    if (P2frameDelay > 4){
      P2frameState = P2frameState + 1;
      P2frameDelay = 0;
    }
    if(P2frameState >= 8) {
      P2frameState = 0;
    }
    
    }
     if (P2right == true && p2idle == false && P2crouching == false) { // walk right
    //println("the P2 animation is at " + (P2frameState));
    pushMatrix();
    scale(-1,1);
    imageMode(CENTER);
    image(P2walk[P2frameState], (P2location.x * P2direction), P2location.y, 200,200);
    popMatrix();
    
    if (P2frameDelay > 4){
      P2frameState = P2frameState + 1;
      P2frameDelay = 0;
    }
    if(P2frameState >= 8) {
      P2frameState = 0;
    }
     }
     
     if (P2crouching == true) { // crouching
      pushMatrix();
    scale((P2direction),1);
    imageMode(CENTER);
    image(P2crouch, (P2location.x * P2direction), P2location.y, 200,220);
    popMatrix();
      
  }
  }
  
  void movement() {
   if(P2direction == 1 && P2left == true && P2crouching == false) {
     P2velocity.x = -5;
     
     if(P2location.x <= 100 && P2left == true)
     // left border
     P2velocity.x = 0;
     
   } if(P2direction == -1 && P2right == true){
     P2velocity.x = 5;
     if(P2location.x >= 1200 && P2right == true)
     // right border
     P2velocity.x = 0;
   } if(p2idle == true || P2crouching == true){
     P2velocity.x = 0;
  }
  }
  

     void gravity() {
  constrain(P2location.y, 0, floor);
  if (P2location.y < floor){
    P2velocity.y = P2velocity.y + 0.5;
  }
  if (P2location.y > floor) {
    P2location.y = floor;
  }
}
}
