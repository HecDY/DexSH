// Varoom
// Demo/Games/Varoom.HC

#define CAR_MAX 6
#define TRACK_H 480

class CCar
{
  F64 x,y;
  F64 speed;
  I64 lane;
  I64 lap;
};

CCar cars[CAR_MAX];

U0 RaceInit()
{
  I64 i;
  for (i=0;i<CAR_MAX;i++) {
    cars[i].lane=i;
    cars[i].x=140+i*64;
    cars[i].y=TRACK_H-40;
    cars[i].speed=2+i*0.4;
    cars[i].lap=0;
  }
}

U0 CarTick(CCar *c)
{
  if (c->speed<9)
    c->speed+=0.05;
  c->y-=c->speed;
  if (c->y<0) {
    c->y=TRACK_H;
    c->lap++;
  }
}

U0 CarDraw(CDC *dc,CCar *c)
{
  dc->color=RED;
  GrRect(dc,c->x-12,c->y-18,24,36);
  dc->color=BLUE;
  GrRect(dc,c->x-8,c->y-6,16,12);
  dc->color=BLACK;
  GrPlot(dc,c->x-13,c->y-14);
  GrPlot(dc,c->x+13,c->y-14);
}

U0 Main()
{
  I64 frame,i;
  CDC *dc=DCAlias;
  RaceInit();
  for (frame=0;frame<1200;frame++)
    for (i=0;i<CAR_MAX;i++)
      CarTick(&cars[i]);
  "leader on lap %d\n",cars[CAR_MAX-1].lap;
  DCDel(dc);
}

Main;
