function onStepHit()
    --luaDebugMode = true
    if curBeat < 704 and getProperty('startedCountdown') then
        for i = 0,getProperty('playerStrums.length')-1 do 
            setPropertyFromGroup('playerStrums', i, 'x', _G['defaultPlayerStrumX'..i]+getRandomInt(-2,2))
            setPropertyFromGroup('playerStrums', i, 'y', _G['defaultPlayerStrumY'..i]+getRandomInt(-2,2))

            setPropertyFromGroup('opponentStrums', i, 'x', _G['defaultOpponentStrumX'..i]+getRandomInt(-2,2))
            setPropertyFromGroup('opponentStrums', i, 'y', _G['defaultOpponentStrumY'..i]+getRandomInt(-2,2))
        end
    end

		

