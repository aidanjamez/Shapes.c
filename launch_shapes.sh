#!/bin/bash

# Create cube.c
cat << 'EOF' > cube.c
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
EOF

# Create donut.c
cat << 'EOF' > donut.c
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
EOF

# Create sphere.c
cat << 'EOF' > sphere.c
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
EOF

# Create octahedron.c
cat << 'EOF' > octahedron.c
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
EOF

# Compile them
echo "Compiling..."
gcc cube.c -o cube -lm
gcc donut.c -o donut -lm
gcc sphere.c -o sphere -lm
gcc octahedron.c -o octahedron -lm

# Setup Tmux session
SESSION="ascii_shapes"
tmux kill-session -t "$SESSION" 2>/dev/null

echo "Starting tmux session '$SESSION'..."
# Create window and 4 tiled panes FIRST
tmux new-session -d -s "$SESSION"
tmux split-window -t "$SESSION"
tmux split-window -t "$SESSION"
tmux split-window -t "$SESSION"
tmux select-layout -t "$SESSION" tiled

# THEN launch the programs so their clear-screen commands happen inside fully-sized panes
tmux send-keys -t "$SESSION:0.0" './cube' C-m
tmux send-keys -t "$SESSION:0.1" './donut' C-m
tmux send-keys -t "$SESSION:0.2" './sphere' C-m
tmux send-keys -t "$SESSION:0.3" './octahedron' C-m

echo "==============================================="
echo " Done! Run the following command to view them: "
echo " tmux attach -t ascii_shapes"
echo "==============================================="
