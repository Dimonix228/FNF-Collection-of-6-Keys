local snowingSpeed = 2

function onCreatePost()
    

    makeLuaSprite("sky", "MansionBG/sky", -400, -400)
    addLuaSprite("sky", false)
    scaleObject("sky", 2, 2, true)
    setScrollFactor("sky", 0, 0, true)

    makeLuaSprite("city", "MansionBG/city", -400, -400)
    addLuaSprite("city", false)
    scaleObject("city", 2, 2, true)
    setScrollFactor("city", 0.05, 0.05, true)

    makeLuaSprite("city2", "MansionBG/city2", -400, -400)
    addLuaSprite("city2", false)
    scaleObject("city2", 2, 2, true)
    setScrollFactor("city2", 0.1, 0.1, true)

    makeLuaSprite("city3", "MansionBG/city3", -400, -400)
    addLuaSprite("city3", false)
    scaleObject("city3", 2, 2, true)
    setScrollFactor("city3", 0.15, 0.15, true)

    makeLuaSprite("Floor2", "MansionBG/Floor2", -1700, -1000)
    addLuaSprite("Floor2", false)
    scaleObject("Floor2", 1, 1, true)
    setPerspective("Floor2", 0.7)

    makeLuaSprite("Snow", "MansionBG/Snow", 500, 200)
    addLuaSprite("Snow", false)
    scaleObject("Snow", 0.8, 0.8, true)
    setScrollFactor("Snow", 0.5, 0.5, true)

    makeLuaSprite("Chimneee", "MansionBG/Chimneee", -200, 200)
    addLuaSprite("Chimneee", false)
    scaleObject("Chimneee", 0.3, 0.3, true)
    setScrollFactor("Chimneee", 0.5, 0.5, true)

    makeLuaSprite("snowing", "MansionBG/Snowing", -400, -900)
    addLuaSprite("snowing", true)
    scaleObject("snowing", 2, 2, true)
    setScrollFactor("snowing", 0.5, 0.5, true)
    setObjectCamera("snowing", 'camHUD')

    makeLuaSprite("snowing2", "MansionBG/Snowing", -400, 100)
    addLuaSprite("snowing2", true)
    scaleObject("snowing2", 2, 2, true)
    setScrollFactor("snowing2", 0.5, 0.5, true)
    setObjectCamera("snowing2", 'camHUD')

    

    local a = 0.9
    local b = 900
    local c = 0.6

    setProperty('gf.scale.x', a)
    setProperty('gf.scale.y', a)
    setProperty('gf.x', 900)
    setProperty('gf.y', -200)
    setScrollFactor('gfGroup', c, c)

    setProperty('boyfriendGroup.scale.x', a)
    setProperty('boyfriendGroup.scale.y', a)
    setProperty('boyfriendGroup.y', -100)
    setScrollFactor('boyfriendGroup', c, c)

    setProperty('dad.scale.x', a)
    setProperty('dad.scale.y', a)
    setProperty('dad.x', 0)
    setProperty('dad.y', -100)
    setScrollFactor('dadGroup', c, c)

    --setPerspective("s", 0.5)
    
    setVanishOffset(nil, -300, 80)

    setObjectOrder('sky', 1);
    setObjectOrder('city', 2);
    setObjectOrder('city2', 3);
    setObjectOrder('city3', 4);
    setObjectOrder('Floor2', 5);
    setObjectOrder('Snow', 6);
    setObjectOrder('Chimneee', 7);
    setObjectOrder('gfGroup', 8);
    setObjectOrder('boyfriendGroup', 9);
    setObjectOrder('dadGroup', 10);

    --[[
    if string.lower(getProperty('songName')) == 'power-link' then
        setProperty('boyfriendGroup.x', 700)
    end
    ]]

    setProperty('camFollow.y', getProperty('dad.y') + 100)

end

function onUpdatePost()

    setProperty('snowing.y', getProperty('snowing.y') + snowingSpeed)
    setProperty('snowing2.y', getProperty('snowing2.y') + snowingSpeed)

    if getProperty('snowing.y') > 800 then 
        setProperty('snowing.y', -getProperty('snowing.height'))
    end

    if getProperty('snowing2.y') > 800 then 
        setProperty('snowing2.y', -getProperty('snowing2.height'))
    end

    if getProperty('mustHitSection') then
        setProperty('camFollow.y', getProperty('dad.y') - 30000)
    end
end

function onStepHit()
    --[[
    if songName == 'Eruption' then
        if curStep == 1024 then
            setProperty("charge.visible", true)
            cameraShake('game', 0.025, 0.35)
        end
        if curStep == 1054 then
            doTweenAlpha('chargeAlphaTween', 'charge', 0, 1, 'quadOut')
        end
    end
    ]]
end