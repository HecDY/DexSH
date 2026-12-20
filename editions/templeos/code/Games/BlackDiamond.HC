// Black Diamond
// Demo/Games/BlackDiamond.HC

#define SLOPE_W 640
#define TREE_MAX 24

class CSkier
{
  F64 x,y;
  F64 speed;
  I64 dir;
  I64 gates;
};

class CTree
{
  I64 x,y;
};

CSkier skier;
CTree trees[TREE_MAX];

U0 SlopeInit()
{
  I64 i;
  skier.x=320;
  skier.y=40;
  skier.speed=2.5;
  skier.dir=0;
  skier.gates=0;
  for (i=0;i<TREE_MAX;i++) {
    trees[i].x=RandU16%SLOPE_W;
    trees[i].y=RandU16%480;
  }
}

U0 SkierSteer(I64 key)
{
  switch (key) {
    case 'a':
      skier.dir=-1;
      break;
    case 'd':
      skier.dir=1;
      break;
    default:
      skier.dir=0;
  }
}

U0 SkierTick()
{
  skier.x+=skier.dir*skier.speed;
  skier.y+=skier.speed;
  if (skier.y>480) {
    skier.y=0;
    skier.gates++;
  }
}

U0 TreeDraw(CDC *dc,CTree *t)
{
  dc->color=GREEN;
  GrLine(dc,t->x,t->y-12,t->x-6,t->y);
  GrLine(dc,t->x,t->y-12,t->x+6,t->y);
  dc->color=BROWN;
  GrPlot(dc,t->x,t->y+1);
}

U0 Main()
{
  I64 frame;
  CDC *dc=DCAlias;
  SlopeInit();
  for (frame=0;frame<900;frame++) {
    if (!(frame%120))
      SkierSteer('d');
    SkierTick();
  }
  "%d gates cleared\n",skier.gates;
  DCDel(dc);
}

Main;
