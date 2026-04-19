
function love.load()
    screen_width = 500                                      -- aqui o tamanho do display do jogo, a largura da janela
    screen_height = 300                                     -- aqui o tamanho do display do jogo, a altura da janela

    ---RAQUETE 1---
    paddle_1_width = 20                                     --largura da raquete 1
    paddle_1_height = 70                                    --altura da raquete 1
    paddle_1_x = 0                                          --posição da raquete 1 no eixo x
    paddle_1_y = (screen_height / 2) - (paddle_1_height / 2)  --posição da raquete 1 no eixo y 
    paddle_1_speed = 400                                    --velocidade da raquete 1 

    ---RAQUETE 2---
    paddle_2_width = 20                                     --largura da raquete 2
    paddle_2_height = 70                                    --altura da raquete 2
    paddle_2_y = 0
    paddle_2_x = screen_width - paddle_2_width              --posição da raquete 2 no eixo x

    ---BOLA---
    ball_width = 20                                         --largura da bola
    ball_height = 20                                        --altura da bola
    ball_x = (screen_width / 2) - (ball_width / 2)          --posição da bola no eixo x  (ela vai ficar centralizada)
    ball_y = (screen_height / 2) - (ball_height / 2)
   
    ball_speed_x = -40
    ball_speed_y = 100                                      --posição da bola no eixo y

    love.window.setTitle('PONG')                            -- vai ser o titulo da janela
    love.window.setMode(screen_width, screen_height)        --função que cria janela do jogo com os parametro da largura e tamanho que eu defini no começo da função

end

function love.update(dt)                                    -- dt é delta time, então vai ser o tempo que ja se passou desde a ultima atualização, importante pro movimento do jogo     
    
    --PADDLE 1-- 
    if love.keyboard.isDown('w') then                       --se eu presionar w a raquete 1 sobe, e atualiza o dt
        paddle_1_y = paddle_1_y - paddle_1_speed * dt       --a posição da raquete 1 no y é igual a posição atual menos a velocidade multiplica pela delta
    end                                                     -- termina o if
    if love.keyboard.isDown('s') then                       --se eu presionar s a raquete 1 desce, e atualiza o dt  
        paddle_1_y = paddle_1_y + paddle_1_speed * dt       --
    end


    if paddle_1_y < 0 then                                  --se a posição da raquete 1 no y for menor que 0 se ela passar do limite superiorara
        paddle_1_y = 0                                      --volta a ser zero
    elseif
        paddle_1_y + paddle_1_height > screen_height then   --se a posição do y for mais que o tamanho 
        paddle_1_y = screen_height - paddle_1_height        --a posição do y da raquete 1 é igual ao tamanho da tela menos a altura da raquete, ou seja, o limite inferior
    end

    --BOLA--
    ball_x = ball_x + (ball_speed_x * dt)                         --a posição da bola no x é igual a posição atual mais a velocidade multiplicada pela delta
    ball_y = ball_y + (ball_speed_y * dt)                         --ṕosição em y multiplicado pelo delta tempo

    if ball_y < 0 or ball_y + ball_height > screen_height then    -- encurtei aqui conforme o tutorial pq de certa forma so precisamos mudar a speed pra negativo
        ball_speed_y = -ball_speed_y                              --aqui é so mudar pro valor negativo em y pra que a bola volte
    end

    --COLISAO NA PADDLE 1--
    if ball_x <= paddle_1_width and 
    (ball_y + ball_height) >= paddle_1_y and 
    ball_y < (paddle_1_y + paddle_1_height) 
    then
        ball_speed_x = -ball_speed_x                        --aqui é so mudar pro valor negativo em x pra que a bola volta, substitui o math.abs.
    end

    if (ball_x + ball_width/2) < 0 then                                               --checa se a bola ta saindo pelo lado esquerdo da tela
        ball_y = (screen_height / 2) - (ball_height / 2)                              --se a bola sair pelo lado esquerdo ou direito da tela, ela volta pro centro
        ball_x = (screen_width / 2) - (ball_width / 2)                                --se a bola sair pelo lado esquerdo ou direito da tela, ela volta pro centro    
        ball_speed_x = -200
        ball_speed_y = 200
    end
    
    


end

function love.draw()

    --RAQUETES--
    love.graphics.rectangle('fill', paddle_1_x, paddle_1_y, paddle_1_width, paddle_1_height)        --aqui é a função que desenha a raquete 1, o 'fill' é para preencher o retângulo, depois vem a posição x, y, largura e altura da raquete 1
    love.graphics.rectangle('fill', paddle_2_x, paddle_2_y, paddle_2_width, paddle_2_height)        
    
    --BOLA--
    love.graphics.rectangle('fill', ball_x, ball_y, ball_width, ball_height)
end
