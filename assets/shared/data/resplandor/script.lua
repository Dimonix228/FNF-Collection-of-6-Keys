local super = false
function onCreatePost()
    luaDebugMode = true
    super = string.lower(difficultyName) == 'super'
    --luaDebugMode = true



    makeLuaSprite('back', '', 0, 0)
	makeGraphic('back', 2000/getProperty('defaultCamZoom'), 2000/getProperty('defaultCamZoom'), '0xFF000000')
	screenCenter('back', 'xy')
	setObjectCamera('back', 'game')
	addLuaSprite('back', false)
	setProperty('back.alpha', 0)

    makeLuaSprite('front', '', 0, 0)
	makeGraphic('front', 2000/getProperty('defaultCamZoom'), 2000/getProperty('defaultCamZoom'), '0xFF000000')
	screenCenter('front', 'xy')
	setObjectCamera('front', 'game')
	addLuaSprite('front', true)
	setProperty('front.alpha', 0)
    setScrollFactor('front', 0, 0)

    addHaxeLibrary('playfieldRenderer', 'modcharting')
    --addHaxeLibrary('Vector3D', 'openfl.geom')
    addHaxeLibrary('Math')
    if super then 
        runHaxeCode([[
            game.playfieldRenderer = new PlayfieldRenderer(game.strumLineNotes, game.notes, game);
            game.playfieldRenderer.cameras = [game.camHUD];
            game.add(game.playfieldRenderer);
            game.remove(game.grpNoteSplashes);
            game.add(game.grpNoteSplashes);
        ]])
    end


    
    
end