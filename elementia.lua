-- title:   game title
-- author:  game developer, email, etc.
-- desc:    short description
-- site:    website link
-- license: MIT License (change this to your license of choice)
-- version: 0.1
-- script:  lua

t=0
lastscore=0
score={'win','lose','draw'}
picked=0
epicked=0
laste=0
cardM=0
sistem=3

--game
debt=20
cred=20

-- map() remap callback in Lua receives (tile,x,y) and returns tile,flip,rotate.

function TIC()
	cls(15)
	
	--info table
	print('rules:',3,12,12,1,1,1)
	rect(3,18,26,18,12)
	spr(17,4,19,-1,1,0,0,3,2)
		
	--table
	rect(72,0,88,138,4)
		
	--cards
	card()
	btreset()
	
	--people
	spr(96,4,86,4,1,0,0,4,4)
	rect(4-1,120-1,62,8,0)
	rect(4,120,60,6,2)
	rect(4,120,debt*3,6,6)
	
	spr(96,204,16,4,1,0,0,4,4)
	rect(175-1,50-1,62,8,0)
	rect(175,50,60,6,2)
	rect(175,50,cred*3,6,6)
	
	if	keyp(48) then picked=0;cardM=0 end
	if keyp() then for i=28,30 do if keyp(i) then sistem=i-27 end end end

	rect(0,0,240,10,14)
	print('Elementia',90,2,12)
	print('system: '..sistem,1,2,15,1,1,1)
	print('system: '..sistem,2,2,13,1,1,1)
	t=t+1
end

function card()
	local opt = {0,0,0}
	local mx,my,mp=mouse()
	local lm={mx,my,mp}
	if key(64) then for i=1,3 do print(lm[i],0,112+6*i,12,1,1) end end
	
	--check mouse
	if mx>=170 and my>=86 and my<=108 then
		if mx>=186 and mx<=200 then
			opt={1,0,0}
		elseif mx>=201 and mx<=216 then
			opt={0,1,0}
		elseif mx>=217 and mx<=232 then
			opt={0,0,1}
		end
	end
	
	local st=182
	local tile={49,50,51,65,66,67}
	for i=1,7 do
		if i==1 then spr(49,st,85,4) 
		elseif i==7 then spr(51,st-8+i*8,85,4) 
		else spr(50,st-8+i*8,85,4) end
	end
	for y=1,6 do
		for i=1,7 do
			if i==1 then spr(65,st,85+y*8,4) 
			elseif i==7 then spr(67,st-8+i*8,85+y*8,4) 
			else spr(66,st-8+i*8,85+y*8,4) end
		end
	end
	local hover=0
	for i=1,3 do
		if picked==0 then
			spr(3+i*2,170+16*i,88-opt[i]*2,4,1,0,0,2,3)
		else
			spr(3+i*2,170+16*i,88-cardM*2+240,4,1,0,0,2,3)
		end
		if opt[i]==1 then hover=i end
	end
	
	if mp==true and hover>0 and picked==0 then
		picked = hover
		cardM=120		
		choose()
--		trace(picked)
	end
		
	if picked>0 then	
		if cardM>0 then
			cardM=cardM-1
--	if t%4==0 then cardM=cardM-1 end
			if cardM==0 then cardM=-1;hasil() end
--			trace(cardM)
		end
		
		if cardM ~= 0 then
		if cardM>80 then
			spr(53,80-math.floor(cardM/20),78+cardM-80,4,1,0,0,2,3)
		elseif cardM==-1 then
			spr(3+picked*2,80-math.floor(cardM/20),78,4,1,0,0,2,3)
		else
			spr(53,80-math.floor(cardM/20),78,4,1,0,0,2,3)
		end
		if cardM<80 and cardM>0 then
			spr(53,135+math.floor(cardM/30),18-cardM+40,4,1,0,0,2,3)
		elseif cardM==-1 then
			spr(3+epicked*2,135+math.floor(cardM/30),58,4,1,0,0,2,3)
		end
		end
	end
end

