function initMod(mod)
{
    mod.createSubMod('speed', 1.0);
    mod.noteMath = function(noteData, lane, curPos, pf)
    {
        var speed = PlayState.SONG.speed;
        var time = Conductor.songPosition-(curPos/speed);
        var moveSpeed = mod.subValues.get('speed').value;
        noteData.x += Math.sin(time*0.001*3*moveSpeed)*320*mod.currentValue;
        noteData.z += Math.cos(time*0.001*3*moveSpeed)*320*mod.currentValue;
    };
    mod.strumMath = function(noteData, lane, pf)
    {
        var moveSpeed = mod.subValues.get('speed').value;
        noteData.x += Math.sin(Conductor.songPosition*0.001*3*moveSpeed)*320*mod.currentValue;
        noteData.z += Math.cos(Conductor.songPosition*0.001*3*moveSpeed)*320*mod.currentValue;
    };
}