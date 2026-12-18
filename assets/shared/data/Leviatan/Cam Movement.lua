

local curCamX = 0
local curCamY = 0

local camOffsetX = 0
local camOffsetY = 0

function onUpdatePost(elapsed)
    setProperty('camFollow.x', curCamX + camOffsetX) 
    setProperty('camFollow.y', curCamY + camOffsetY) 
end
function onCreatePost()
    curCamX = getProperty('camFollow.x')
    curCamY = getProperty('camFollow.y')
end

function onEvent(name, value1, value2)
    if name == 'luaNoteHit' then 
        goodNoteHit(0, tonumber(value1), '', false)
	end
end
function goodNoteHit(id, direction, noteType, isSustainNote)
    if not isSustainNote then 
        if direction == 0 then 
            camOffsetX = 0
            camOffsetY = 0
            camOffsetX = -getProperty('boyfriend.height')/20
        elseif direction == 1 then 
            camOffsetX = 0
            camOffsetY = 0
            camOffsetY = getProperty('boyfriend.height')/20
        elseif direction == 2 then 
            camOffsetX = 0
            camOffsetY = 0
            camOffsetY = -getProperty('boyfriend.height')/20
        elseif direction == 3 then 
            camOffsetX = 0
            camOffsetY = 0
            camOffsetX = getProperty('boyfriend.height')/20
        end
    end
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
    if not isSustainNote then 
        if direction == 0 then 
            camOffsetX = 0
            camOffsetY = 0
            camOffsetX = -getProperty('dad.height')/20
        elseif direction == 1 then 
            camOffsetX = 0
            camOffsetY = 0
            camOffsetY = getProperty('dad.height')/20
        elseif direction == 2 then 
            camOffsetX = 0
            camOffsetY = 0
            camOffsetY = -getProperty('dad.height')/20
        elseif direction == 3 then 
            camOffsetX = 0
            camOffsetY = 0
            camOffsetX = getProperty('dad.height')/20
        end
    end
end

function onMoveCamera(char)

    curCamX = getProperty('camFollow.x')
    curCamY = getProperty('camFollow.y')
end