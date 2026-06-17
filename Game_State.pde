PImage back1; //잠금 화면
PImage back2; //세팅, 경마 시작 앱 등등
PImage back3; //전화 
PImage back4; //경마 앱 실행
PImage back5; //배팅 화면
PImage back6; //세팅 화면
PImage back7; //메세지 화면
PImage back8; //인터넷 화면
PImage back9; //비트코인 화면
PImage back10; //엔딩 화면
PImage back11; //재시작 화면

PImage endingscene;

int gameState = 1;

void settingg() {
    back1 = loadImage("background.png");
    back2 = loadImage("background1.png");
    back3 = loadImage("background2.png");
    back4 = loadImage("background3.png");
    back5 = loadImage("background4.png");
    back6 = loadImage("background5.png");
    back7 = loadImage("background6.png");
    back8 = loadImage("background7.png");
    back9 = loadImage("background8.png");
    back10 = loadImage("background9.png");
    back11 = loadImage("result.png");
    endingscene = loadImage("endingscene.png");
}

void state() {
    imageMode(CENTER);
    if (gameState == 1) image(back1, width/2, height/2); //잠금화면
    if (gameState == 2) image(back2, width/2, height/2); //일반 화면
    if (gameState == 3) image(back3, width/2, height/2); //전화
    if (gameState == 4) image(back4, width/2, height/2); //경마 앱 실행
    if (gameState == 5) image(back5, width/2, height/2); //배팅 화면
    if (gameState == 6) image(back6, width/2, height/2); //세팅 화면
    if (gameState == 7) image(back7, width/2, height/2); //메세지 화면
    if (gameState == 8) image(back8, width/2, height/2); //인터넷 화면
    if (gameState == 9) {
        // println("경주 시작");
        if(bgm.isPlaying() == false)
        {
            bgm.play();
        }

        Updates();
    }
    if (gameState == 10) image(back9, width/2, height/2); //비트코인 화면
    if (gameState == 11) image(back10, width/2, height/2);
    if (gameState == 12)
    {
        isGameRetry = true;
        image(back11, width/2, height/2);
        textSize(22);
        fill(255);
        // rank 어딨누
        text(currentRank, width / 2, height / 2);
    } 
        
    if (ending == true) {endingScene();}
}

    int[] 시발 = new int[100];

void 지금너의시발순위는(){
    for(int i = 0; i < 시발.length; i++){
        if (시발[i] != 0) continue;
        시발[i] = currentRank;
        fill(0);
    text(시발[i], width/2, height/2);
    }
}