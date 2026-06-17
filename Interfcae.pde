int bettingAmountW; // 이 새끼 SettingAll에서 초기화 시켜놈
int bettingAmountH; // 얘도

boolean ending = false;

PImage decreaseBotton; // 얘도
PImage increaseBotton; // 얘도
PImage amountDisplay; // 얘도

void interfaceUpdate()
{
  if(gameState == 5) // 베팅 시스템 인터페이스
  {
    chooseBettingAmountDisplay();
  }
  else if (gameState == 10)
  {
    miningDisplay();
  }
  else if (gameState == 11 && ending != true) {
    textMode(CENTER);
    textSize(50);
    fill(0);
    text(bettingSystem.getCurrentMoney(), 990, 630);
    if (bettingSystem.getCurrentMoney() >= 1000000) {
      noFill();
      rect(1085, 680, 300, 100);
      text("pay off debt", 1115, 750);
    }
  }
}

void miningDisplay()
{
  textMode(CENTER);
  textSize(50);
  fill(0);
  text(bettingSystem.getCurrentMoney(), 1135, 390);
}

void chooseBettingAmountDisplay() //베팅할 금액 선택 인터페이스
{
  textSize(70);
  textMode(CENTER);
  //금액 표시
  fill(0);
  text(bettingSystem.getCurrentBettingMoney(), 950, 780);

  textSize(50);
  textMode(CENTER);
  text(bettingSystem.getCurrentMoney(), 1150, 640);

  if (mousePressed && mouseX > 865 && mouseX < 920 && mouseY > 155 && mouseY < 190) {
    gameState = 2;
  }
}