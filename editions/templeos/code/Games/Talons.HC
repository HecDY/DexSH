// Talons
// Demo/Games/Talons.HC

#define BIRD_MAX 12

class CBird
{
  F64 x,y;
  F64 vx,vy;
};

CBird flock[BIRD_MAX];

U0 FlockInit()
{
  I64 i;
  for (i=0;i<BIRD_MAX;i++) {
    flock[i].x=120+RandU16%400;
    flock[i].y=80+RandU16%200;
    flock[i].vx=1;
    flock[i].vy=0;
  }
}

U0 BirdTick(CBird *b)
{
  b->vx+=(320-b->x)*0.001;
  b->vy+=(180-b->y)*0.001;
  b->x+=b->vx;
  b->y+=b->vy;
}

U0 BirdDraw(CDC *dc,CBird *b)
{
  dc->color=PURPLE;
  GrLine(dc,b->x-10,b->y-4,b->x,b->y);
  GrLine(dc,b->x,b->y,b->x+10,b->y-4);
  dc->color=YELLOW;
  GrPlot(dc,b->x+2,b->y);
}

U0 Main()
{
  I64 frame,i;
  CDC *dc=DCAlias;
  FlockInit();
  for (frame=0;frame<900;frame++)
    for (i=0;i<BIRD_MAX;i++)
      BirdTick(&flock[i]);
  "%d talons in formation\n",BIRD_MAX;
  DCDel(dc);
}

Main;
