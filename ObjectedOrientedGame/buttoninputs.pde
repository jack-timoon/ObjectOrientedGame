// handling inputs for characters

//// input actions
//boolean P1light; //  if you're doing a light attack or not
//boolean P1heavy; //  if you're doing a heavy attack
//boolean P1special; //  if you're doing a special or not
//boolean P1specialCooldown; // is the special on cooldown? 
//boolean P1guarding; // checking if you're guarding or not; if true, don't take damage from specific hits in specific states
//boolean P1taunting; // is the player taunting? if true 
//boolean P1tauntSuccess; // if the player taunted successfully, they gain a damage buff for a bit

//// movement states
//boolean P1inAir; // checking if you're in the air or not
//boolean P1right; // are you facing right? y/n
//boolean P1left; // are you facing left? y/n
//boolean P1up; // is the player aiming up? y/n
//boolean P1crouching; // are you pressing down? y/n
//boolean P1jumped; // did the player jump? y/n

//// round function states
//boolean P1hurt; // is the player getting hit? if true, and not guarding, lose health
//boolean P1hitting; // is the player beating someone's ass right now? y/n
//boolean P1knocked; // did the player just get slumped? y/n
//boolean P1winstate; // is the player the winner? y/n

///////////////////////////////////////////////////
// this section handles player 1 (spider-man)
// WASD for movement
//
// r = light atk
// t = heavy atk
// y = special
// f = jump
// g = guard
// 3 = taunt

////////////////////////////////

// this section handles player 2 (doctor doom)
// arrow keys for movement
// 
// [ = light atk
// p = heavy atk
// o = special
// ' = jump
// ; = guard



void keyPressed() {
  // spider-man inputs
  
  // movement
  if (key == 'w' || key == 'W') {
    // if you're holding W, your direction = "up"
    P1up = true;
  }
  if (key == 'a' || key == 'A') {
    // A = Left
    P1left = true;
  }
  if (key == 'd' || key == 'D') {
    // D = right
    P1right = true;
  }
  
  if (key == 's' || key == 'S') {
    // S = Crouching
    P1crouching = true;
  }
  
  if ((key == 'f' || key == 'F') && (P1inAir == false) && (P1jumped == false)) {
    // F = Jump
    // you can't jump while you're still in the air or immediately following a jump 
    P1jumped = true;
  }
  
  
  // attacks
  
  if ((key == 'r' || key == 'R') && (P1heavy = false)) {
    // throwing a light attack. you can't do a light and a heavy at the same time
    P1light = true;
  }
  
  if ((key == 't' || key == 'T') && (P1light = false)) {
  // throwing a heavy attack. you can't do a light and a heavy at the same time
  P1heavy = true;
  }
  
  if ((key == 'y' || key == 'Y') && (P1light = false && P1heavy = false && P1guard = false && P1specialCooldown = false)) {
  // doing your special attack. you can't do a light OR heavy at the same time as your special, you can't be guarding, and you can't do the special while it's on cooldown.
  P1special = true;
  P1specialCooldown = true;
  }
  if (key == 'g' || key == 'G') {
    // guarding reduces damage and doesn't let you attack during
    P1guarding == true;
  }
  
  
  if (key == '3') {
    // triggers the taunt sequence, which leaves you vulnerable. if you pull it off, though, you get a damage buff
    P1taunting == true;
  }
  
  
  
  


    
