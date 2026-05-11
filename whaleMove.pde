//whaleMove

void whaleMove(int i) {
  
  if (abs(whaleCoord[i].x - whaleTarget[i].x) < whaleSpeed && abs(whaleCoord[i].y - whaleTarget[i].y)< whaleSpeed) {
    //whaleTarget[i] = new PVector (targetCoord[int(random(targetCoord.length))].x,targetCoord[int(random(targetCoord.length))].y);
    whaleTarget[i] = new PVector (random(width),random(height)); 
  }
  
  if (abs(whaleTarget[i].x - whaleCoord[i].x) > whaleSpeed) {
  whaleCoord[i].x += numSign(whaleTarget[i].x, whaleCoord[i].x) * whaleSpeed;
}

if (abs(whaleTarget[i].y - whaleCoord[i].y) > whaleSpeed) {
  whaleCoord[i].y += numSign(whaleTarget[i].y, whaleCoord[i].y) * whaleSpeed;
}
  
  rect(whaleCoord[i].x,whaleCoord[i].y,whaleSize,whaleSize);
  
}
