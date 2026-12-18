function initMod(mod)
{
    mod.noteMath = function(noteData, lane, curPos, pf)
    {
        var shift = mod.currentValue*30;
        if (lane % 2 == 0)
            shift *= -1;
        //if (Modifier.beat % 2 >= 1)
            //shift *= -1;
        //noteData.scaleX += shift*mod.currentValue*0.005;
        //noteData.scaleY -= shift*mod.currentValue*0.005;
        noteData.angle += mod.currentValue*shift*0.35;

        noteData.y += mod.currentValue*shift;
        
    };
    mod.strumMath = function(noteData, lane, pf)
    {
        mod.noteMath(noteData, lane, 0, pf);
    };
}