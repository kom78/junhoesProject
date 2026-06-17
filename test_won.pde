SoundFile endingSound;

void select() {
    println("선택말의 비율:", hr.ratio[selectH]); //selectH 0부터 시작
    println("선택말 번호: ", selectH + 1);
    
    gameState = 5;
}

void endingScene() {
    image(endingscene, width/2, height/2);

    if(endingSound.isPlaying() == false) 
        endingSound.play();
        // 지금너의시발순위는();
}