function choose()
	if sistem==1 then
		local opt = math.ceil(math.random()*3)
		epicked=opt
	elseif sistem==2 then
		local opt = 0
		if picked==1 then opt=3 end
		if picked==2 then opt=1 end
		if picked==3 then opt=2 end
		
		epicked=opt
	else
		local opt=0
		if laste==0 then
			opt = math.ceil(math.random()*3)
			epicked=opt
			laste=epicked
		else
			if lastscore==2 then --bot menang
				epicked=laste
			elseif lastscore==3 then
				opt = math.ceil(math.random()*3)
				epicked=opt
				laste=epicked
			else 
				for i=0,1 do
					opt = math.ceil(math.random()*3)
					if opt ~= laste then i=1 end
				end
				epicked=opt
				laste=epicked
			end
		end
	end
end

function hasil()
-- 1->2->3->1
	if picked==epicked then
		lastscore=3
	elseif picked==1 and epicked==2 then
		lastscore=1
	elseif picked==2 and epicked==3 then
		lastscore=1
	elseif picked==3 and epicked==1 then
		lastscore=1
	else 
		lastscore=2
	end
	
	if lastscore==1 then
--		debt=debt+1
		cred=cred-1
	elseif lastscore==2 then
		debt=debt-1
--		cred=cred+1
	end
	
--	trace(score[lastscore])
end

function btreset()
	local mx,my,mp=mouse()
	local tt={true,false}
	local ttcl={1,0,0,0,0,0}
	local hover=0
	--194,116
	--225,129
	
	if picked>0 and mx>=194 and mx<=225 and my>=116 and my<=129 then
		hover=1
	end
	
	rect(176,114,240-176,30,15)
	
	rect(194-hover,116-hover,32+hover*2,14+hover*2,12+ttcl[picked+1])
	rectb(194-hover,116-hover,32+hover*2,14+hover*2,13+ttcl[picked+1])
	print('next',203-hover*4,120,0,1,1,tt[hover+1])
	
	if mp and hover==1 then
		picked=0;cardM=0
	end
