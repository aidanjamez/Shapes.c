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
  int sA=1024,cA=0,sB=1024,cB=0,sC=1024,cC=0,_;
  for (;;) {
    printf("\x1b[H");
    memset(b, 32, 1232);
    memset(z, 127, 1232);
    
    int radius = 1024 + (sA >> 3); 
    int Lx = cC, Lz = sC, Ly = 700; 

    int su=0, cu=1024; 
    for (int j = 0; j < 324; j++) {
      int sv=-1024, cv=0; 
      for (int i = 0; i < 162; i++) {
        
        int nx = (cu * cv) >> 10;
        int ny = (su * cv) >> 10;
        int nz = sv;

        int xc = (nx * radius) >> 10;
        int yc = (ny * radius) >> 10;
        int zc = (nz * radius) >> 10;

        int ry = (yc * cA - zc * sA) >> 10;
        int rz = (yc * sA + zc * cA) >> 10;
        int fx = (xc * cB - ry * sB) >> 10;
        int fy = (xc * sB + ry * cB) >> 10;
        
        int rny = (ny * cA - nz * sA) >> 10;
        int rnz = (ny * sA + nz * cA) >> 10;
        int fnx = (nx * cB - rny * sB) >> 10;
        int fny = (nx * sB + rny * cB) >> 10;
        int fnz = rnz;
        
        int dot = (fnx * Lx + fny * Ly - fnz * Lz);
        int N = dot >> 17; 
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
        R(5, 8, cv, sv)
      }
      R(5, 8, cu, su)
    }
    
    for (int k = 0; k < 1232; k++) {
      putchar(b[k]);
      if (k % 56 == 55 && k < 1231) putchar('\n');
    }
    R(5, 7, cA, sA);
    R(5, 8, cB, sB);
    R(4, 7, cC, sC); 
    usleep(15000);
  }
}
