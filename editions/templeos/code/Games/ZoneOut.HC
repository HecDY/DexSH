// Zone Out
// Demo/Games/ZoneOut.HC

#define ZONE_MAX 4
#define CAPTURE_TIME 180

class CZone
{
  I64 x,y;
  I64 owner;
  I64 timer;
};

CZone zones[ZONE_MAX];

U0 ZoneInit()
{
  I64 i;
  for (i=0;i<ZONE_MAX;i++) {
    zones[i].x=110+i*140;
    zones[i].y=240;
    zones[i].owner=0;
    zones[i].timer=0;
  }
}

U0 ZoneTick(CZone *z,I64 player)
{
  if (player==0) {
    if (z->timer>0)
      z->timer--;
  } else {
    z->timer++;
    if (z->timer>=CAPTURE_TIME)
      z->owner=player;
  }
}

U0 ZoneDraw(CDC *dc,CZone *z)
{
  if (z->owner==1)
    dc->color=BLUE;
  else if (z->owner==2)
    dc->color=RED;
  else
    dc->color=LTGRAY;
  GrCircle(dc,z->x,z->y,36);
}

U0 Main()
{
  I64 frame,i;
  CDC *dc=DCAlias;
  ZoneInit();
  for (frame=0;frame<720;frame++)
    for (i=0;i<ZONE_MAX;i++)
      ZoneTick(&zones[i],1+i%2);
  "zone 0 owner %d\n",zones[0].owner;
  DCDel(dc);
}

Main;
