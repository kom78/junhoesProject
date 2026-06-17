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
    textSize(20);
    fill(0);
    text(bettingSystem.getCurrentMoney(), 495, 315);
    if (bettingSystem.getCurrentMoney() >= 1000000) {
      noFill();
      rect(540, 340, 150, 50);
      text("pay off debt", 560, 375);
    }
  }
}

void miningDisplay()
{
  textMode(CENTER);
  textSize(20);
  fill(0);
  text(bettingSystem.getCurrentMoney(), 560, 195);
}

void chooseBettingAmountDisplay() //베팅할 금액 선택 인터페이스
{
  textSize(50);
  textMode(CENTER);
  //금액 표시
  fill(0);
  text(bettingSystem.getCurrentBettingMoney(), 475, 390);

  textSize(20);
  textMode(CENTER);
  text(bettingSystem.getCurrentMoney(), 575, 320);

  if (mousePressed && mouseX > 430 && mouseX < 460 && mouseY > 75 && mouseY < 95) {
    gameState = 2;
  }
}