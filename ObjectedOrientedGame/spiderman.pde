class player1 {

  player1() {
    PVector p1location;
    PVector p1velocity;
  }

  void update() {
    p1location.add(p1velocity);
  }

  void display() {
    ellipse(p1location.x, p1location.y, 16, 16);
  }

  void movement() {
    if (keyPressed) {
      if (key == CODED) {
        if (keyCode == 'RIGHT') {
          p1velocity.x = p1velocity.x + 1;
        }
      } else {
        p1velocity.X = 0;
      }
    }
  }
}
