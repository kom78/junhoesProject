// 파라미터 순서로 말들의 이속을 변경 가능한 짜스 코드임ㅇㅇ
// 코드 고치지 마세용
// 버그 터지면 일단 이 코드 봐야됨ㅇㅇ
void SetMoveAllSpeed(float x, float xx, float xxx, float xxxx, float xxxxx){
    if (currentHorse[0] == null) return; currentHorse[0].SetMoveSpeed(x);
    if (currentHorse[1] == null) return; currentHorse[1].SetMoveSpeed(xx);
    if (currentHorse[2] == null) return; currentHorse[2].SetMoveSpeed(xxx);
    if (currentHorse[3] == null) return; currentHorse[3].SetMoveSpeed(xxxx);
    if (currentHorse[4] == null) return; currentHorse[4].SetMoveSpeed(xxxxx);
}