class player2 {

  player2() {
    PVector p2location;
    PVector p2velocity;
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
        if (keyCode == 'LEFT') {
          p2velocity.x = p2velocity.x + 1;
        }
      } else {
        p2velocity.X = 0;
      }
    }
  }
}
