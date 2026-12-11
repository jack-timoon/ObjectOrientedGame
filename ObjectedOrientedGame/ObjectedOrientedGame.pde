// code made by jack t. 2026 for GAME12805, taught by prof. kit barry at sheridan college trafalgar campus
// all relevant assets were gathered from The Spriter's Resource and its affiliate sites. Music was gathered from SoundCloud and edited manually
// all assets sourced from Marvel VS. Capcom 2: New Age of Heroes (Dreamcast), M.U.G.E.N., Marvel VS. Capcom 3, & Capcom VS. SNK Millennium Fight 2000
// made using script libraries provided by the processing foundation (sound)


int floor = 921;
float pldistance;
int hpvalue;
//int P1SCORE;
//int P2SCORE;
boolean gameOver = true;

healthBarDisplay HealthBars;
player1 Player1;
player2 Player2;

void setup() {
  size(1280,1024);
  frameRate(30);
  
  for (int i = 0; i < bg.length; i++) { // loading the background image
    bg[i] = loadImage("frame_" + i + ".jpg");
  }
  
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  // P1 anims
  
  for (int i = 0; i < SMidle.length; i++) { // loading spiderman idle anims
  SMidle[i] = loadImage("SMidle" +i+ ".png");
  }
  
  for (int i = 0; i < SMwalk.length; i++) { // loading spiderman walk anims
  SMwalk[i] = loadImage("spidermove" +i+ ".png");
  }
  p1crouch = loadImage("spidercrouch.png"); // spiderman crouch
  
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  // P2 anims
  
  for (int i = 0; i < P2idle.length; i++) { // loading doom idle anims
  P2idle[i] = loadImage("doomIdle" +i+ ".png");
  }
  for (int i = 0; i < P2walk.length; i++) { // loading doom idle anims
  P2walk[i] = loadImage("doomWalk" +i+ ".png");
  }
  
  P2crouch = loadImage("doomCrouch.png"); // doom crouch
  
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  // round stuff
  
  healthBorder = loadImage("healthborder.png");
  healthBarFill = loadImage("healthBarFill.png");
  healthEmpty = loadImage("healthEmpty.png");

Player1 = new player1();
Player2 = new player2();
HealthBars = new healthBarDisplay();

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Background Music //
/////////////////////
//

bgm = new SoundFile(this, "Needle.mp3.mp3");
bgm.play();
bgm.loop();

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Player 1 SFX (Spider-Man) //
//////////////////////////////
//

//////////////////////////////
// Player 2 SFX (Dr. Doom) //
////////////////////////////
//

}

void draw() {
  background(0);
   strokeWeight(2);
   rectMode(CORNERS);
   rect(0,941,1280,1024);
  //println("the framecount is " + frameCount);
   //println("the current frame is " + frameNo);
   println("P1idle is" +P1idle);
  println("P1up is" + P1up);
  println("P1left is" + P1left); 
  println("P1right is" + P1right); 
   bgRenderCycle();

   HealthBars.displayBorder();
   HealthBars.displayHealthBar();
   
   Player1.update();
   Player1.display();
   Player1.movement();
   Player1.gravity();
   
   Player2.update();
   Player2.display();
   Player2.movement();
   Player2.gravity();
}