end
-- <TILES>
-- 001:0000000002020200022222000222220000222000000200000000000000000000
-- 002:0000000000060000006660000666660000666000000600000000000000000000
-- 003:0000000000999900099900000990000000999000000900000000000000000000
-- 005:4444444444dddddd4ddccccc4dcc2c2c4dcc22224dcc22224dccc2224dcccc2c
-- 006:44444444dddddd44cccccdd42cccccd42cccccd42cccccd4ccccccd4ccccccd4
-- 007:4444444444dddddd4ddccccc4dcccc6c4dccc6664dcc66664dccc6664dcccc6c
-- 008:44444444dddddd44cccccdd4ccccccd4ccccccd46cccccd4ccccccd4ccccccd4
-- 009:4444444444dddddd4ddccccc4dccc9994dcc999c4dcc99cc4dccc9994dcccc9c
-- 010:44444444dddddd44cccccdd49cccccd4ccccccd4ccccccd4ccccccd4ccccccd4
-- 011:4444444444dddddd4ddccccc4dccc0004dcc00004dcc0c0c4dcc00004dcccc0c
-- 012:44444444dddddd44cccccdd4ccccccd40cccccd40cccccd40cccccd4ccccccd4
-- 017:0000000000000000000009000000999000090900009000000000000000000000
-- 018:0000000000202020002222200022222000022200000020000000000000000000
-- 019:0000000000000000002000000002000000002000000222000000200000000000
-- 021:4dcccccc4d0000004d0003004d0003004d0000304d0000024d0000024d000020
-- 022:ccccccd4000000d4000300d4000300d4003000d4220000d4220000d4200000d4
-- 023:4dcccccc4d0000004d0000774d0005074d0005074d0005064d0000064d000060
-- 024:ccccccd4000000d4777700d4777000d4770000d4660000d4660000d4600000d4
-- 025:4dcccccc4d0000004d0000a04d000a004d000aa94d000a094d0000004d000009
-- 026:ccccccd4000000d400a000d4000a00d499aa00d4990a00d4900000d4000000d4
-- 027:4dcccccc4d0000004d000c004d0000c04d0000cc4d00000c4d0000c04d000c00
-- 028:ccccccd4000000d40c0000d400c000d4ccc000d4cc0000d4c00000d400c000d4
-- 033:0000000000099990009990000099000000099900000090000000000000000000
-- 034:0000000000000000006000000666660000600000000000000000000000000000
-- 035:0000000000060000006660000666660000666000000600000000000000000000
-- 037:4d0022004d0202004d0202224d0002004d0022004dd0000044dddddd44444444
-- 038:000000d4000000d4000000d4200000d4220000d400000dd4dddddd4444444444
-- 039:4d0000604d0006064d0006064d0600064d0066604dd0000044dddddd44444444
-- 040:000000d4000000d4000000d4000600d4666000d400000dd4dddddd4444444444
-- 041:4d0000004d0000004d0009994d0090004d0009994dd0000044dddddd44444444
-- 042:990000d4009000d4990000d4000900d4999000d400000dd4dddddd4444444444
-- 043:4d00c0c04d0c000c4d0c00c04d000c004d000cc04dd0000044dddddd44444444
-- 044:cc0000d4000000d4c00000d4c00000d40cc000d400000dd4dddddd4444444444
-- 049:4ccccccccc000000c0000000c0000000c0000000c0000000c0000000c0000000
-- 050:cccccccc00000000000000000000000000000000000000000000000000000000
-- 051:ccccccc4000000cc0000000c0000000c0000000c0000000c0000000c0000000c
-- 053:4444444444dddddd4ddccccc4dcccccc4dcccccc4dcccccc4dcccccc4dcccccc
-- 054:44444444dddddd44cccccdd4ccccccd4ccccccd4ccccccd4ccccccd4ccccccd4
-- 065:c0000000c0000000c0000000c0000000c0000000c0000000c0000000c0000000
-- 067:0000000c0000000c0000000c0000000c0000000c0000000c0000000c0000000c
-- 069:4dccccdd4dcccdcc4dcccdcc4dccdccd4dccdccd4dcccdcc4dcccdcc4dccccdd
-- 070:ddccccd4ccdcccd4ccdcccd4dccdccd4dccdccd4ccdcccd4ccdcccd4ddccccd4
-- 085:4dcccccc4dcccccc4dcccccc4dcccccc4dcccccc4ddccccc44dddddd44444444
-- 086:ccccccd4ccccccd4ccccccd4ccccccd4ccccccd4cccccdd4dddddd4444444444
-- 096:4ccccccccc000000c0000000c0000000c0000000c0000000c0000000c0000000
-- 097:cccccccc00000000000000000000000000000000000000000000000000000000
-- 098:cccccccc00000000000000000000000000000000000000000000000000000000
-- 099:ccccccc4000000cc0000000c0000000c0000000c0000000c0000000c0000000c
-- 112:c0000000c0000000c0000000c0000000c0000000c0000000c0000000c0000000
-- 115:0000000c0000000c0000000c0000000c0000000c0000000c0000000c0000000c
-- 128:c0000000c0000000c0000000c0000000c0000000c0000000c0000000c0000000
-- 131:0000000c0000000c0000000c0000000c0000000c0000000c0000000c0000000c
-- 144:c0000000c0000000c0000000c0000000c0000000c0000000cc0000004ccccccc
-- 145:00000000000000000000000000000000000000000000000000000000cccccccc
-- 146:00000000000000000000000000000000000000000000000000000000cccccccc
-- 147:0000000c0000000c0000000c0000000c0000000c0000000c000000ccccccccc4
-- </TILES>

-- <WAVES>
-- 000:00000000ffffffff00000000ffffffff
-- 001:0123456789abcdeffedcba9876543210
-- 002:0123456789abcdef0123456789abcdef
-- </WAVES>

-- <SFX>
-- 000:000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000304000000000
-- </SFX>

-- <TRACKS>
-- 000:100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- </TRACKS>

-- <PALETTE>
-- 000:1a1c2c5d275db13e53ef7d579d7559a7f07038b76425717929366f3b5dc941a6f673eff7f4f4f494b0c2566c86333c57
-- </PALETTE>

