function love.load()
    love.graphics.setDefaultFilter("nearest","nearest")
    upPipe = love.graphics.newImage('assets/up.png')
    downPipe = love.graphics.newImage('assets/down.png')
    duck = love.graphics.newImage('assets/duck.png')
    duckImage = {}
    duckImage[1] = love.graphics.newQuad(0,0,20,25,duck)
    duckImage[2] = love.graphics.newQuad(20,0,20,25,duck)

    duckX = 0
    duckY = 0
    duckFrame = 1
    duckTick = 1
    duckFlapActive = 1
end



function love.update(dt)

    if duckTick > 0 then
    end

    if duckFrame <=3 and duckFlapActive == 1 then
        duckFrame = duckFrame+(1*(dt*5))
    end

    if duckFrame >= 3  then
        duckFrame = 1
    end
    print(duckFrame)


end



function love.draw()
    love.graphics.draw(duck,duckImage[math.floor(duckFrame)],100,100,0,6,6)

end