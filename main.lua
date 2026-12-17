function love.load()
    love.graphics.setDefaultFilter("nearest","nearest")
    upPipe = love.graphics.newImage('assets/up.png')
    downPipe = love.graphics.newImage('assets/down.png')
    duck = love.graphics.newImage('assets/duck.png')
    duckImage = {}
    duckImage[1] = love.graphics.newQuad(0,1,20,21,duck)
    duckImage[2] = love.graphics.newQuad(20,1,20,21,duck)

    duckScale = 6
    duckW, duckH = 20,21
    duckHE = (duckH*duckScale)
    duckWE = (duckW*duckScale)
    duckOX = duckW /2
    duckOY = duckH /2
    duckX = 0
    duckY = 0
    duckFrame = 1
    duckTick = 1
    duckFlapActive = 1
    duckTilit = 0

-- What am I dping how to get image height lmao fix all of this 
    groundLevelA = (love.graphics.getHeight()-(duckHE))

    
end



function love.update(dt)
    -- key controls
    if love.keyboard.isDown("space") then
        duckFlapActive = 1
    else
        duckFlapActive = 0
        duckFrame = 2
    end
    --end

    -- anamation of flying 
    if duckFrame <=3 and duckFlapActive == 1 then
        duckFrame = duckFrame+(1*(dt*5))
    end

    if duckFrame >= 3  then
        duckFrame = 1
    end
    --end 

    -- Gravity/physics stuff
    if love.keyboard.isDown("space") then
        duckY = duckY - 50*dt*2
        duckTilit = math.rad(-25)
    elseif duckY < groundLevelA then
        duckY = duckY + 50*dt
        duckTilit = math.rad(25)
    end

    if duckY > groundLevelA then
        duckY = groundLevelA
    end

    if duckY > groundLevelA or duckY == groundLevelA then
        duckTilit = 0
    end
end



function love.draw()
    love.graphics.setBackgroundColor(1,.5,1,0)
    love.graphics.draw(duck,duckImage[math.floor(duckFrame)],100,duckY,duckTilit,duckScale,duckScale, duckOX, duckOY)

end