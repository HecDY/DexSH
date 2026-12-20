// Wenceslas
// Demo/Games/Wenceslas.HC

#define FLAKE_MAX 64

class CFlake
{
  I64 x,y;
  I64 drift;
};

CFlake snow[FLAKE_MAX];

U0 SnowInit()
{
  I64 i;
  for (i=0;i<FLAKE_MAX;i++) {
    snow[i].x=RandU16%640;
    snow[i].y=RandU16%480;
    snow[i].drift=RandU16%3-1;
  }
}

U0 FlakeTick(CFlake *f)
{
  f->y++;
  f->x+=f->drift;
  if (f->y>480) {
    f->y=0;
    f->x=RandU16%640;
  }
  if (f->x<0)
    f->x=639;
  else if (f->x>639)
    f->x=0;
}

U0 SnowDraw(CDC *dc)
{
  I64 i;
  dc->color=LTBLUE;
  for (i=0;i<FLAKE_MAX;i++)
    GrPlot(dc,snow[i].x,snow[i].y);
}

U0 Main()
{
  I64 frame,i;
  CDC *dc=DCAlias;
  SnowInit();
  for (frame=0;frame<1800;frame++)
    for (i=0;i<FLAKE_MAX;i++)
      FlakeTick(&snow[i]);
  "snow over the feast\n";
  DCDel(dc);
}

Main;
