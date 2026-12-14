out := GAME/$(name).exe

cc := ./gcc-win
ld := ./gcc-win
as := ./gcc-win -c

ccf  += -w -I./.lib/raylib-win-x64/include/

ldf  := -L./.lib/raylib-win-x64/lib/
ldf  += -Wl,-Bstatic -lraylib -Wl,-Bdynamic
ldf  += -lopengl32 -lgdi32 -lwinmm -lm
