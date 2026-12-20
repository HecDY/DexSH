// Flat Tops
// Demo/Games/FlatTops.HC

#define PAD_MAX 3
#define GRAVITY 0.08

class CShip
{
  F64 x,y;
  F64 vx,vy;
  I64 fuel;
};

class CPad
{
  I64 x,w;
};

CShip ship;
CPad pads[PAD_MAX];

U0 LandingInit()
{
  I64 i;
  ship.x=320;
  ship.y=40;
  ship.vx=0;
  ship.vy=0;
  ship.fuel=100;
  for (i=0;i<PAD_MAX;i++) {
    pads[i].x=90+i*220;
    pads[i].w=70;
  }
}

U0 ShipTick()
{
  ship.vy+=GRAVITY;
  ship.x+=ship.vx;
  ship.y+=ship.vy;
  if (ship.fuel>0 && ship.vy>2) {
    ship.vy-=0.2;
    ship.fuel--;
  }
}

U0 ShipDraw(CDC *dc)
{
  dc->color=LTGRAY;
  GrLine(dc,ship.x,ship.y-12,ship.x-10,ship.y+10);
  GrLine(dc,ship.x,ship.y-12,ship.x+10,ship.y+10);
  GrLine(dc,ship.x-10,ship.y+10,ship.x+10,ship.y+10);
  if (ship.fuel>0) {
    dc->color=LTRED;
    GrPlot(dc,ship.x,ship.y+14);
  }
}

U0 Main()
{
  I64 frame;
  CDC *dc=DCAlias;
  LandingInit();
  for (frame=0;frame<900 && ship.y<430;frame++)
    ShipTick();
  "touchdown, fuel %d\n",ship.fuel;
  DCDel(dc);
}

Main;
