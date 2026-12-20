// Raw Hide
// Demo/Games/RawHide.HC

#define SPOT_MAX 8

class CSpot
{
  I64 x,y;
  Bool taken;
};

CSpot spots[SPOT_MAX];
I64 found;

U0 HideInit()
{
  I64 i;
  found=0;
  for (i=0;i<SPOT_MAX;i++) {
    spots[i].x=60+RandU16%520;
    spots[i].y=60+RandU16%360;
    spots[i].taken=FALSE;
  }
}

Bool SpotCheck(I64 x,I64 y)
{
  I64 i;
  for (i=0;i<SPOT_MAX;i++) {
    if (!spots[i].taken && spots[i].x==x && spots[i].y==y) {
      spots[i].taken=TRUE;
      found++;
      return TRUE;
    }
  }
  return FALSE;
}

U0 SpotDraw(CDC *dc,CSpot *s)
{
  if (s->taken)
    dc->color=GREEN;
  else
    dc->color=BROWN;
  GrRect(dc,s->x-8,s->y-8,16,16);
}

U0 Main()
{
  I64 tries;
  CDC *dc=DCAlias;
  HideInit();
  for (tries=0;tries<200 && found<SPOT_MAX;tries++)
    SpotCheck(RandU16%640,RandU16%480);
  "found %d of %d spots\n",found,SPOT_MAX;
  DCDel(dc);
}

Main;
