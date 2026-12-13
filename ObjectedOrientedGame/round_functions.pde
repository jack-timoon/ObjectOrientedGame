// this section handles round functions (hp bars, win screens, etc.)

int P1Wins; // the amount of times player 2 has won
int P2Wins; // the amount of times player 1 has won

float roundTime = 90; // how long each round should be at max
float timerCount = 0; // how much time has elapsed

float P1specialTimer = 5; // how long each the special's cooldown is
float P1specialCD = 0; // how much time has elapsed

PImage healthBorder;
PImage healthBarFill;
PImage healthEmpty;

int P1hp; // how much hp player 1 has
int P2hp; // how much hp player 2 has

class winScreen {
  // produced when you win/lose
  void update(){
  if (gameOver == true) {
  
    
  
  }
}
}

class healthBarDisplay { 
  
  int healthbar1;
  int healthbar2;
  
 void update() {
   // hp bar scale reduced based on health state
   // if gameover is true, stop display

 }
 
 void displayBorder() {
   
   // health border
   
   pushMatrix();
   scale(1,1);
   imageMode(CORNERS);
   image(healthBorder, 0, 150, 450, 200);
   popMatrix();
   
   
   // second health border (flipped)
    pushMatrix();
   scale(-1,1);
   imageMode(CORNERS);
   image(healthBorder, -800, 150, -1250, 200);
   popMatrix();
   

 }
 
void displayHealthBar() {
 
  // first HP bar
   pushMatrix();
   scale(1,1);
   imageMode(CORNERS);
   image(healthBarFill, 15, 159, 445, 190);
   popMatrix();
   
   // second HP bar (flipped)
   pushMatrix();
   scale(-1,1);
   imageMode(CORNERS);
   image(healthBarFill, -805, 159, -1235, 190);
   popMatrix();
   
}
  
}
      
    

    
    
  
