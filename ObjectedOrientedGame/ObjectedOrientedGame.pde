// code made by jack t. 2026 for GAME12805, taught by prof. kit barry at sheridan college trafalgar campus
// all relevant assets were gathered from The Spriter's Resource and its affiliate sites. Music was gathered from SoundCloud and edited manually
// all assets sourced from Marvel VS. Capcom 2: New Age of Heroes (Dreamcast), M.U.G.E.N., & Capcom VS. SNK Millennium Fight 2000
// made using script libraries provided from www.lagers.org.uk (sprites) and the processing foundation (sound)




int floor = 941;
float pldistance;
int hpvalue;
//int P1SCORE;
//int P2SCORE;
boolean gameOver = true;

player1 Player1;
player2 Player2;

void setup() {
  size(1280,1024);
Player1 = new player1();
Player2 = new player2();
bgm = new SoundFile(this, "Needle.mp3.mp3");
bgm.play();
bgm.loop();
}

void draw() {
   background(255);
   strokeWeight(2);
   rectMode(CORNERS);
   rect(0,941,1280,1024);
   
   Player1.update();
   Player1.display();
   
   Player1.movement();
  Player1.gravity();
   
   Player2.update();
   Player2.display();
   Player2.movement();
   
}
