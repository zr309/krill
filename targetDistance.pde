// targetDistance

int targetDistance(PVector i, PVector k[]) { //i is the krill coord, k is array
  
  float nearest = width+height;
  float diff;
  int arrayPos = 0;
  
  for (int n = 0; n < k.length; n++) {
    
    diff = sqrt(pow(k[n].x-i.x,2) + pow(k[n].y-i.y,2));
    
    if (diff < nearest) {
     nearest = diff; 
     arrayPos = n;
    }
    
    
  }
  
  return arrayPos;
  
  
}
