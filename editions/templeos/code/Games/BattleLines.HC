// Battle Lines
// Demo/Games/BattleLines.HC

#define TANK_MAX 2
#define SHELL_SPEED 6

class CTank
{
  I64 x,y;
  I64 hp;
  I64 angle;
};

class CShell
{
  F64 x,y;
  F64 vx,vy;
  Bool live;
};

CTank tanks[TANK_MAX];
CShell shell;

U0 BattleInit()
{
  tanks[0].x=80;
  tanks[0].y=440;
  tanks[0].hp=100;
  tanks[0].angle=18;
  tanks[1].x=560;
  tanks[1].y=440;
  tanks[1].hp=100;
  tanks[1].angle=-18;
  shell.live=FALSE;
}

U0 TankFire(CTank *t)
{
  shell.x=t->x;
  shell.y=t->y-10;
  shell.vx=SHELL_SPEED;
  shell.vy=-3;
  shell.live=TRUE;
}

U0 ShellTick()
{
  if (!shell.live)
    return;
  shell.vy+=0.2;
  shell.x+=shell.vx;
  shell.y+=shell.vy;
  if (shell.y>440)
    shell.live=FALSE;
}

U0 TankDraw(CDC *dc,CTank *t)
{
  dc->color=GREEN;
  GrRect(dc,t->x-14,t->y-8,28,8);
  GrLine(dc,t->x,t->y-8,t->x+t->angle,t->y-20);
}

U0 Main()
{
  I64 volley;
  CDC *dc=DCAlias;
  BattleInit();
  for (volley=0;volley<12;volley++) {
    TankFire(&tanks[volley%TANK_MAX]);
    while (shell.live)
      ShellTick();
  }
  "%d volleys fired\n",volley;
  DCDel(dc);
}

Main;
