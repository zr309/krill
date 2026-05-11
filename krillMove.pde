//krillMove

void krillMove(int k) {

  // if krill got eaten by whale
//if (showWhale == true && krillCoord[k] != null && krillCoord[k].x > whaleCoord.x && krillCoord[k].x < (whaleCoord.x + whaleSize) && krillCoord[k].y > whaleCoord.y && krillCoord[k].y < (whaleCoord.y + whaleSize)) {
//  krillCoord[k] = null;  
//  krillEaten = krillEaten + 1;
//}

if (showWhale == true && krillCoord[k] != null)  {
  
  whaleDistance(k);
  
}
  
  if (whaleEffect == false && krillCoord[k] != null) {
    
    krillChoice = int(random(4));
    
    if (krillChoice < 2) {
      // krill go towards target
    krillCoord[k] = new PVector(krillCoord[k].x + numSign(targetCoord[targetDistance(krillCoord[k],targetCoord)].x,krillCoord[k].x)*random(2.1),
              krillCoord[k].y + numSign(targetCoord[targetDistance(krillCoord[k],targetCoord)].y,krillCoord[k].y)*random(2.1));

    
    rect(krillCoord[k].x, krillCoord[k].y, 5,5);
    
    }
    
    else if (krillChoice == 3) { //move random direction
   
    krillCoord[k] = new PVector(krillCoord[k].x + numSign(random(width),krillCoord[k].x)*random(3), krillCoord[k].y + numSign(random(height),krillCoord[k].y)*random(3));

    rect(krillCoord[k].x, krillCoord[k].y, 5,5);
    
    }
    
    else { //stay still

    rect(krillCoord[k].x, krillCoord[k].y, 5,5);
    
    }
    
  }
  
}
