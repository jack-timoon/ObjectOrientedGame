// this section handles rendering bg via arrays

int bgFrames = 20; // # of frames in the bg animation sequence
int frameNo = 0; // displayed frame #
int frameDelay;

PImage[] bg = new PImage[bgFrames]; // declaring array


void bgRenderCycle() {
  // this renders the background and makes it so that it runs at a delayed rate
  imageMode(CORNER);
  image(bg[(frameNo)], 0, 0, 1280, 1024);
  frameDelay = frameDelay +1;
  if(frameDelay > 10){
  frameNo += 1;
  frameDelay = 0;
  }
  if (frameNo >= 19){
    frameNo = 0;
  }
}
