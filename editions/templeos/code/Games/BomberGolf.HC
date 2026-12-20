// Bomber Golf
// Demo/Games/BomberGolf.HC

#define GRAVITY 0.25
#define HOLE_X 540
#define GROUND_Y 420

class CBomb
{
  F64 x,y;
  F64 vx,vy;
  Bool flying;
};

CBomb bomb;

U0 BombLaunch(F64 angle,F64 power)
{
  bomb.x=60;
  bomb.y=GROUND_Y;
  bomb.vx=power;
  bomb.vy=-angle;
  bomb.flying=TRUE;
}

U0 BombTick()
{
  if (!bomb.flying)
    return;
  bomb.vy+=GRAVITY;
  bomb.x+=bomb.vx;
  bomb.y+=bomb.vy;
  if (bomb.y>=GROUND_Y) {
    bomb.y=GROUND_Y;
    bomb.flying=FALSE;
  }
}

U0 BombDraw(CDC *dc)
{
  dc->color=BLACK;
  GrCircle(dc,bomb.x,bomb.y,5);
  dc->color=LTRED;
  GrPlot(dc,bomb.x,bomb.y-6);
}

U0 HoleDraw(CDC *dc)
{
  dc->color=GREEN;
  GrRect(dc,0,GROUND_Y,640,60);
  dc->color=BLACK;
  GrRect(dc,HOLE_X,GROUND_Y-2,18,4);
  dc->color=RED;
  GrLine(dc,HOLE_X+9,GROUND_Y,HOLE_X+9,GROUND_Y-32);
}

U0 Main()
{
  I64 shots=0;
  CDC *dc=DCAlias;
  while (shots<9) {
    BombLaunch(6+shots,4);
    while (bomb.flying)
      BombTick();
    shots++;
  }
  "%d shots to the hole\n",shots;
  DCDel(dc);
}

Main;
