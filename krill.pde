import g4p_controls.*;

//krill

int numKrill = 500;
PVector[] krillCoord = new PVector[numKrill];
PVector[] targetCoord = new PVector [int(numKrill/20)];
PVector[] targetCoordSpeed = new PVector [int(numKrill/10)];

int numWhale = 5;
int whaleSize = 40;
int whaleSpeed = 5;
PVector[] whaleCoord = new PVector [numWhale];
PVector[] whaleTarget = new PVector[numWhale];

int krillChoice, krillEaten;

PFont myFont;
boolean showWhale = true;
boolean showTargets = true;
boolean whaleEffect = false;


void setup() {
  createGUI();
  size(500,500);
  background(6,11,28);
  frameRate(15);
  noStroke();
  fill(255,193,193);
  //String[] fontList = PFont.list();
  //printArray(fontList);
  myFont = createFont("Calibri Bold",32);
  
  run();
  
}

void draw() {
  background(6,11,28);
  
  if (showWhale == true) {
    for (int i = 0; i < numWhale; i++) {
  fill(0,74,167);
  noStroke();
  whaleMove(i);
    }
  }
  
  for (int k = 0; k < targetCoord.length; k++) {
     targetCoord[k].x += targetCoordSpeed[k].x;
     targetCoord[k].y += targetCoordSpeed[k].y;
    
     if (targetCoord[k].x < 0 || targetCoord[k].x > 600) {
      targetCoordSpeed[k].x *= -1;
     }
     
     if (targetCoord[k].y < 0 || targetCoord[k].y > 600) {
      targetCoordSpeed[k].y *= -1;
     }
    }
  fill(255,193,193);
  for (int i = 0; i < numKrill; i++) {
    
    krillMove(i);
    whaleEffect = false;
  }
  
  textFont(myFont);
  fill(247,210,72);
  text("Krill eaten: "+krillEaten, 40, height-40); 

  if (showTargets == true) {
  fill(0,255,0);
  for (int k = 0; k < targetCoord.length; k++) {
    square(targetCoord[k].x, targetCoord[k].y, 10);
  }
  }
}

void run() {
  
  krillEaten = 0;
  
  for (int i = 0; i < numKrill; i++) {
    krillCoord[i] = new PVector(random(width), random(height));
    rect(krillCoord[i].x, krillCoord[i].y, 5,5);
  }
  for (int i = 0; i < targetCoord.length; i++) {
    targetCoord[i] = new PVector(random(width), random(height));
  }
  for (int i = 0; i < targetCoordSpeed.length; i++) {
    targetCoordSpeed[i] = new PVector(random(-5, 5), random(-5, 5));
    while (abs(targetCoordSpeed[i].x) < 2.5 || abs(targetCoordSpeed[i].y) < 2.5) {
      targetCoordSpeed[i] = new PVector(random(-5, 5), random(-5, 5));
    }
  }
  
  //whaleCoord[i] = new PVector(width/2,height/2);
  
  for (int i = 0; i < numWhale; i++) {
  whaleCoord[i] = new PVector(random(width),height);
  whaleTarget[i] = new PVector (random(width),random(height));  
  printArray(targetCoord);
  }
  
}
