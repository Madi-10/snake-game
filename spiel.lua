-- title:   game title
-- author:  game developer, email, etc.
-- desc:    short description
-- site:    website link
-- license: MIT License (change this to your license of choice)
-- version: 0.1
-- script:  lua

t=0
x=0
y=0
richtung=3
schlange={{x=x,y=y}}
spielLaeuft=true
punkte=0
geschwindigkeit=15
pause=false
hindernisse={}

function neuerCoin()
 local frei=false

 while not frei do
  coinX=math.random(0,29)
  coinY=math.random(0,16)
  frei=true

  for i=1,#schlange do
   if coinX==schlange[i].x and coinY==schlange[i].y then
    frei=false
    break
   end
  end
  for i=1,#hindernisse do
   if coinX==hindernisse[i].x and coinY==hindernisse[i].y then
    frei=false
    break
   end
  end
 end
end

neuerCoin()


function neueHindernisse()
 hindernisse={}

 for i=1,5 do
  local frei=false

  while not frei do
   local hx=math.random(0,29)
   local hy=math.random(0,16)
   frei=true

   if hx==coinX and hy==coinY then
    frei=false
   end

   for j=1,#schlange do
    if hx==schlange[j].x and hy==schlange[j].y then
     frei=false
    end
   end

   for j=1,#hindernisse do
    if hx==hindernisse[j].x and hy==hindernisse[j].y then
     frei=false
    end
   end

   if frei then
    table.insert(hindernisse,{x=hx,y=hy})
   end
  end
 end
end

neueHindernisse()

function TIC()
 
 if keyp(48) and spielLaeuft then
  pause=not pause
 end

 if pause then
  cls(0)
  print("PAUSE",75,56,12,false,3)
  return
 end
 
 
 t=t+1
 cls(15)

 if spielLaeuft then
  if btnp(0) then
   richtung=0
  elseif btnp(1) then
   richtung=1
  elseif btnp(2) then
   richtung=2
  elseif btnp(3) then
   richtung=3
  end

  if t%geschwindigkeit==0 then
   if richtung==0 then
    y=y-1
   elseif richtung==1 then
    y=y+1
   elseif richtung==2 then
    x=x-1
   elseif richtung==3 then
    x=x+1
   end
   
   local gegessen=(x==coinX and y==coinY)

   table.insert(schlange,1,{x=x,y=y})

   if not gegessen then
    table.remove(schlange)
   end

   for i=2,#schlange do
    if x==schlange[i].x and y==schlange[i].y then
    spielLaeuft=false
    end
   end
   
   for i=1,#hindernisse do
    if x==hindernisse[i].x and y==hindernisse[i].y then
    spielLaeuft=false
    end
   end
  end
 
  if x<0 or x>29 or y<0 or y>16 then
   spielLaeuft=false
  end

  if x==coinX and y==coinY then
   punkte=punkte+1
 
  if punkte%3==0 and geschwindigkeit>5 then
   geschwindigkeit=geschwindigkeit-1
  end
  
  neuerCoin()
  end

 end

 if spielLaeuft then
  
for i=1,#schlange do
 if i==1 then
  spr(0,schlange[i].x*8,schlange[i].y*8,14)
 else
  local teil=schlange[i]
  local vorher=schlange[i-1]
  local nachher=schlange[i+1]
  local sprite=7

  if nachher then
   local dx1=teil.x-nachher.x
   local dy1=teil.y-nachher.y
   local dx2=vorher.x-teil.x
   local dy2=vorher.y-teil.y

   if dx1~=0 and dx2~=0 then
    sprite=7
   elseif dy1~=0 and dy2~=0 then
    sprite=6
   elseif (dy1==-1 and dx2==-1)
       or (dx1==1 and dy2==1) then
    sprite=8
   elseif (dx1==-1 and dy2==-1)
       or (dy1==1 and dx2==1) then
    sprite=9
   elseif (dx1==1 and dy2==-1)
       or (dy1==1 and dx2==-1) then
    sprite=10
   elseif (dx1==-1 and dy2==1)
       or (dy1==-1 and dx2==1) then
    sprite=11
   end
  else
   if vorher.x>teil.x then
    sprite=15
   elseif vorher.x<teil.x then
    sprite=14
   elseif vorher.y>teil.y then
    sprite=13
   elseif vorher.y<teil.y then
    sprite=12
   end
  end

  spr(sprite,teil.x*8,teil.y*8,14)
 end
