function love.load()
    love.graphics.setDefaultFilter("nearest","nearest")
    upPipe = love.graphics.newImage('assets/up.png')
    downPipe = love.graphics.newImage('assets/down.png')
    duck = love.graphics.newImage('assets/duck.png')
    duckImage = {}
    duckImage[1] = love.graphics.newQuad(0,1,20,21,duck)
    duckImage[2] = love.graphics.newQuad(20,1,20,21,duck)

    bg = love.graphics.newImage('assets/bg.png')
    lr = love.graphics.newImage('assets/LR.png')
    rl = love.graphics.newImage('assets/rl.png')

    snow = {}
    snow[1] = rl
    snow[2] = lr

    bgXS = (love.graphics.getHeight()/bg:getHeight())
    bgYS = (love.graphics.getWidth()/bg:getWidth())

    duckScale = 6
    duckW, duckH = 20,21
    duckHE = (duckH*duckScale)
    duckWE = (duckW*duckScale)
    duckOX = duckW /2
    duckOY = duckH /2
    duckDX = 100+(duckWE/2)
    duckDY = 100+(duckHE/2)
    duckX = 0
    duckY = 0
    duckFrame = 1
    duckTick = 1
    duckFlapActive = 1
    duckTilit = 0

    -- everything duck above
    -- everything pipe below
    pipeU = love.graphics.newImage('assets/up.png')
    pipeD = love.graphics.newImage('assets/down.png')
    
    pipeScale = 5

    pipeUYA = 100
    pipeDYA = 20

    pipeUY = (love.graphics.getHeight()-(pipeU:getHeight()*pipeScale))+pipeUYA
    pipeDY = 0-pipeDYA
    pipeUY2 = pipeUY
    pipeDY2 = pipeDY

    pipeX = 500
    pipeX2 = 1100
-- What am I dping how to get image height lmao fix all of this 
    groundLevelA = (love.graphics.getHeight()-(duckHE/2))

    score = 0
    
    textT = {}
    snow2 = 1
    tick = 0 
end



function love.update(dt)
    if not(kill) then
    -- key controls
    if love.keyboard.isDown("space") then
        duckFlapActive = 1
    else
        duckFlapActive = 0
        duckFrame = 2
    end
    --end

    

    tick = tick+(1*(dt*10)) 
    print(tick)

    if math.floor(tick) >= 2 then
        tick =0
        snow2 = snow2 +1
        if snow2 >= 3 then
            snow2 = 1
        end
    end

    -- score
    score = score+1*dt*5
    textT[1] = "Score: ".. math.floor(score)
    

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
        duckDY = duckDY - 50*dt*2
        duckTilit = math.rad(-25)
    elseif duckDY < groundLevelA then
        duckDY = duckDY + 50*dt
        duckTilit = math.rad(25)
    end

    if duckDY > groundLevelA then
        duckDY = groundLevelA
    end

    if duckDY > groundLevelA or duckDY == groundLevelA then
        duckTilit = 0
    end
    if duckDY <= duckHE/2 then
        duckDY = duckHE/2
        duckTilit = 0
    end


    -- pipe

    pipeX = pipeX-(100*dt)
    if (pipeX+(pipeU:getWidth())*pipeScale) < 0 then
        pipeX = love.graphics.getWidth()
        pipe1Trip = 1
    end

    pipeX2 = pipeX2-(100*dt)
    if (pipeX2+(pipeU:getWidth())*pipeScale) < 0 then
        pipeX2 = love.graphics.getWidth()
        pipe2Trip = 1
    end

    if pipe2Trip == 1 then
        local diff = love.math.random(-100,100)
        pipeUY2 = (love.graphics.getHeight()-(pipeU:getHeight()*pipeScale))-diff
        pipeDY2 = (pipeU:getHeight()*pipeScale)-(350)-diff
        pipe2Trip = 0
    end
    if pipe1Trip == 1 then
        local diff = love.math.random(-100,100)
        pipeUY = (love.graphics.getHeight()-(pipeU:getHeight()*pipeScale))-diff
        pipeDY = (pipeU:getHeight()*pipeScale)-(350)-diff
        pipe1Trip = 0
    end

    -- colliston 

    if 1 == 1 then
        local dX = duckDX - (duckWE/2)
        local dY = duckDY - (duckHE / 2)
        local dW = duckWE
        local dH = duckHE

        local pW = pipeU:getWidth() * pipeScale
        local pUH = pipeU:getHeight() * pipeScale
        local pDH = pipeD:getHeight()*pipeScale

        local hitPipe1U = checkCollision(dX, dY, dW, dH, pipeX, pipeUY, pW, pUH)
        local hitPipe1D = checkCollision(dX, dY, dW, dH, pipeX, pipeDY, pW, pDH)
        local hitPipe2U = checkCollision(dX,dY, dW, dH,pipeX2, pipeUY2, pW, pUH)
        local hitPipe2D = checkCollision(dX,dY,dW,dH, pipeX2, pipeDY2, pW, pDH)

        if hitPipe1U or hitPipe1D or hitPipe2D or hitPipe2U then
            hit = true
        end

    end
else
    textT[1] = "Score: ".. math.floor(score) .. "DEAD!"
end

    if hit then
        kill = 1
    end
end



function love.draw()
    love.graphics.setBackgroundColor(1,.5,1,0)
    love.graphics.draw(bg,0,0,0,bgYS,bgXS)
    love.graphics.draw(duck,duckImage[math.floor(duckFrame)],duckDX,duckDY,duckTilit,duckScale,duckScale, duckOX, duckOY)
    love.graphics.draw(pipeU,pipeX,pipeUY,0,pipeScale,pipeScale)
    love.graphics.draw(pipeD,pipeX,pipeDY,0,pipeScale,pipeScale)
    love.graphics.draw(pipeU,pipeX2,pipeUY2,0,pipeScale,pipeScale)
    love.graphics.draw(pipeD,pipeX2,pipeDY2,0,pipeScale,pipeScale)
    love.graphics.draw(snow[snow2],0,0,0,bgYS,bgXS)
    love.graphics.print(textT[1],00,500,0,6,6)
end


function checkCollision(x1, y1, w1, h1, x2, y2, w2, h2)
    return x1 < x2 + w2 and
        x2 < x1 + w1 and
        y1 < y2 + h2 and
        y2 < y1 + h1
end