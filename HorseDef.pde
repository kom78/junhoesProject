class HorseDefs{
    public HorseDefs() { }

    protected Collider collider;

    protected PImage[] horseRun;

    protected float currentPosX = 0;
    protected float currentPosY = 0;

    protected int endLineDist = 155/2;

    protected float moveSpeed = 0;

    protected int currentImgNum = 0;

    protected float timer = 0;
    protected float endTimer = 5;

    // 낙타용 // 이럼 nakta 클래스에 만들어주면 된 거 아니야?
    protected float naktaTimer = 0;

    protected boolean gameEnd = false;

    // public void InitializeImg(){}

    float skillTime = 0;
    float skillEndTime = 200;
    boolean isSkill = false;

    float lastPosY;

    public void InitializePos(float currentPosX, float currentPosY){}

    public void DrawImg(){}

    public void DrawCollider(){}

    public void Movement(){}

    public void SetMoveSpeed(float moveSpeed){}

    public void SetGameEnd(boolean gameEnd){};

    public float GetMoveSpeed(){ return moveSpeed; }
    
    // 나누기 인것을 잊지말것!!!
    // public void ModifyEndTimer(float value){}
    
    public float GetCurrentPosX(){ return currentPosX; }
    public float GetCurrentPosY(){ return currentPosY; }

    public boolean GetGameEnd(){ return gameEnd; }



    public void 찬민이의개쩌는반칙기술임청년(){}

}
