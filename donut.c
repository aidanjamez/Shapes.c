//from [donut.c by a1k0n](https://www.a1k0n.net/2011/07/20/donut-math.html)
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
  for (;;) {
    printf("\x1b[H");
    memset(b, 32, 1232);
    memset(z, 127, 1232);
    int sj=0, cj=1024;
    for (int j = 0; j < 90; j++) {
      int si = 0, ci = 1024; 
      for (int i = 0; i < 324; i++) {
        int R1 = 1, R2 = 2048, K2 = 5120*1024;
        int x0 = R1*cj + R2,
            x1 = ci*x0 >> 10,
            x2 = cA*sj >> 10,
            x3 = si*x0 >> 10,
            x4 = R1*x2 - (sA*x3 >> 10),
            x5 = sA*sj >> 10,
            x6 = K2 + R1*1024*x5 + cA*x3,
            x7 = cj*si >> 10,
            x = 28 + 26*(cB*x1 - sB*x4)/x6,
            y = 11 + 13*(cB*x4 + sB*x1)/x6,
            N = (-cA*x7 - cB*((-sA*x7>>10) + x2) - ci*(cj*sB >> 10) >> 10) - x5 >> 7;

        int o = x + 56 * y;
        int8_t zz = (x6-K2)>>15;
        if (22 > y && y > 0 && x > 0 && 56 > x && zz < z[o]) {
          z[o] = zz;
          b[o] = ".,-~:;=!*#$@"[N > 0 ? N : 0];
        }
        R(5, 8, ci, si)  
      }
      R(9, 7, cj, sj)  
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
