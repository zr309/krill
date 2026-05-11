// whaleDistance

void whaleDistance(int i) { //i is the krill coord
  int currWhale = 0;
  
  for (int n = 0; n < numWhale; n++) {
   
    // check if whale eat it
    if (krillCoord[i].x > whaleCoord[n].x && krillCoord[i].x < (whaleCoord[n].x + whaleSize) && krillCoord[i].y > whaleCoord[n].y && krillCoord[i].y < (whaleCoord[n].y + whaleSize)) {
      krillCoord[i] = null;  
      krillEaten = krillEaten + 1;
      whaleEffect = true;
      return;
  }
  
  
  
  else if (krillCoord[i] != null) {
  for (int m = 0; m < numWhale; m++) {
  if (pow(krillCoord[i].x+2.5 - whaleCoord[m].x+whaleSize/2,2) + pow(krillCoord[i].y+2.5 - whaleCoord[m].y+whaleSize/2,2) < pow(whaleSpeed*2,4)) {
    
    currWhale = targetDistance(krillCoord[i],whaleCoord);
    
     
      krillCoord[i] = new PVector(krillCoord[i].x + numSign(krillCoord[i].x,whaleCoord[currWhale].x)*random(whaleSpeed),
              krillCoord[i].y + numSign(krillCoord[i].y,whaleCoord[currWhale].y)*random(whaleSpeed));

    
    rect(krillCoord[i].x, krillCoord[i].y, 5,5);
    whaleEffect = true;
    
    
  }
  
  whaleEffect = false;
  
  }
}

whaleEffect = false;
}

}
