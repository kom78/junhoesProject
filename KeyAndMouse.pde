int selectH;
boolean isGameRetry;

void mouseReleased()
{
  if(mouseButton == LEFT) // 중첩현상 방지
  {
    bettingSystem.setIsMouseClick(true);
  }

  if(mouseButton == RIGHT)
  {
    bettingSystem.addMoney(1000);  
  }

  if (gameState == 1) { // 잠금화면에서 태블릿 안에 클릭해야 시작
    if ((mouseX > 415) && (mouseX < 815)) { 
      if ((mouseY > 65) && (mouseY < 610)) {
        gameState = 2;
      }
    }
  }
  
  else if (gameState == 2) { 
    // 전화 화면 들어가기
    if (mouseX > 465 && mouseX < 542 && mouseY > 485 && mouseY < 565) {
      gameState = 3;
    }
    // 경마 앱 들어가기
    else if (mouseX > 460 && mouseX < 530 && mouseY > 100 && mouseY < 180) {
      gameState = 4;
    }
    // 세팅 화면 들어가기
    else if (mouseX > 675 && mouseX < 775 && mouseY > 100 && mouseY < 180) {
      gameState = 6;
    }
    // 메세지 화면 들어가기
    else if (mouseX > 585 && mouseX < 665 && mouseY > 485 && mouseY < 565) {
      gameState = 7;
    }
    // 인터넷 화면 들어가기
    else if (mouseX > 700 && mouseX < 785 && mouseY > 485 && mouseY < 565) {
      gameState = 8;
    }
    // 비트코인 앱 들어가기
    else if (mouseX > 578 && mouseX < 656 && mouseY > 100 && mouseY < 178) {
      gameState = 10;
    }
    else if (mouseX > 457 && mouseX < 535 && mouseY > 232 && mouseY < 397) {
        gameState = 11;
    }
  }
  else if (gameState == 4) { 
    // 말 선택 UI
    if (mouseX > 615 && mouseX < 790) {
      if (mouseY > 100 && mouseY < 150) { selectH = 0; select(); }
      else if (mouseY > 200 && mouseY < 250) { selectH = 1; select(); }
      else if (mouseY > 310 && mouseY < 450) { selectH = 2; select(); }
      else if (mouseY > 420 && mouseY < 500) { selectH = 3; select(); }
      else if (mouseY > 520 && mouseY < 650) { selectH = 4; select(); }
    }
    // 뒤로 가기
    if (mouseX > 430 && mouseX < 460 && mouseY > 77 && mouseY < 95) {
      gameState = 2;
    }
  }
  else if (gameState == 5) { // 배팅 화면
    // 아마 레이스 시작
    if (mouseX > 530 && mouseX < 700 && mouseY > 500 && mouseY < 560) {
      if(bettingSystem.getCurrentBettingMoney() != 0)
        {
            BettingNpc();
            Settings();
            초기화();
            gameState = 9;
        }
    }
    // 항상 배팅 시스템 가동
    bettingSystem.setIsBetting(true);
  }
  else if (gameState == 10) { // 비트코인 화면
    // 채굴하기
    if (mouseX > 494 && mouseX < 750 && mouseY > 375 && mouseY < 444) {
      mining.makeMoney();
    }
    // 뒤로 가기
    if (mouseX > 430 && mouseX < 460 && mouseY > 77 && mouseY < 95) {
      gameState = 2;
    }
  }
  
  // ★ 수정된 gameState == 11 영역 (엔딩과 뒤로가기를 함께 처리)
  else if (gameState == 11) {
    // 엔딩 버튼 클릭
    if (mouseX > 542 && mouseX < 692 && mouseY > 340 && mouseY < 390) {
        ending = true;
    }
    // 뒤로 가기 클릭
    if (mouseX > 430 && mouseX < 460 && mouseY > 77 && mouseY < 95) {
      gameState = 2;
    }
  }
  else if (gameState == 12)
  {
    if(mouseX > 380 && mouseX < 820 && mouseY > 568 && mouseY < 675 && isGameRetry == true)
    {
        gameState = 2;
        isGameRetry = false;
    }
  }
  
  // ★ 수정된 공통 영역 (조건에서 gameState == 11 제거)
  else if (gameState == 3 || gameState == 6 || gameState == 7 || gameState == 8) {
    if (mouseX > 430 && mouseX < 460 && mouseY > 77 && mouseY < 95) {
      gameState = 2;
    }
  }
}