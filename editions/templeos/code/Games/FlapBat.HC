// FlapBat
// Demo/Games/FlapBat.HC

#define GRAVITY 0.35
#define FLAP_VEL -4.5
#define PIPE_W 32

class CBat
{
  F64 x,y;
  F64 vel;
  I64 score;
  Bool alive;
};

CBat bat;

U0 BatInit()
{
  bat.x=120;
  bat.y=200;
  bat.vel=0;
  bat.score=0;
  bat.alive=TRUE;
}

U0 BatFlap()
{
  if (bat.alive)
    bat.vel=FLAP_VEL;
}

U0 BatTick()
{
  bat.vel+=GRAVITY;
  bat.y+=bat.vel;
  if (bat.y>440) {
    bat.y=440;
    bat.alive=FALSE;
  }
}

U0 BatDraw(CDC *dc)
{
  dc->color=LTGRAY;
  GrCircle(dc,bat.x,bat.y,10);
  dc->color=RED;
  GrPlot(dc,bat.x+4,bat.y-2);
  dc->color=BLACK;
  GrLine(dc,bat.x-18,bat.y,bat.x-6,bat.y-6);
  GrLine(dc,bat.x+6,bat.y-6,bat.x+18,bat.y);
}

U0 Main()
{
  I64 frame;
  CDC *dc=DCAlias;
  BatInit();
  for (frame=0;frame<600;frame++) {
    BatTick();
    if (!(frame%45))
      BatFlap();
  }
  "%d frames, score %d\n",frame,bat.score;
  DCDel(dc);
}

Main;
