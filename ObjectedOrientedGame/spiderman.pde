// this section handles player 1 (spider-man)
// WASD for movement
// r, t, f, g for action
// 3 for taunt
int p1frameDelay = 0;
int p1frameState = 0;
int SMidleframes = 8; // frames in p1's idle anim
//int SMidleframeState = 0; // frame start
int SMGHframes = 3; // frames in p1's ground heavy 
int SMLHframes = 10; // frames in his low heavy 
int SMwalkframe = 12; // frames in his walk cycle

PImage[] SMidle = new PImage[SMidleframes];
PImage[] SMwalk = new PImage[SMwalkframe];
PImage[] SMgh = new PImage[SMGHframes];
PImage[] SMlh = new PImage[SMLHframes];
PImage p1crouch;

// input actions
boolean P1light; //  if you're doing a light attack or not
boolean P1heavy; //  if you're doing a heavy attack
boolean P1special; //  if you're doing a special or not
boolean P1specialCooldown; // is the special on cooldown? 
boolean P1guarding; // checking if you're guarding or not; if true, don't take damage from specific hits in specific states
boolean P1taunting; // is the player taunting? if true 
boolean P1tauntSuccess; // if the player taunted successfully, they gain a damage buff for a bit

boolean P1idle = true; // is P1 receiving any input at all?

// movement states
int P1direction = -1; // sprite facing which: if it's 1, you face left, if it's -1 you face right
boolean P1inAir; // checking if you're in the air or not
boolean P1right; // are you facing right? y/n
boolean P1left; // are you facing left? y/n
boolean P1up; // is the player aiming up? y/n
boolean P1crouching; // are you pressing down? y/n
boolean P1jumped; // did the player jump? y/n

// round function states
boolean P1hurt; // is the player getting hit? if true, and not guarding, lose health
boolean P1hitting; // is the player beating someone's ass right now? y/n
boolean P1knocked; // did the player just get slumped? y/n
boolean P1winstate; // is the player the winner? y/n
boolean P1touching; // are they colliding right now


class player1 {
  PVector p1location;
  PVector p1velocity;
  PVector p1acceleration;
  
  player1() {
    p1location = new PVector(400, 900);
    p1velocity = new PVector(0, 0);
    p1acceleration = new PVector(0,0);
    
  }

  void update() {
    println("your direction is: " +P1direction);
    println("your x velocity is: " +p1velocity.x);
    println("your y velocity is: " +p1velocity.y);
    println("your acceleration is: " +p1acceleration);
    constrain(p1acceleration.y, -12, 12);
    p1velocity.add(p1acceleration);
    p1location.add(p1velocity);
    
    if (p1location.y < floor) { // if you're not on the ground, you're in the air
      P1inAir = true;
    }
    if (p1location.y == floor) {
      P1inAir = false;
      P1jumped = false;
    }
    
  }
  
  void hitbox() {
    rectMode(CENTER);
    if(P1idle == true) {
    rect(p1location.x,p1location.y, 180, 185);
    }
  //  if (P1);
    
  }
  

  void display() {
    ellipse(p1location.x, p1location.y, 16, 16);
    p1frameDelay = p1frameDelay +1;
     
    if (P1idle == true){ // display spider-man's idle anim
   
    //println("the idle animation is at frame " + p1frameState);
    pushMatrix();
    scale(P1direction,1);
    imageMode(CENTER);
    image(SMidle[p1frameState], (p1location.x * P1direction), p1location.y, 200,200);
    popMatrix();
    
    //println("the idle animation frame delay is at " + (p1frameDelay));
    
    if(p1frameDelay > 4){
      p1frameState = p1frameState + 1;
      p1frameDelay = 0;
    }
    if(p1frameState >= 7) {
      p1frameState = 0;
    }
    }
    
    if (P1left == true && P1idle == false && P1crouching == false) { // walk left
    //println("the animation is at " + (p1frameState));
    imageMode(CENTER);
    image(SMwalk[p1frameState], (p1location.x * P1direction), p1location.y, 200,200);
    
    if (p1frameDelay > 4){
      p1frameState = p1frameState + 1;
      p1frameDelay = 0;
    }
    
    if (p1frameState >= 11) {
      p1frameState = 0;
    }
    
    }
     if (P1right == true && P1idle == false && P1crouching == false) { // walk right
    println("the animation is at " + (p1frameState));
    pushMatrix();
    scale(-1,1);
    imageMode(CENTER);
    image(SMwalk[p1frameState], (p1location.x * P1direction), p1location.y, 200,200);
    popMatrix();
    
    if (p1frameDelay > 4){
      p1frameState = p1frameState + 1;
      p1frameDelay = 0;
    }
    if(p1frameState >= 11) {
      p1frameState = 0;
    }
     }
     
     if (P1crouching == true && P1inAir == false) { // crouching
      pushMatrix();
    scale((P1direction),1);
    imageMode(CENTER);
    image(p1crouch, (p1location.x * P1direction), p1location.y, 200,200);
    popMatrix();
      
  }
  }
  
  void movement() {
   if(P1direction == 1 && P1left == true && P1crouching == false) {
     p1velocity.x = -5;
     
     if(p1location.x <= 100 && P1left == true)
     // left border
     p1velocity.x = 0;
     
   } if(P1direction == -1 && P1right == true){
     p1velocity.x = 5;
     
     if(p1location.x >= 1200 && P1right == true)
     // right border
     p1velocity.x = 0;
     
   } if(P1idle == true || P1crouching == true){
     p1velocity.x = 0;
  } if ((key == 'f' || key == 'F') && (P1jumped == false || P1inAir == false)){
    p1acceleration.y = -3;
  }
  }

     void gravity() {
  constrain(p1location.y, 0, floor);
  if (p1location.y < floor){
    p1velocity.y = p1velocity.y + 1;
    if (p1acceleration.y != 0){
    p1acceleration.y = p1acceleration.y + 1;
    if (p1acceleration.y >= 0) {
      p1acceleration.y = p1acceleration.y - 1;
    }
    }
    
  }
  if (p1location.y > floor) {
    p1location.y = floor;
  } 
  if (p1location.y < 800) {
    p1acceleration.y = 0;
}
}
}



  
    
