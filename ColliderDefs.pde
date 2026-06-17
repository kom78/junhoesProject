class Collider{
    public Collider(float x, float y) { scaleX = x; scaleY = y; }
    
    private float scaleX;
    private float scaleY;

    // 테스트 용으로 콜라이더 범위 보기
    private boolean showCollider = false;

    public void DrawCollider(float currentPosX, float currentPosY){
        if (scaleX < 0 || scaleY < 0) return;

        if (showCollider) fill(0, 255, 0); else fill(255, 255, 255, 0);

        noStroke();
        rectMode(CENTER);

        rect(currentPosX, currentPosY, scaleX, scaleY);
    }

    public float 딱딱한벽에맞으면아파요시발(float currentPosX){
        if (currentPosX < 55/1.5) return 55.1/1.5;
        else return 0;
    }

    public float GetScaleX(){
        return scaleX;
    }
}