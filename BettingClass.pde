class Betting
{
  private int currentMoney; // 보유한 돈
  private int currentBettingMoney; // 현재 베팅한 돈
  private int dividends; // 배당금
  private int increaseMoney; // 베팅하는 돈 증가
  private int decreaseMoney; // 베팅하는 돈 감소
  private int increase10Money;
  private int decrease10Money;

  private boolean isMouseClick; // 마우스 클릭 유무 // 얘를 클래스 밖으로 뺄까 고민중
  private boolean isWin; // 이겼는지 유무
  private boolean isBetting; //베팅 시스템 관리 편하게 할려고 만들었음
  private boolean isIncreaseMoneying; //증가 되는 돈의 양을 보여주기 편하게 작업하기 위해서 만들었음
  private boolean isDecreaseMoneying; //위랑 똑같은 이유

  public Betting()
  {
    //초기화
    currentBettingMoney = 0;
    currentMoney = 100000000;
    dividends = 0;
    increaseMoney = 1;
    increase10Money = 10;
    decreaseMoney = 1;
    decrease10Money = 10;

    isMouseClick = true;
    isWin = false;
    isBetting = false;
    isIncreaseMoneying = false;
    isDecreaseMoneying = false;
  }

  public void bettingUpdate() //베팅 시스템 통합 관리
  {
    bettingSystem();
  }

  public void bettingSystem() //베팅 시스템
  {
    if(isBetting == true)
    {
      if (isMouseClick == false) return;
      
      // if(pointInRect(mouseX, mouseY, width / 2 + bettingAmountW - (bettingAmountW / 2), height / 2 - (bettingAmountH / 2),
      // bettingAmountW, bettingAmountH)) //베팅금 상승
      if (pointInRect(mouseX, mouseY, 1240, 850, 100, 100))
      {
        isDecreaseMoneying = false;
        increaseMoneySystem();
        isIncreaseMoneying = true;
      }
      if (pointInRect(mouseX, mouseY, 1360, 850, 100, 100))
      {
        isDecreaseMoneying = false;
        increase10MoneySystem();
        isIncreaseMoneying = true;
      }

      // else if(pointInRect(mouseX, mouseY, width / 2 - bettingAmountW - (bettingAmountW / 2), height / 2 - (bettingAmountH / 2),
      // bettingAmountW, bettingAmountH)) //베팅금 감소
      else if (pointInRect(mouseX, mouseY, 1130, 850, 100, 100))
      {
        isIncreaseMoneying = false;
        decreaseMoneySystem();
        isDecreaseMoneying = true;
      }
      else if (pointInRect(mouseX, mouseY, 1010, 850, 100, 100))
      {
        isIncreaseMoneying = false;
        decrease10MoneySystem();
        isDecreaseMoneying = true;
      }
      else if(pointInRect(mouseX, mouseY, 1020, 940, 440, 120)) // 베팅금 확정
      {
        isBetting = false;
      }
      else if(pointInRect(mouseX, mouseY, 1510, 850, 150, 100)) //올인
      {
        currentBettingMoney = currentMoney;
      }
      else if(pointInRect(mouseX, mouseY, 850, 850, 150, 100)) // 베팅금 회수
      {
        currentBettingMoney = 0;
      }

      isMouseClick = false;
    }
    else if(isBetting == false && currentBettingMoney != 0) //다시 켰을 때 베팅금 0으로 초기화
    {
      currentMoney -= currentBettingMoney;
      currentBettingMoney = 0;
    }
  }

  public void addMoney(int a) 
  {
    currentMoney += a;
  }

  public void dividendsCalculate() //배당금 계산 일단 이것도 그냥 간단하게 구현
  {
    currentMoney -= currentBettingMoney;
  }

  public void increaseMoneySystem() //베팅금 상승
  {
    if(currentMoney > currentBettingMoney)
    {
      currentBettingMoney += increaseMoney;
    }
    
    if(currentMoney < currentBettingMoney)
    {
      currentBettingMoney = currentMoney;
    }
  }

  public void increase10MoneySystem() //베팅금+10 상승
  {
    if(currentMoney > currentBettingMoney)
    {
      currentBettingMoney += increase10Money;
    }
    else if(currentMoney < currentBettingMoney)
    {
      currentBettingMoney = currentMoney;
    }
  }

  public void decreaseMoneySystem() //베팅금 감소
  {
    if(currentBettingMoney >= 0)
    {
      currentBettingMoney -= decreaseMoney;
    }
    
    if(currentBettingMoney - decreaseMoney < 0)
    {
      currentBettingMoney = 0;
    }
  }
  public void decrease10MoneySystem() //베팅금 감소
  {
    if(currentBettingMoney >= 0)
    {
      currentBettingMoney -= decrease10Money;
    }

    if(currentBettingMoney < 0)
    {
      currentBettingMoney = 0;
    }
  }

  //이 밑은 캡슐화를 위한 함수, 딱 그러기 위해서 태어난 아이들
  public boolean getIsIncreaseMoneying()
  {
    return isIncreaseMoneying;
  }
  
  public boolean getIsDecreaseMoneying()
  {
    return isDecreaseMoneying;
  }

  public boolean getIsBetting()
  {
    return isBetting;
  }
  
  public boolean getIsMouseClick()
  {
    return isMouseClick;
  }
  
  public int getCurrentMoney()
  {
    return currentMoney;
  }

  public int getDividends()
  {
    return dividends;
  }

  public int getCurrentBettingMoney()
  {
    return currentBettingMoney;
  }

  public int getIncreaseMoney()
  {
    return increaseMoney;
  }

  public int getDecreaseMoney()
  {
    return decreaseMoney;
  }

  public void setIsBetting(boolean a)
  {
    isBetting = a;
  }

  public void setIsMouseClick(boolean a)
  {
    isMouseClick = a;
  }
  
  public void setCurrentMoney(int a)
  {
    currentMoney = a;
  }

  public void setDividends(int a)
  {
    dividends = a;
  }

  public void setCurrentBettingMoney(int a)
  {
    currentBettingMoney = a;
  }
}