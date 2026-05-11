//numSign

int numSign(float k, float t) { // target, krillCoord OR krill, whale
  if (t-k > 0) return -1;
  if (t-k < 0) return 1;
  return 0;
} 
