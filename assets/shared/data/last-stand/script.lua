local dady = 0

local characterList = {}
function onBeatHit()
    if curBeat == 223 then 
        cameraFlash('game', '0xFFFFFFFF', crochet/2000, true)
        doTweenAlpha('bg', 'blackBG', 0.45, crochet/8000, 'cubeInOut')
    end
end