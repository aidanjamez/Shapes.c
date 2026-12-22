#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>

#define R(mul,shift,x,y) \
  _=x; \
  x -= mul*y>>shift; \
  y += mul*_>>shift; \
  _ = 3145728-x*x-y*y>>11; \
  x = x*_>>10; \
  y = y*_>>10;

int8_t b[1232], z[1232];

void main() {
  printf("\x1b[?1049h\x1b[2J\x1b[?25l");
  int sA=1024,cA=0,sB=1024,cB=0,_;
  int signs[8][3] = {
    {1,1,1}, {1,1,-1}, {1,-1,1}, {1,-1,-1},
    {-1,1,1}, {-1,1,-1}, {-1,-1,1}, {-1,-1,-1}
  };
  
  for (;;) {
    printf("\x1b[H");
    memset(b, 32, 1232);
    memset(z, 127, 1232);

    for (int f = 0; f < 8; f++) {
      for (int u = 0; u <= 1024; u += 32) {
        for (int v = 0; v <= 1024 - u; v += 32) {
          int w = 1024 - u - v;
          int xc = signs[f][0] * u;
          int yc = signs[f][1] * v;
          int zc = signs[f][2] * w;
          
          int nx = signs[f][0] * 591; 
          int ny = signs[f][1] * 591;
          int nz = signs[f][2] * 591;

          int ry = (yc * cA - zc * sA) >> 10;
          int rz = (yc * sA + zc * cA) >> 10;
          int fx = (xc * cB - ry * sB) >> 10;
          int fy = (xc * sB + ry * cB) >> 10;
          
          int rny = (ny * cA - nz * sA) >> 10;
          int rnz = (ny * sA + nz * cA) >> 10;
          int fny = (nx * sB + rny * cB) >> 10;
          
          int N = (fny - rnz) >> 7; 
          N = N > 11 ? 11 : N;
          
          int z_inv = (1024 * 1024) / (rz + 4096); 
          
          int x = 28 + (26 * fx * z_inv >> 20);
          int y = 11 + (13 * fy * z_inv >> 20);
          
          int o = x + 56 * y;
          int8_t zz = rz >> 4; 
          if (22 > y && y > 0 && x > 0 && 56 > x && zz < z[o]) {
            z[o] = zz;
            b[o] = ".,-~:;=!*#$@"[N > 0 ? N : 0];
          }
        }
      }
    }
    
    for (int k = 0; k < 1232; k++) {
      putchar(b[k]);
      if (k % 56 == 55 && k < 1231) putchar('\n');
    }
    R(5, 7, cA, sA);
    R(5, 8, cB, sB);
    usleep(15000);
  }
}
