// Big Guns
// Demo/Games/BigGuns.HC

#define TARGET_X 560

class CCannon
{
  I64 angle;
  I64 power;
  I64 shots;
};

class CShell
{
  F64 x,y;
  F64 vx,vy;
  Bool live;
};

CCannon cannon;
CShell shell;

U0 CannonInit()
{
  cannon.angle=45;
  cannon.power=8;
  cannon.shots=0;
  shell.live=FALSE;
}

U0 CannonFire()
{
  shell.x=60;
  shell.y=420;
  shell.vx=cannon.power;
  shell.vy=-cannon.angle/6;
  shell.live=TRUE;
  cannon.shots++;
}

U0 ShellTick()
{
  if (!shell.live)
    return;
  shell.vy+=0.3;
  shell.x+=shell.vx;
  shell.y+=shell.vy;
  if (shell.y>440)
    shell.live=FALSE;
}

U0 CannonDraw(CDC *dc)
{
  dc->color=DKGRAY;
  GrRect(dc,40,420,40,20);
  GrLine(dc,60,420,60+cannon.angle,420-cannon.angle);
  dc->color=RED;
  GrCircle(dc,TARGET_X,430,14);
}

U0 Main()
{
  CDC *dc=DCAlias;
  CannonInit();
  while (cannon.shots<10) {
    CannonFire();
    while (shell.live)
      ShellTick();
    cannon.angle+=2;
  }
  "%d shots at the target\n",cannon.shots;
  DCDel(dc);
}

Main;
