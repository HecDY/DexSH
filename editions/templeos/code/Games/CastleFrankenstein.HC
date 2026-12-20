// Castle Frankenstein
// Demo/Games/CastleFrankenstein.HC

#define MONSTER_MAX 16
#define SCREEN_W 640
#define SCREEN_H 480

class CMonster
{
  I64 x,y;
  I64 hp;
  I64 dir;
};

CMonster monsters[MONSTER_MAX];

U0 MonsterInit(CMonster *m,I64 x,I64 y)
{
  m->x=x;
  m->y=y;
  m->hp=100;
  m->dir=1;
}

U0 MonsterDraw(CDC *dc,CMonster *m)
{
  dc->color=RED;
  GrRect(dc,m->x,m->y,12,16);
  dc->color=WHITE;
  GrPlot(dc,m->x+3,m->y+4);
  GrPlot(dc,m->x+8,m->y+4);
}

U0 Main()
{
  I64 i;
  CDC *dc=DCAlias;
  for (i=0;i<MONSTER_MAX;i++)
    MonsterInit(&monsters[i],32+i*36,200);
  "Castle Frankenstein\n";
  "%d monsters awake\n",MONSTER_MAX;
  DCDel(dc);
}

Main;
