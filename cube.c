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
  // Enter alternate screen buffer (\x1b[?1049h), clear screen, hide cursor
  printf("\x1b[?1049h\x1b[2J\x1b[?25l");
  int sA=1024,cA=0,sB=1024,cB=0,_;
  for (;;) {
    printf("\x1b[H"); // home cursor
    memset(b, 32, 1232);  
    memset(z, 127, 1232); 
    for (int face = 0; face < 6; face++) {
      for (int u = -1024; u < 1024; u += 64) {
        for (int v = -1024; v < 1024; v += 64) {
          int xc = 0, yc = 0, zc = 0, nx = 0, ny = 0, nz = 0;
          if (face < 2)      { xc = u; yc = v; zc = nz = face ? -1024 : 1024; }
          else if (face < 4) { yc = u; zc = v; xc = nx = face == 2 ? 1024 : -1024; }
          else               { xc = u; zc = v; yc = ny = face == 4 ? 1024 : -1024; }
          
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