end
  for i=1,#hindernisse do
   spr(32,hindernisse[i].x*8,hindernisse[i].y*8)
  end
  spr(5,coinX*8,coinY*8,14)
  print("Punkte: "..punkte,5,5,12)
 else
  cls(0)
  print("GAME OVER!",35,56,2,false,3)
  print("Press R to restart",65,90,12)

 if keyp(18) then
  x=15
  y=8
  t=0
  schlange={{x=x,y=y}}
  richtung=3
  spielLaeuft=true
  pause=false
  punkte=0
  geschwindigkeit=10
  neuerCoin()
  neueHindernisse()
  end
end
end
-- <TILES>
-- 000:f556655f5555555551c551c565555556655555565572775552225555f256655f
-- 001:eccccccccc888888caaaaaaaca888888cacccccccacc0ccccacc0ccccacc0ccc
-- 002:ccccceee8888cceeaaaa0cee888a0ceeccca0ccc0cca0c0c0cca0c0c0cca0c0c
-- 003:eccccccccc888888caaaaaaaca888888cacccccccacccccccacc0ccccacc0ccc
-- 004:ccccceee8888cceeaaaa0cee888a0ceeccca0cccccca0c0c0cca0c0c0cca0c0c
-- 005:f444443f44c4c4434c4c4c434c4c4c434c444c434c444c4344444443f444443f
-- 006:f556655f655665566556655665566556655665566556655665566556f556655f
-- 007:f666666f555555555555555566666666666666665555555555555555f666666f
-- 008:f666666f655555665566655666666656666666565566665655566556f556656f
-- 009:f656655f655665556566665565666666656666666556665566555556f666666f
-- 010:f556656f555665565566665666666656666666565566655665555566f666666f
-- 011:f666666f665555566556665565666666656666666566665565566555f656655f
-- 012:f556655f655665566556655665555556655555566555555665555556f666666f
-- 013:f666666f655555566555555665555556655555566556655665566556f556655f
-- 014:f666666f555555565555555666665556666655565555555655555556f666666f
-- 015:f666666f655555556555555565556666655566666555555565555555f666666f
-- 017:cacccccccaaaaaaacaaacaaacaaaaccccaaaaaaac8888888cc000cccecccccec
-- 018:ccca00ccaaaa0ccecaaa0ceeaaaa0ceeaaaa0cee8888ccee000cceeecccceeee
-- 019:cacccccccaaaaaaacaaacaaacaaaaccccaaaaaaac8888888cc000cccecccccec
-- 020:ccca00ccaaaa0ccecaaa0ceeaaaa0ceeaaaa0cee8888ccee000cceeecccceeee
-- 032:2cccccc2d2cccc2ddd2cc2ddddd22dddddd22ddddd2ee2ddd2eeee2d2eeeeee2
-- </TILES>

-- <WAVES>
-- 000:00000000ffffffff00000000ffffffff
-- 001:0123456789abcdeffedcba9876543210
-- 002:0123456789abcdef0123456789abcdef
-- 003:234456677889aabccccddeefffeeffdd
-- </WAVES>

-- <SFX>
-- 000:300030002000200020002000200010000000000010001000100030004000400050006000700080009000a000b000c000c000d000d000e000e000f000402000000000
-- </SFX>

-- <PATTERNS>
-- 000:a00004000000000000000000a00004000000000000000000a00004000000000000000000a00004000000000000000000000000a00004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 001:e00002000000000000000000600004000000000000000000600004000000000000000000600004000000000000100000000000600004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 002:000000b00004b00004000000b00004b00004000000b00004000000b00004b00004b00004000000b00004b00004000000000000000000f00004f00004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- </PATTERNS>

-- <TRACKS>
-- 000:18030170000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000c200
-- </TRACKS>

-- <PALETTE>
-- 000:1a1c2c5d275db13e53ef7d57ffcd75a7f07038b76425717929366f3b5dc941a6f673eff7f4f4f494b0c2566c86333c57
-- </PALETTE>

