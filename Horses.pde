class SimpleHorse extends HorseDefs{
    public SimpleHorse(String image1, String image2, String image3, String image4, String image5) { horseRun = new PImage[5]; collider = new Collider(55/1.5, 55/1.5); 
    
        horseRun[0] = loadImage(image1);
        horseRun[1] = loadImage(image2);
        horseRun[2] = loadImage(image3);
        horseRun[3] = loadImage(image4);
        horseRun[4] = loadImage(image5);
    }

    // 초기화 함수는 setup에서 다뤄야함ㅇㅇ
    // @Override
    // public void InitializeImg(){
    //     horseRun[0] = loadImage("Horse1.png");
    //     horseRun[1] = loadImage("Horse2.png");
    //     horseRun[2] = loadImage("Horse3.png");
    //     horseRun[3] = loadImage("Horse4.png");
    //     horseRun[4] = loadImage("Horse5.png");
    // }

    @Override
    public void InitializePos(float currentPosX, float currentPosY){
        this.currentPosX = currentPosX;
        this.currentPosY = currentPosY;
    }

    // Draw함수 부터는 draw에서

    // 이미지 없으면 실행불가
    @Override
    public void DrawImg(){
        // 임시로 생각없이 만듬 청년ㅇㅇ
        if (gameEnd) { fill(0); imageMode(CENTER); image(horseRun[0], currentPosX, currentPosY, 55/1.5, 55/1.5); return;}

        for (int i = 0; i < horseRun.length; i++) {
            if (horseRun[i] == null) return;
        }

        fill(0);
        imageMode(CENTER);
        image(horseRun[currentImgNum], currentPosX, currentPosY, 55/1.5, 55/1.5);

        // 로직
        // 테스트로 ellipse로 실험중
        // fill(0);
        // ellipse(currentPosX, currentPosY, 15, 15);

        timer++;

        if (timer < endTimer) return; 

        timer = 0;
        currentImgNum++;

        if (currentImgNum > horseRun.length-1) currentImgNum = 0;
    }

    @Override
    public void DrawCollider(){
        collider.DrawCollider(currentPosX, currentPosY);
    }

    @Override
    public void Movement(){
        // 로직
        // 일단 경기장 끝이 없으니까 화면을 끝을 경기장 끝으로 지정
        // currentPosX + (collider.GetScaleX() /2 ) 이걸로 충돌 계산하면됨ㅇㅇ
        if (currentPosX + (collider.GetScaleX() /2 ) > width-endLineDist) {
            gameEnd = true; 
            return; 
        }

         currentPosX += moveSpeed * 1.2;
        currentPosX += collider.딱딱한벽에맞으면아파요시발(currentPosX);
    }

    // 프로퍼티 모음
    @Override
    public void SetMoveSpeed(float moveSpeed){
        this.moveSpeed = moveSpeed;
    }

    @Override
    public void SetGameEnd(boolean gameEnd){
        this.gameEnd = gameEnd;
    }

    @Override
    public float GetMoveSpeed(){
        return moveSpeed;
    }

    // @Override
    // // 나누기 인것을 잊지말것!!!
    // public void ModifyEndTimer(float value){ if (value < endTimer ) endTimer = value; else endTimer = 0.1f; }

    @Override
    public float GetCurrentPosX(){ return currentPosX; }
    
    @Override
    public float GetCurrentPosY(){ return currentPosY; }

    @Override
    public boolean GetGameEnd(){ return gameEnd; }
}


// 나의 귀여운 작은 말 //빨간 대가리

class CuteHorse extends HorseDefs{
    public CuteHorse(String image1, String image2, String image3, String image4, String image5) { horseRun = new PImage[5]; collider = new Collider(55/1.5, 55/1.5); 
    
        horseRun[0] = loadImage(image1);
        horseRun[1] = loadImage(image2);
        horseRun[2] = loadImage(image3);
        horseRun[3] = loadImage(image4);
        horseRun[4] = loadImage(image5);
    }

    // 초기화 함수는 setup에서 다뤄야함ㅇㅇ
    // @Override
    // public void InitializeImg(){
    //     horseRun[0] = loadImage("Horse1.png");
    //     horseRun[1] = loadImage("Horse2.png");
    //     horseRun[2] = loadImage("Horse3.png");
    //     horseRun[3] = loadImage("Horse4.png");
    //     horseRun[4] = loadImage("Horse5.png");
    // }

    @Override
    public void InitializePos(float currentPosX, float currentPosY){
        this.currentPosX = currentPosX;
        this.currentPosY = currentPosY;
    }

    // Draw함수 부터는 draw에서

