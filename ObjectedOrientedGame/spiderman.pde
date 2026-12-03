// this section handles player 1 (spider-man)
// WASD for movement
// r, t, f, g for action
// 3 for taunt

boolean P1inAir; // checking if you're in the air or not
boolean P1punching; // checking if you're punching or not
boolean P1kicking; // checking if you're kicking or not
boolean P1guarding; // checking if you're guarding or not
boolean P1right; // are you facing right? y/n
boolean P1left; // are you facing left? y/n
boolean P1jumped; // did the player jump?

class player1 {
  PVector p1location;
  PVector p1velocity;
  player1() {
    p1location = new PVector(400, 600);
    p1velocity = new PVector(0, 0);
  }

  void update() {
    p1location.add(p1velocity);
  }

  void display() {
    ellipse(p1location.x, p1location.y, 16, 16);
  }

  void movement() {
    (p1velocity).limit(2);
    println(p1velocity.y);
    if (keyPressed) {
      if (key == 'w' || key == 'W') { 
        // moving up
        p1velocity.y = -4;  
    } if (key == 'a' || key == 'A') {
        // moving left
        p1velocity.x = -1;
          }
      if (key =='d' || key == 'D') {
        // going right
        p1velocity.x = +1;  
        }     
    } else { // stopping movement when nothing pressed
      p1velocity.x = 0;
      p1velocity.y = 0;
     }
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





  
    
