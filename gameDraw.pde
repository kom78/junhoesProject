Betting bettingSystem = new Betting();
Mining mining = new Mining();

void gameDraw()
{
  interfaceUpdate(); //Interface.pde안에 존재
  bettingSystem.bettingUpdate(); //bettingClass 안에 존재
  gameRetry();
  // println(mouseX, mouseY);
  reset();
}

void gameRetry()
{
  if(currentHorse[0].GetGameEnd() && currentHorse[1].GetGameEnd() && currentHorse[2].GetGameEnd() && currentHorse[3].GetGameEnd() && currentHorse[4].GetGameEnd())
  {
    if(bgm.isPlaying())
    {
      bgm.pause();
    }

    gameState = 12;
  }
}

void reset()
{
  if(bettingSystem.getIsBetting() == false)
  {
    for(int i = 0; i < currentHorse.length; i++)
    {
      currentHorse[i].SetGameEnd(false);
    }
  }
}

//이 밑은 충돌 감지
boolean pointInRect(float a, float b, float x, float y, float w, float h)
{
  if((a >= x && a <= x + w) && (b >= y && b <= y + h))
  {
    return true;
  }
  else
  {
    return false;
  }
}