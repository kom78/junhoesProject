class Mining
{
  private int moneyEarned; // 1달러
  private int probability; //50%

  private boolean isMiningMode;

  public Mining()
  {
    moneyEarned = 1;
    probability = 0;

    isMiningMode = true;
  }
  
  public void makeMoney()
  {
    if(isMiningMode == true)
    {
      probability = (int)random(100);
      
      if(probability >= 9 * 11)
      {
        bettingSystem.addMoney(moneyEarned * 1000);
      }
      else if(probability >= 3 * 10)
      {
        bettingSystem.addMoney(moneyEarned);
      }
    }
  }

  //캡슐화를 위한 함수들
  public boolean getIsMiningMode()
  {
    return isMiningMode;
  }

  public int getMoneyEarned()
  {
    return moneyEarned;
  }

  public int getProbability()
  {
    return probability;
  }

  public void setIsMiningMode(boolean a)
  {
    isMiningMode = a;
  }

  public void setMoneyEarned(int a)
  {
    moneyEarned = a;
  }

  public void setProbability(int a)
  {
    probability = a;
  }
}
