void Updates(){
    background(255);
    TraceBackGroundDraw();

    HorseManagemet();
    HorseUIUpdate();

    // 이거 테스트임 지워야됨ㅇㅇ
    SetMoveAllSpeed(a, b, c, d, f);
    CreateRandomSpeed();
    찬민이의기술();

    승리확인조건이다맨이야();
}
// Update 에 넣을 함수 설정

void HorseManagemet(){
    for(int i = 0; i < currentHorse.length; i++){
        if (currentHorse[i] == null) continue;

        currentHorse[i].DrawCollider();
        currentHorse[i].DrawImg();
        currentHorse[i].Movement();
    }
}

void 찬민이의기술(){
    for (int i = 0; i < currentHorse.length; i++){
        if (currentHorse[i] == _찬민) _찬민.찬민이의개쩌는반칙기술임청년();
    }
}

void HorseUIUpdate(){
    // -25로 임시 간격 설정함 청년ㅇㅇ
    if (currentHorse[0] != null) horse1.ShowHorseNum("1", currentHorse[0].GetCurrentPosX()-50, currentHorse[0].GetCurrentPosY()-50);
    if (currentHorse[1] != null) horse1.ShowHorseNum("2", currentHorse[1].GetCurrentPosX()-50, currentHorse[1].GetCurrentPosY()-50);
    if (currentHorse[2] != null) horse1.ShowHorseNum("3", currentHorse[2].GetCurrentPosX()-50, currentHorse[2].GetCurrentPosY()-50);
    if (currentHorse[3] != null) horse1.ShowHorseNum("4", currentHorse[3].GetCurrentPosX()-50, currentHorse[3].GetCurrentPosY()-50);
    if (currentHorse[4] != null) horse1.ShowHorseNum("5", currentHorse[4].GetCurrentPosX()-50, currentHorse[4].GetCurrentPosY()-50);
}

void TraceBackGroundDraw(){
    imageMode(CENTER);
    image(t_background, width/2, height/2+100, width, height*1.2);
}

//게임 제작 테스트
void keyPressed(){
    if (keyPressed && keyCode == '1') a -= 10;
    if (keyPressed && keyCode == '2') b -= 10;
    if (keyPressed && keyCode == '3') c -= 10;
    if (keyPressed && keyCode == '4') d -= 10;
    if (keyPressed && keyCode == '5') f -= 10;

    if(keyCode == ' ')
    {
        gameClose = true;
    }
    if(keyCode == 'r')
    {
        bettingSystem.setCurrentMoney(10000000);
    }
}