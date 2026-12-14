out := GAME/$(name).game

cc := ./gcc-linux
ld := ./gcc-linux
as := ./gcc-linux -c

ccf  += -I./.lib/raylib-linux-x64/include/

ldf  := -L./.lib/raylib-linux-x64/lib/
ldf  += -Wl,-Bstatic -lraylib -Wl,-Bdynamic
ldf  += -lGL -lm -lpthread -ldl -lrt -lX11
