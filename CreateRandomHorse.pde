int currentNum = 0;

float a;
float b;
float c;
float d;
float f;

float timer = 0;
float endTimer = 50;

void MakeRanHorse(){
    // 여기는 좆같아서 gpt로 리펙토링함 청년ㅇㅇ
    currentNum = 0;

    boolean[] used = new boolean[horses.length];

    while(currentNum < currentHorse.length){

        int index = int(random(horses.length));

        if(horses[index] == null) continue;
        if(used[index]) continue;

        used[index] = true;
        currentHorse[currentNum] = horses[index];
        currentNum++;
    }
}

int CreateRanValue(){
    return int(random(0, 10));
}

float CreateRanValueForSpeed(){
    // 심심해서 -1로 바꿈
    return random(-1, 7);
}

void CreateRandomSpeed(){
    timer++;

    if (timer < endTimer) return;

    a = CreateRanValueForSpeed();
    b = CreateRanValueForSpeed();
    c = CreateRanValueForSpeed();
    d = CreateRanValueForSpeed();
    f = CreateRanValueForSpeed();

    timer = 0;
}