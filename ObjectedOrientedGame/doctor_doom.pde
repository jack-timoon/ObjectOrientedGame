// this section handles player 2 (doctor doom)

class player2 {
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
      if (key == CODED) {
        if (keyCode == LEFT) {
          p2velocity.x = p2velocity.x - 1;
        }
      }
    } else {
      p2velocity.x = 0;
    }
  }
}