    // 이미지 없으면 실행불가
    @Override
    public void DrawImg(){
        // 임시로 생각없이 만듬 청년ㅇㅇ
        if (gameEnd) { fill(0); imageMode(CENTER); image(horseRun[0], currentPosX, currentPosY, 55/1.5, 55/1.5); return;}

        for (int i = 0; i < horseRun.length; i++) {
            if (horseRun[i] == null) return;
        }

        fill(0);
        imageMode(CENTER);
        image(horseRun[currentImgNum], currentPosX, currentPosY, 55/1.5, 55/1.5);

        // 로직
        // 테스트로 ellipse로 실험중
        // fill(0);
        // ellipse(currentPosX, currentPosY, 15, 15);

        timer++;

        if (timer < endTimer) return; 

        timer = 0;
        currentImgNum++;

        if (currentImgNum > horseRun.length-1) currentImgNum = 0;
    }

    @Override
    public void DrawCollider(){
        collider.DrawCollider(currentPosX, currentPosY);
    }

    @Override
    public void Movement(){
        // 로직
        // 일단 경기장 끝이 없으니까 화면을 끝을 경기장 끝으로 지정
        // currentPosX + (collider.GetScaleX() /2 ) 이걸로 충돌 계산하면됨ㅇㅇ
        if (currentPosX + (collider.GetScaleX() /2 ) > width - endLineDist) { gameEnd = true; return; }


        // 얘는 걍 랜덤속도 없음 청년
        
        currentPosX += 3.6;
        currentPosX += collider.딱딱한벽에맞으면아파요시발(currentPosX);
    }

    // 프로퍼티 모음
    @Override
    public void SetMoveSpeed(float moveSpeed){
        this.moveSpeed = moveSpeed;
    }

    @Override
    public void SetGameEnd(boolean gameEnd){
        this.gameEnd = gameEnd;
    }

    @Override
    public float GetMoveSpeed(){
        return moveSpeed;
    }

    // @Override
    // // 나누기 인것을 잊지말것!!!
    // public void ModifyEndTimer(float value){ if (value < endTimer ) endTimer = value; else endTimer = 0.1f; }

    @Override
    public float GetCurrentPosX(){ return currentPosX; }
    
    @Override
    public float GetCurrentPosY(){ return currentPosY; }

    @Override
    public boolean GetGameEnd(){ return gameEnd; }
}



// 낙타

class Nakta extends HorseDefs{
    public Nakta(String image1, String image2, String image3, String image4, String image5) { horseRun = new PImage[5]; collider = new Collider(55/1.5, 55/1.5); 
    
        horseRun[0] = loadImage(image1);
        horseRun[1] = loadImage(image2);
        horseRun[2] = loadImage(image3);
        horseRun[3] = loadImage(image4);
        horseRun[4] = loadImage(image5);
    }

    // 초기화 함수는 setup에서 다뤄야함ㅇㅇ
    // @Override
    // public void InitializeImg(){
    //     horseRun[0] = loadImage("Horse1.png");
    //     horseRun[1] = loadImage("Horse2.png");
    //     horseRun[2] = loadImage("Horse3.png");
    //     horseRun[3] = loadImage("Horse4.png");
    //     horseRun[4] = loadImage("Horse5.png");
    // }

    @Override
    public void InitializePos(float currentPosX, float currentPosY){
        this.currentPosX = currentPosX;
        this.currentPosY = currentPosY;
    }

    // Draw함수 부터는 draw에서

    // 이미지 없으면 실행불가
    @Override
    public void DrawImg(){
        // 임시로 생각없이 만듬 청년ㅇㅇ
        if (gameEnd) { fill(0); imageMode(CENTER); image(horseRun[0], currentPosX, currentPosY, 55/1.5, 55/1.5); return;}

        for (int i = 0; i < horseRun.length; i++) {
            if (horseRun[i] == null) return;
        }

        fill(0);
        imageMode(CENTER);
        image(horseRun[currentImgNum], currentPosX, currentPosY, 55/1.5, 55/1.5);

        // 로직
        // 테스트로 ellipse로 실험중
        // fill(0);
        // ellipse(currentPosX, currentPosY, 15, 15);

        timer++;

        if (timer < endTimer) return; 

        timer = 0;
        currentImgNum++;

        if (currentImgNum > horseRun.length-1) currentImgNum = 0;
    }

    @Override
    public void DrawCollider(){
        collider.DrawCollider(currentPosX, currentPosY);
    }

    @Override
    public void Movement(){
        // 로직
        // 일단 경기장 끝이 없으니까 화면을 끝을 경기장 끝으로 지정
        // currentPosX + (collider.GetScaleX() /2 ) 이걸로 충돌 계산하면됨ㅇㅇ
        if (currentPosX + (collider.GetScaleX() /2 ) > width - endLineDist) { gameEnd = true; return; }


        // 얘는 걍 랜덤속도 없음 청년

        naktaTimer++;

        if (naktaTimer < 35) return; 
        naktaTimer = 0;
        
        currentPosX += 55/1.5 * moveSpeed;
        currentPosX += collider.딱딱한벽에맞으면아파요시발(currentPosX);

        if (currentPosX > width) currentPosX = width - 10; 
    }

