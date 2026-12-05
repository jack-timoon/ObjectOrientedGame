// this section handles player 1 (spider-man)
// WASD for movement
// r, t, f, g for action
// 3 for taunt
int p1frameDelay = 0;
int frameState = 0;
     
int SMidleframes = 8; // frames in p1's idle anim
//int SMidleframeState = 0; // frame start
int SMGHframes = 3; // frames in p1's ground heavy 
int SMLHframes = 10; // frames in his low heavy 
int SMwalkframe = 12; // frames in his walk cycle

PImage[] SMidle = new PImage[SMidleframes];
PImage[] SMwalk = new PImage[SMwalkframe];
PImage[] SMgh = new PImage[SMGHframes];
PImage[] SMlh = new PImage[SMLHframes];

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
int P1direction = 1; // sprite facing which 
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



class player1 {
  PVector p1location;
  PVector p1velocity;
  player1() {
    p1location = new PVector(400, 600);
    p1velocity = new PVector(0, 0);
  }

  void update() {
    println("your direction is: " +P1direction);
    p1location.add(p1velocity);
  }

  void display() {
    ellipse(p1location.x, p1location.y, 16, 16);
    p1frameDelay = p1frameDelay +1;
     
    if (P1idle == true){ // display spider-man's idle anim
   
   
    //println("the idle animation is at frame " + frameState);
    pushMatrix();
    scale(P1direction,1);
    imageMode(CENTER);
    image(SMidle[frameState], (p1location.x * P1direction), p1location.y, 200,200);
    popMatrix();
    
    println("the idle animation frame delay is at " + (p1frameDelay));
    
    if(p1frameDelay > 4){
      frameState = frameState + 1;
      p1frameDelay = 0;
    }
    if(frameState >= 7) {
      frameState = 0;
    }
    }
    
    if (P1left == true && P1idle == false) { // walk left
    println("the animation is at " + (frameState));
    imageMode(CENTER);
    image(SMwalk[frameState], (p1location.x * P1direction), p1location.y, 200,200);
    
    if (p1frameDelay > 4){
      frameState = frameState + 1;
      p1frameDelay = 0;
    }
    if(frameState >= 11) {
      frameState = 0;
    }
    
    }
     if (P1right == true && P1idle == false) { // walk right
    println("the animation is at " + (frameState));
    pushMatrix();
    scale(-1,1);
    imageMode(CENTER);
    image(SMwalk[frameState], (p1location.x * P1direction), p1location.y, 200,200);
    popMatrix();
    
    if (p1frameDelay > 4){
      frameState = frameState + 1;
      p1frameDelay = 0;
    }
    if(frameState >= 11) {
      frameState = 0;
    }
     }
      
  }
  
  void movement() {
    //(p1velocity).limit(2);
    ////println(p1velocity.y);
    //if (keyPressed) {
    //  if (key == 'w' || key == 'W') { 
    //    // facing up
    //    p1velocity.y = -2;  
        
    //} else if (key == 'a' || key == 'A') {
    //    // moving left
    //    p1velocity.x = -1;
    //      }
    //  else if (key =='d' || key == 'D') {
    //    // going right
    //    p1velocity.x = +1;  
    //    }     
    //} else { // stopping movement when no movement pressed
    //  p1velocity.x = 0;
    //  p1velocity.y = 0;
    //  P1idle = true;
    //  P1left = false;
    //  P1right = false;
      
     //}
  }
  

     void gravity() {
  constrain(p1location.y, 0, floor);
  if (p1location.y < floor){
    p1velocity.y = p1velocity.y + 0.5;
  }
  if (p1location.y > floor) {
    p1location.y = floor;
  }
}
}


//  void movement() {
//    (p1velocity).limit(2);
//    println(p1velocity.y);
//    if (keyPressed) {
//      if (key == 'w' || key == 'W') { 
//        // moving up
//        p1velocity.y = -4;  
//    } if (key == 'a' || key == 'A') {
//        // moving left
//        p1velocity.x = -1;
//          }
//      if (key =='d' || key == 'D') {
//        // going right
//        p1velocity.x = +1;  
//        }     
//    } else { // stopping movement when nothing pressed
//      p1velocity.x = 0;
//      p1velocity.y = 0;
//     }
//  }
//}



  
    
