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
    if ((mouseX > 830) && (mouseX < 1630)) { 
      if ((mouseY > 131) && (mouseY < 1220)) {
        gameState = 2;
      }
    }
  }
  
  else if (gameState == 2) { 
    // 전화 화면 들어가기
    if (mouseX > 930 && mouseX < 1085 && mouseY > 970 && mouseY < 1130) {
      gameState = 3;
    }
    // 경마 앱 들어가기
    else if (mouseX > 920 && mouseX < 1080 && mouseY > 200 && mouseY < 360) {
      gameState = 4;
    }
    // 세팅 화면 들어가기
    else if (mouseX > 1390 && mouseX < 1550 && mouseY > 200 && mouseY < 360) {
      gameState = 6;
    }
    // 메세지 화면 들어가기
    else if (mouseX > 1170 && mouseX < 1330 && mouseY > 970 && mouseY < 1130) {
      gameState = 7;
    }
    // 인터넷 화면 들어가기
    else if (mouseX > 1400 && mouseX < 1570 && mouseY > 970 && mouseY < 1130) {
      gameState = 8;
    }
    // 비트코인 앱 들어가기
    else if (mouseX > 1157 && mouseX < 1313 && mouseY > 200 && mouseY < 356) {
      gameState = 10;
    }
    else if (mouseX > 915 && mouseX < 1070 && mouseY > 465 && mouseY < 615) {
        gameState = 11;
    }
  }
  else if (gameState == 4) { 
    // 말 선택 UI
    if (mouseX > 1230 && mouseX < 1580) {
      if (mouseY > 200 && mouseY < 300) { selectH = 0; select(); }
      else if (mouseY > 400 && mouseY < 500) { selectH = 1; select(); }
      else if (mouseY > 600 && mouseY < 700) { selectH = 2; select(); }
      else if (mouseY > 800 && mouseY < 900) { selectH = 3; select(); }
      else if (mouseY > 1000 && mouseY < 1100) { selectH = 4; select(); }
    }
    // 뒤로 가기
    if (mouseX > 865 && mouseX < 920 && mouseY > 155 && mouseY < 190) {
      gameState = 2;
    }
  }
  else if (gameState == 5) { // 배팅 화면
    // 아마 레이스 시작
    if (mouseX > 1063 && mouseX < 1419 && mouseY > 1003 && mouseY < 1129) {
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
    if (mouseX > 989 && mouseX < 1500 && mouseY > 750 && mouseY < 888) {
      mining.makeMoney();
    }
    // 뒤로 가기
    if (mouseX > 865 && mouseX < 920 && mouseY > 155 && mouseY < 190) {
      gameState = 2;
    }
  }
  
  // ★ 수정된 gameState == 11 영역 (엔딩과 뒤로가기를 함께 처리)
  else if (gameState == 11) {
    // 엔딩 버튼 클릭
    if (mouseX > 1085 && mouseX < 1385 && mouseY > 680 && mouseY < 780) {
        ending = true;
    }
    // 뒤로 가기 클릭
    if (mouseX > 865 && mouseX < 920 && mouseY > 155 && mouseY < 190) {
      gameState = 2;
    }
  }
  else if (gameState == 12)
  {
    if(mouseX > 1024 && mouseX < 1375 && mouseY > 921 && mouseY < 1008 && isGameRetry == true)
    {
        gameState = 2;
        isGameRetry = false;
    }
  }
  
  // ★ 수정된 공통 영역 (조건에서 gameState == 11 제거)
  else if (gameState == 3 || gameState == 6 || gameState == 7 || gameState == 8) {
    if (mouseX > 865 && mouseX < 920 && mouseY > 155 && mouseY < 190) {
      gameState = 2;
    }
  }
}