    // 프로퍼티 모음
    @Override
    public void SetMoveSpeed(float moveSpeed){
        this.moveSpeed = moveSpeed;
    }
    
    @Override
    public void SetGameEnd(boolean gameEnd){
        this.gameEnd = gameEnd;
    }

    @Override
    public float GetMoveSpeed(){
        return moveSpeed;
    }

    // @Override
    // // 나누기 인것을 잊지말것!!!
    // public void ModifyEndTimer(float value){ if (value < endTimer ) endTimer = value; else endTimer = 0.1f; }

    @Override
    public float GetCurrentPosX(){ return currentPosX; }
    
    @Override
    public float GetCurrentPosY(){ return currentPosY; }
    
    @Override
    public boolean GetGameEnd(){ return gameEnd; }
}


// 찬민말
class 찬민 extends HorseDefs{
        public 찬민(String image1, String image2, String image3, String image4, String image5) { horseRun = new PImage[5]; collider = new Collider(55/1.5, 55/1.5); 
    
        horseRun[0] = loadImage(image1);
        horseRun[1] = loadImage(image2);
        horseRun[2] = loadImage(image3);
        horseRun[3] = loadImage(image4);
        horseRun[4] = loadImage(image5);
    }

    // 초기화 함수는 setup에서 다뤄야함ㅇㅇ
    // @Override
    // public void InitializeImg(){
    //     horseRun[0] = loadImage("Horse1.png");
    //     horseRun[1] = loadImage("Horse2.png");
    //     horseRun[2] = loadImage("Horse3.png");
    //     horseRun[3] = loadImage("Horse4.png");
    //     horseRun[4] = loadImage("Horse5.png");
    // }

    @Override
    public void InitializePos(float currentPosX, float currentPosY){
        this.currentPosX = currentPosX;
        this.currentPosY = currentPosY;
        lastPosY = currentPosY;
    }

    // Draw함수 부터는 draw에서

    // 이미지 없으면 실행불가
    @Override
    public void DrawImg(){
        // 임시로 생각없이 만듬 청년ㅇㅇ
        if (gameEnd) { fill(0); imageMode(CENTER); image(horseRun[0], currentPosX, currentPosY, 85, 85); return;}

        for (int i = 0; i < horseRun.length; i++) {
            if (horseRun[i] == null) return;
        }

        fill(0);
        imageMode(CENTER);
        image(horseRun[currentImgNum], currentPosX, currentPosY, 85, 85);

        // 로직
        // 테스트로 ellipse로 실험중
        // fill(0);
        // ellipse(currentPosX, currentPosY, 15, 15);

        timer++;

        if (timer < endTimer) return; 

        timer = 0;
        currentImgNum++;

        if (currentImgNum > horseRun.length-1) currentImgNum = 0;
    }

    @Override
    public void DrawCollider(){
        collider.DrawCollider(currentPosX, currentPosY);
    }

    @Override
    public void Movement(){
        if (isSkill) return;
        // 로직
        // 일단 경기장 끝이 없으니까 화면을 끝을 경기장 끝으로 지정
        // currentPosX + (collider.GetScaleX() /2 ) 이걸로 충돌 계산하면됨ㅇㅇ
        if (currentPosX + (collider.GetScaleX() /2 ) > width-endLineDist) {
            gameEnd = true; 
            return; 
        }

        currentPosX += moveSpeed * 1.5f;
        currentPosX += collider.딱딱한벽에맞으면아파요시발(currentPosX);
    }

    @Override
    public void 찬민이의개쩌는반칙기술임청년(){
        if (gameEnd) { currentPosY = lastPosY; return; }
        skillTime++;
        isSkill = true;
        print(skillTime + "\n");
        currentPosY -= 0.003f * frameCount;
        if (skillTime < skillEndTime) return;
        isSkill = false;
        currentPosY = lastPosY;
        skillTime = 0; 
        a -= 15;
        b -= 15;
        c -= 15;
        d -= 15;
        f -= 15;
        currentPosX+=45; 
    }

    // 프로퍼티 모음
    @Override
    public void SetMoveSpeed(float moveSpeed){
        this.moveSpeed = moveSpeed;
    }
    
    @Override
    public void SetGameEnd(boolean gameEnd){
        this.gameEnd = gameEnd;
    }

    @Override
    public float GetMoveSpeed(){
        return moveSpeed;
    }

    // @Override
    // // 나누기 인것을 잊지말것!!!
    // public void ModifyEndTimer(float value){ if (value < endTimer ) endTimer = value; else endTimer = 0.1f; }

    @Override
    public float GetCurrentPosX(){ return currentPosX; }
    
    @Override
    public float GetCurrentPosY(){ return currentPosY; }
    
    @Override
    public boolean GetGameEnd(){ return gameEnd; }
}