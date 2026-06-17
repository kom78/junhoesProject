class HorseNumUI{
    private boolean showNum = true ;

    public void ShowHorseNum(String num, float posX, float posY){
        if (!showNum) return;

        textSize(30);
        text(num, posX, posY);
    }
}