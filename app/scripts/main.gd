extends Node2D
const W=960.0
const H=540.0
var mode="menu"
var score=0
var player=Vector2(100,390)
var vel=Vector2.ZERO
var platforms=[Rect2(0,455,960,85),Rect2(220,375,150,18),Rect2(455,315,150,18),Rect2(700,385,150,18)]
var coins=[Vector2(280,340),Vector2(510,280),Vector2(760,350)]
var snake=[Vector2i(10,10),Vector2i(9,10),Vector2i(8,10)]
var dir=Vector2i.RIGHT
var food=Vector2i(18,10)
var tick=0.0
var paddle=480.0
var ball=Vector2(480,390)
var ballv=Vector2(220,-250)
var bricks=[]
var left=false
var right=false
var jump=false
var analog_axis=Vector2.ZERO
var joystick_touch=-1
var jump_touch=-1
var adventure_level=1
var snake_touch_index=-1
var snake_touch_start=Vector2.ZERO
var bamboo=[]
var attack_touch=-1
var attack_timer=0.0
var attack_cooldown=0.0
var facing=1.0
var debris=[]
var animation_time=0.0
var water_time=0.0
var water_splash_timer=0.0
var football_player=Vector2(220,270)
var football_enemy=Vector2(690,270)
var football_ball=Vector2(455,270)
var football_ballv=Vector2.ZERO
var football_score=Vector2i.ZERO
var football_time=90.0
var football_facing=Vector2.RIGHT

func _ready():
 DisplayServer.screen_set_orientation(DisplayServer.SCREEN_LANDSCAPE)
 randomize()
 _reset_bricks()

func _process(dt):
 for i in range(debris.size()-1,-1,-1):
  debris[i].life-=dt
  debris[i].pos+=debris[i].velocity*dt
  debris[i].velocity.y+=420.0*dt
  if debris[i].life<=0.0: debris.remove_at(i)
 if mode=="adventure":
  _adventure(dt)
  animation_time+=dt*(8.0 if absf(vel.x)>15.0 else 2.0)
  water_time+=dt
 elif mode=="snake": _snake(dt)
 elif mode=="breaker": _breaker(dt)
 elif mode=="football": _football(dt)
 queue_redraw()

func _adventure(dt):
 attack_timer=maxf(0.0,attack_timer-dt)
 attack_cooldown=maxf(0.0,attack_cooldown-dt)
 water_splash_timer=maxf(0.0,water_splash_timer-dt)
 var axis=analog_axis.x if joystick_touch!=-1 else Input.get_axis("ui_left","ui_right")
 if left: axis=-1
 if right: axis=1
 # Air punya hambatan: di sela batu, air memperlambat lari dan mengurangi daya lompat.
 var over_water=not _is_over_stone(player.x)
 var water_contact=over_water and player.y>300.0
 var max_run=165.0 if water_contact else 250.0
 var acceleration=520.0 if water_contact else 1100.0
 vel.x=move_toward(vel.x,axis*max_run,acceleration*dt)
 if water_contact and absf(axis)<0.12:
  vel.x=move_toward(vel.x,0.0,430.0*dt)
 vel.y+=(1030.0 if water_contact and vel.y<0.0 else 850.0)*dt
 if (Input.is_action_just_pressed("ui_accept") or jump or (joystick_touch!=-1 and analog_axis.y < -0.65)) and _ground():
  vel.y=-430.0 if water_contact else -480.0
  if water_contact: water_splash_timer=0.24
 jump=false
 var old=player.y
 var old_x=player.x
 player+=vel*dt
 player.x=clamp(player.x,15,945)
 if absf(axis)>0.12: facing=signf(axis)
 for obstacle in bamboo:
  if player.y>obstacle.position.y-22 and player.y<obstacle.end.y+22 and player.x+13>obstacle.position.x and player.x-13<obstacle.end.x:
   player.x=old_x
   vel.x=0
 for p in platforms:
  if vel.y>=0 and player.y+22>=p.position.y and old+22<=p.position.y+8 and player.x>=p.position.x-12 and player.x<=p.end.x+12:
   player.y=p.position.y-22
   vel.y=0
 for i in range(coins.size()):
  if coins[i]!=Vector2.ZERO and player.distance_to(coins[i])<28:
   coins[i]=Vector2.ZERO
   score+=10
 if not coins.is_empty() and _all_coins_collected():
  if adventure_level<10:
   adventure_level+=1
   _load_adventure_level()
  else:
   mode="win"
 if player.y>600:
  player=Vector2(80,390)
  vel=Vector2.ZERO

func _attack():
 if mode!="adventure" or attack_cooldown>0.0: return
 attack_timer=0.28
 attack_cooldown=0.42
 for i in range(bamboo.size()-1,-1,-1):
  var b=bamboo[i]
  var center=b.position.x+b.size.x*0.5
  if absf(player.y-b.position.y)<75 and (center-player.x)*facing>0 and absf(center-player.x)<105:
   bamboo.remove_at(i)
   for piece in range(8):
    debris.append({"pos":Vector2(center-65+randf_range(-8,8),b.position.y-65+randf_range(0,45)),"velocity":Vector2(randf_range(-150,150),randf_range(-210,-50)),"life":0.65})
   score+=5

func _all_coins_collected():
 for coin in coins:
  if coin!=Vector2.ZERO: return false
 return true

func _load_adventure_level():
 # Sepuluh level pendek dengan lompatan rendah dan jarak platform ramah pemula.
 platforms=[Rect2(0,455,960,85)]
 match adventure_level:
  1:
   platforms += [Rect2(190,405,170,18),Rect2(430,365,170,18),Rect2(680,405,170,18)]
   coins=[Vector2(270,370),Vector2(510,330),Vector2(760,370)]
  2:
   platforms += [Rect2(150,410,180,18),Rect2(390,385,180,18),Rect2(640,410,180,18)]
   coins=[Vector2(220,375),Vector2(470,350),Vector2(720,375)]
  3:
   platforms += [Rect2(170,400,190,18),Rect2(410,375,190,18),Rect2(660,400,190,18)]
   coins=[Vector2(240,365),Vector2(500,340),Vector2(750,365),Vector2(900,420)]
  4:
   platforms += [Rect2(120,415,190,18),Rect2(350,390,190,18),Rect2(590,415,190,18)]
   coins=[Vector2(180,380),Vector2(420,355),Vector2(660,380),Vector2(850,420)]
  5:
   platforms += [Rect2(150,405,180,18),Rect2(390,380,180,18),Rect2(630,405,180,18)]
   coins=[Vector2(210,370),Vector2(450,345),Vector2(690,370),Vector2(870,420)]
  6:
   platforms += [Rect2(110,410,200,18),Rect2(360,385,200,18),Rect2(620,410,200,18)]
   coins=[Vector2(170,375),Vector2(430,350),Vector2(690,375),Vector2(900,420)]
  7:
   platforms += [Rect2(140,405,190,18),Rect2(390,380,190,18),Rect2(640,405,190,18)]
   coins=[Vector2(200,370),Vector2(450,345),Vector2(700,370),Vector2(880,420)]
  8:
   platforms += [Rect2(100,415,200,18),Rect2(350,390,200,18),Rect2(610,415,200,18)]
   coins=[Vector2(160,380),Vector2(410,355),Vector2(670,380),Vector2(900,420)]
  9:
   platforms += [Rect2(130,405,200,18),Rect2(380,380,200,18),Rect2(640,405,200,18)]
   coins=[Vector2(190,370),Vector2(440,345),Vector2(700,370),Vector2(900,420)]
  _:
   platforms += [Rect2(120,405,200,18),Rect2(370,380,200,18),Rect2(630,405,200,18),Rect2(820,375,110,18)]
   coins=[Vector2(180,370),Vector2(430,345),Vector2(690,370),Vector2(870,340),Vector2(940,420)]
 player=Vector2(65,390)
 vel=Vector2.ZERO

func _snake_swipe(delta:Vector2):
 if abs(delta.x)>abs(delta.y):
  if delta.x>18 and dir!=Vector2i.LEFT: dir=Vector2i.RIGHT
  elif delta.x < -18 and dir!=Vector2i.RIGHT: dir=Vector2i.LEFT
 else:
  if delta.y>18 and dir!=Vector2i.UP: dir=Vector2i.DOWN
  elif delta.y < -18 and dir!=Vector2i.DOWN: dir=Vector2i.UP

func _is_over_stone(x:float)->bool:
 # Platform batu di atas air; lantai dasar tidak dihitung sebagai batu.
 for i in range(1,platforms.size()):
  var p=platforms[i]
  if x>=p.position.x-10.0 and x<=p.end.x+10.0:
   return true
 return false

func _ground():
 for p in platforms:
  if abs(player.y+22-p.position.y)<5 and player.x>=p.position.x-12 and player.x<=p.end.x+12: return true
 return false

func _snake(dt):
 tick+=dt
 if Input.is_action_just_pressed("ui_up") and dir!=Vector2i.DOWN: dir=Vector2i.UP
 if Input.is_action_just_pressed("ui_down") and dir!=Vector2i.UP: dir=Vector2i.DOWN
 if Input.is_action_just_pressed("ui_left") and dir!=Vector2i.RIGHT: dir=Vector2i.LEFT
 if Input.is_action_just_pressed("ui_right") and dir!=Vector2i.LEFT: dir=Vector2i.RIGHT
 if tick<0.14: return
 tick=0
 var head=snake[0]+dir
 if head.x<0 or head.x>=30 or head.y<0 or head.y>=16 or head in snake:
  mode="over"
  return
 snake.push_front(head)
 if head==food:
  score+=10
  food=Vector2i(randi_range(1,28),randi_range(1,14))
 else: snake.pop_back()

func _breaker(dt):
 var axis=analog_axis if joystick_touch!=-1 else Input.get_axis("ui_left","ui_right")
 if left: axis=-1
 if right: axis=1
 paddle=clamp(paddle+axis*430*dt,65,895)
 ball+=ballv*dt
 if ball.x<12 or ball.x>948: ballv.x*=-1
 if ball.y<65: ballv.y=abs(ballv.y)
 if ball.y>450 and ball.y<485 and abs(ball.x-paddle)<78: ballv.y=-abs(ballv.y)
 for i in range(bricks.size()-1,-1,-1):
  if bricks[i].has_point(ball):
   bricks.remove_at(i)
   ballv.y*=-1
   score+=5
   break
 if ball.y>550 or bricks.is_empty(): mode="over"

func _reset_bricks():
 bricks.clear()
 for row in range(3):
  for col in range(10): bricks.append(Rect2(62+col*85,90+row*35,72,22))

func _draw():
 draw_rect(Rect2(0,0,W,H),Color("#10172b"))
 if mode=="menu": _menu()
 elif mode=="adventure": _draw_adventure()
 elif mode=="snake": _draw_snake()
 elif mode=="breaker": _draw_breaker()
 elif mode=="football": _draw_football()
 elif mode=="win":
  _txt("TATA RETRO - TAMAT!",300,205,38,Color("#ffe66d"))
  _txt("Semua 10 level petualangan selesai",270,260,23,Color.WHITE)
  _txt("SCORE: %d"%score,400,310,26,Color("#8be9fd"))
  _txt("Tap layar untuk kembali ke menu",300,370,22,Color.WHITE)
 else:
  _txt("GAME OVER",365,220,42,Color("#ff595e"))
  _txt("SCORE: %d"%score,390,275,26,Color.WHITE)
  _txt("Tap layar untuk kembali ke menu",300,350,22,Color("#8be9fd"))

func _txt(s,x,y,size=22,color=Color.WHITE):
 draw_string(ThemeDB.fallback_font,Vector2(x,y),s,HORIZONTAL_ALIGNMENT_LEFT,-1,size,color)

func _menu():
 # Launcher bergaya konsol handheld klasik: panel glossy, slot game, dan tombol navigasi.
 draw_rect(Rect2(0,0,W,H),Color("#080d1c"))
 draw_rect(Rect2(0,0,W,8),Color("#35c8e8"))
 draw_rect(Rect2(18,18,924,504),Color("#17243b"),true,24)
 draw_rect(Rect2(24,24,912,492),Color("#101a2d"),true,20)
 draw_rect(Rect2(32,32,896,4),Color("#35516e"))
 # Header konsol
 draw_circle(Vector2(72,78),25,Color("#263d5b"))
 draw_circle(Vector2(72,78),18,Color("#43d9f5"))
 draw_rect(Rect2(64,70,16,16),Color("#10243b"),true,3)
 _txt("TATA RETRO",112,76,35,Color("#f4f8ff"))
 _txt("HANDHELD ARCADE  •  OFFLINE",114,103,13,Color("#75cce5"))
 draw_line(Vector2(48,126),Vector2(912,126),Color("#3b5875"),2)
 _txt("PILIH PERMAINAN",52,165,18,Color("#ffe28a"))
 _txt("GAME LIBRARY     04 TITLES",720,164,13,Color("#8ba8c4"))
 # Empat cover game dengan gaya menu konsol genggam.
 _card(Rect2(48,190,204,230),"ADVENTURE",Color("#23634f"),1)
 _card(Rect2(268,190,204,230),"SNAKE",Color("#315b3d"),2)
 _card(Rect2(488,190,204,230),"BREAKER",Color("#55417e"),3)
 _card(Rect2(708,190,204,230),"FOOTBALL",Color("#17634e"),4)
 # Footer seperti petunjuk tombol pada konsol.
 draw_line(Vector2(48,445),Vector2(912,445),Color("#3b5875"),2)
 draw_circle(Vector2(74,478),13,Color("#e84d59"))
 _txt("A",69,483,13,Color.WHITE)
 _txt("PILIH GAME",96,483,13,Color("#dce8f5"))
 draw_circle(Vector2(244,478),13,Color("#3c9bd8"))
 _txt("B",239,483,13,Color.WHITE)
 _txt("KEMBALI",266,483,13,Color("#dce8f5"))
 _txt("TAP / SENTUH KARTU UNTUK MULAI",610,483,12,Color("#82a2bf"))

func _card(r,label,col,number):
 var colors=[Color("#23634f"),Color("#315b3d"),Color("#55417e"),Color("#17634e")]
 var accent=[Color("#83e4b5"),Color("#b6f078"),Color("#d7b5ff"),Color("#8af0c4")]
 # Bayangan dan bingkai cover.
 draw_rect(Rect2(r.position.x+4,r.position.y+6,r.size.x,r.size.y),Color("#080e19"),true,12)
 draw_rect(r,colors[number-1],true,12)
 draw_rect(Rect2(r.position.x+5,r.position.y+5,r.size.x-10,r.size.y-10),Color(0.04,0.08,0.14,0.22),false,2,true)
 # Ilustrasi pixel sederhana tiap game.
 if number==1:
  draw_rect(Rect2(r.position.x+78,r.position.y+66,48,68),Color("#101827"))
  draw_rect(Rect2(r.position.x+85,r.position.y+47,34,27),Color("#101827"))
  draw_rect(Rect2(r.position.x+80,r.position.y+79,44,8),Color("#43c8f4"))
  draw_line(Vector2(r.position.x+122,r.position.y+83),Vector2(r.position.x+157,r.position.y+48),Color("#e8f4ff"),4)
  draw_rect(Rect2(r.position.x+22,r.position.y+145,160,3),accent[number-1])
 elif number==2:
  for j in range(5):
   draw_rect(Rect2(r.position.x+53+j*19,r.position.y+73,16,16),accent[number-1],true,3)
  draw_circle(Vector2(r.position.x+145,r.position.y+81),9,Color("#ffdc65"))
 elif number==3:
  draw_rect(Rect2(r.position.x+45,r.position.y+65,114,8),Color("#e5d7ff"),true,4)
  draw_circle(Vector2(r.position.x+101,r.position.y+110),12,Color("#ffe27a"))
  for j in range(4):
   draw_rect(Rect2(r.position.x+45+j*31,r.position.y+143,25,15),accent[number-1],true,3)
 else:
  draw_rect(Rect2(r.position.x+26,r.position.y+50,152,110),Color("#24865a"))
  draw_line(Vector2(r.position.x+102,r.position.y+50),Vector2(r.position.x+102,r.position.y+160),Color("#e6fff1"),2)
  draw_arc(Vector2(r.position.x+102,r.position.y+105),23,0,TAU,24,Color("#e6fff1"),2)
  draw_circle(Vector2(r.position.x+78,r.position.y+104),10,Color("#58b9ff"))
  draw_circle(Vector2(r.position.x+130,r.position.y+104),10,Color("#ff6b75"))
 # Strip judul ala cartridge.
 draw_rect(Rect2(r.position.x+8,r.position.y+174,r.size.x-16,42),Color("#0c1728"),true,7)
 _txt("%02d"%number,r.position.x+17,r.position.y+201,14,accent[number-1])
 _txt(label,r.position.x+48,r.position.y+201,16,Color("#f5f8ff"))

func _draw_adventure():
 _draw_water_floor()
 _txt("RETRO ADVENTURE  LEVEL %d/10   SCORE: %d"%[adventure_level,score],24,38,22,Color("#ffe66d"))
 for i in range(platforms.size()):
  var p=platforms[i]
  var raised=Rect2(p.position.x,p.position.y-65,p.size.x,p.size.y)
  _draw_terrain_platform(raised,i)
 for c in coins:
  if c!=Vector2.ZERO: draw_circle(c-Vector2(0,65),9,Color("#ffd60a"))
 for b in bamboo: _draw_bamboo(b)
 for piece in debris:
  draw_rect(Rect2(piece.pos.x,piece.pos.y,8,3),Color("#b7df69"))
 _draw_ninja()
 _controls(true)


func _draw_water_floor():
 # Lantai air dangkal bergaya pixel-art dengan pantulan dan riak bergerak.
 draw_rect(Rect2(0,390,W,150),Color("#082f49"))
 draw_rect(Rect2(0,390,W,8),Color("#0e7490"))
 for row in range(6):
  var y=405.0+row*25.0
  var drift= fposmod(water_time*(34.0+row*5.0)+row*53.0,150.0)
  for col in range(8):
   var x=col*150.0-drift
   var wave_y=y+sin(water_time*2.2+col*1.4+row)*3.0
   draw_line(Vector2(x,wave_y),Vector2(x+42,wave_y),Color(0.20,0.78,0.91,0.42-row*0.045),2.0)
   draw_line(Vector2(x+13,wave_y+4),Vector2(x+31,wave_y+4),Color(0.55,0.91,1.0,0.22),1.0)
 # Kilau pantulan cahaya di permukaan air.
 for i in range(12):
  var px=fposmod(i*91.0+water_time*22.0,W)
  var py=397.0+fposmod(i*37.0,125.0)
  draw_line(Vector2(px,py),Vector2(px+8.0+fposmod(i*7.0,12.0),py),Color(0.55,0.9,1.0,0.25),2.0)
 # Percikan muncul ketika ninja mulai melompat dari area air.
 if water_splash_timer>0.0:
  var strength=water_splash_timer/0.24
  for i in range(7):
   var sx=player.x+sin(i*TAU/7.0)*22.0*strength
   var sy=player.y+18.0-absf(cos(i*TAU/7.0))*15.0*strength
   draw_circle(Vector2(sx,sy),2.0+strength*2.0,Color(0.55,0.92,1.0,0.8))

func _draw_terrain_platform(r:Rect2,seed:int):
 # Lapisan tanah dengan variasi warna, batu kecil, akar, dan rumput pixel.
 draw_rect(r,Color("#70452b"))
 draw_rect(Rect2(r.position.x,r.position.y+5,r.size.x,r.size.y-5),Color("#8b5734"))
 for k in range(int(r.size.x/17.0)+1):
  var x=r.position.x+fposmod(float(k*29+seed*13),maxf(1.0,r.size.x-5.0))
  var y=r.position.y+10.0+fposmod(float(k*17+seed*7),maxf(1.0,r.size.y-12.0))
  var shade=Color("#5c3928") if k%2==0 else Color("#a66b3e")
  draw_rect(Rect2(x,y,3.0+float(k%3)*2.0,2.0),shade)
  if k%3==0:
   draw_rect(Rect2(x+5,y+5,4,3),Color("#c18a52"))
 # Garis tanah gelap di bawah lapisan rumput.
 draw_rect(Rect2(r.position.x,r.position.y,r.size.x,4),Color("#315b2b"))
 draw_rect(Rect2(r.position.x,r.position.y+2,r.size.x,5),Color("#4f8b35"))
 draw_rect(Rect2(r.position.x,r.position.y,r.size.x,2),Color("#a5d64b"))
 for k in range(int(r.size.x/12.0)+1):
  var gx=r.position.x+fposmod(float(k*19+seed*11),maxf(1.0,r.size.x-3.0))
  var gy=r.position.y+fposmod(float(k*7+seed*3),5.0)
  draw_rect(Rect2(gx,gy,3,3),Color("#75b843"))
  if k%2==0:
   draw_line(Vector2(gx+1,gy+1),Vector2(gx-2,gy-4),Color("#b4e36b"),1.5)
  if k%4==0:
   draw_line(Vector2(gx+2,gy+2),Vector2(gx+5,gy-3),Color("#8ccc4c"),1.5)
 # Akar kecil menggantung dari sisi tanah.
 if r.size.y>25:
  for k in range(int(r.size.x/75.0)):
   var rx=r.position.x+fposmod(float(k*83+seed*17),maxf(1.0,r.size.x-5.0))
   draw_line(Vector2(rx,r.position.y+r.size.y-2),Vector2(rx-2,r.position.y+r.size.y+4),Color("#4d3827"),2.0)

func _draw_bamboo(b):
 var r=Rect2(b.position.x,b.position.y-65,b.size.x,b.size.y)
 draw_rect(r,Color("#7b4b27"))
 for x in range(3):
  var px=r.position.x+7+x*13
  draw_rect(Rect2(px,r.position.y,5,r.size.y),Color("#3f8f45"))
  draw_line(Vector2(px,r.position.y+14),Vector2(px+5,r.position.y+14),Color("#b7df69"),2)
  draw_line(Vector2(px,r.position.y+34),Vector2(px+5,r.position.y+34),Color("#b7df69"),2)
 draw_rect(Rect2(r.position.x-5,r.position.y+8,r.size.x+10,5),Color("#a66a36"))
 draw_rect(Rect2(r.position.x-5,r.position.y+34,r.size.x+10,5),Color("#a66a36"))

func _draw_ninja():
 var x=player.x
 var y=player.y-65
 var moving=absf(vel.x)>15.0 and _ground()
 var stride=sin(animation_time)*5.0 if moving else 0.0
 var bob=absf(sin(animation_time))*2.0 if moving else 0.0
 if not _ground(): bob=-3.0
 y+=bob
 # Kaki animasi: bergantian saat berlari, posisi rapat saat diam.
 draw_rect(Rect2(x-9+stride,y-5,7,12),Color("#10131f"))
 draw_rect(Rect2(x+2-stride,y-5,7,12),Color("#10131f"))
 draw_rect(Rect2(x-12+stride,y+4,11,5),Color("#080b14"))
 draw_rect(Rect2(x+1-stride,y+4,11,5),Color("#080b14"))
 # Badan dan pelindung bahu.
 draw_rect(Rect2(x-10,y-25,20,23),Color("#183b66"))
 draw_rect(Rect2(x-13,y-23,6,16),Color("#10131f"))
 draw_rect(Rect2(x+7,y-23,6,16),Color("#10131f"))
 draw_rect(Rect2(x-7,y-22,14,4),Color("#2674a8"))
 # Kepala, rambut runcing, penutup wajah, dan mata bercahaya.
 draw_rect(Rect2(x-11,y-43,22,19),Color("#10131f"))
 draw_rect(Rect2(x-13,y-47,26,8),Color("#080b14"))
 draw_rect(Rect2(x-9,y-38,18,5),Color("#8be9fd"))
 draw_rect(Rect2(x-8,y-31,16,5),Color("#080b14"))
 draw_polygon(PackedVector2Array([Vector2(x-10,y-44),Vector2(x-18,y-52),Vector2(x-5,y-48),Vector2(x+1,y-55),Vector2(x+4,y-47),Vector2(x+14,y-52),Vector2(x+10,y-42)]),PackedColorArray([Color("#080b14")]))
 # Syal biru bergerak mengikuti arah lari.
 var scarf_tail=Vector2(-facing* (18.0+absf(sin(animation_time*1.7))*8.0),-27.0+sin(animation_time*2.0)*3.0)
 draw_polygon(PackedVector2Array([Vector2(x-facing*7,y-28),Vector2(x-facing*13,y-25),Vector2(x,y-19),Vector2(x+scarf_tail.x,y+scarf_tail.y)]),PackedColorArray([Color("#27c7ff")]))
 # Lengan pemegang katana berubah pose saat tebasan.
 var hand=Vector2(x+facing*12,y-17)
 var blade_dir=Vector2(facing*0.94,-0.34)
 if attack_timer>0.0:
  var swing=1.0-attack_timer/0.28
  blade_dir=Vector2(facing*cos(-1.1+swing*2.0),sin(-1.1+swing*2.0))
  hand=Vector2(x+facing*11,y-18)
 else:
  draw_line(Vector2(x+facing*7,y-22),hand,Color("#10131f"),7.0)
 var tip=hand+blade_dir*43.0
 draw_line(hand,tip,Color("#dcecff"),4.0)
 draw_line(hand-blade_dir*3.0+Vector2(-blade_dir.y,blade_dir.x)*5.0,hand-blade_dir*3.0-Vector2(-blade_dir.y,blade_dir.x)*5.0,Color("#d6a34a"),3.0)
 if attack_timer>0.0:
  var arc_center=Vector2(x+facing*18,y-22)
  var swing_progress=1.0-attack_timer/0.28
  var arc_start=deg_to_rad(-105.0+swing_progress*55.0) if facing>0 else deg_to_rad(285.0-swing_progress*55.0)
  draw_arc(arc_center,55,arc_start,arc_start+deg_to_rad(105.0),24,Color(0.35,0.85,1.0,0.95),6.0)
  draw_arc(arc_center,43,arc_start,arc_start+deg_to_rad(105.0),20,Color(0.75,0.95,1.0,0.8),2.0)

func _football(dt):
 football_time=maxf(0.0,football_time-dt)
 var input_axis=analog_axis if joystick_touch!=-1 else Input.get_vector("ui_left","ui_right","ui_up","ui_down")
 football_player+=input_axis*220.0*dt
 football_player.x=clamp(football_player.x,95.0,865.0)
 football_player.y=clamp(football_player.y,105.0,435.0)
 if input_axis.length()>0.1: football_facing=input_axis.normalized()
 # Bola bergerak dengan gesekan rumput.
 football_ball+=football_ballv*dt
 football_ballv=football_ballv.move_toward(Vector2.ZERO,125.0*dt)
 # Lawan mengejar bola dan menjaga gawang kanan.
 var target=football_ball+Vector2(22,0)
 football_enemy+= (target-football_enemy).normalized()*min(155.0*dt,football_enemy.distance_to(target))
 football_enemy.x=clamp(football_enemy.x,500.0,865.0)
 football_enemy.y=clamp(football_enemy.y,105.0,435.0)
 # Tabrakan sederhana pemain dan lawan dengan bola.
 if football_player.distance_to(football_ball)<27.0 and football_ballv.length()<80.0:
  football_ballv=football_facing*95.0
 if football_enemy.distance_to(football_ball)<27.0:
  football_ballv=Vector2(-190.0,randf_range(-45.0,45.0))
 # Gol kiri/kanan.
 if football_ball.x>920.0 and absf(football_ball.y-270.0)<85.0:
  football_score.x+=1
  _football_reset()
 elif football_ball.x<40.0 and absf(football_ball.y-270.0)<85.0:
  football_score.y+=1
  _football_reset()
 if football_ball.y<75.0 or football_ball.y>465.0: football_ballv.y*=-0.75
 if football_ball.x<25.0 or football_ball.x>935.0: football_ballv.x*=-0.7
 if football_time<=0.0: mode="over"

func _football_kick(power:float):
 if mode!="football" or football_player.distance_to(football_ball)>75.0: return
 var aim=Vector2(1.0,clamp((270.0-football_ball.y)/260.0,-0.45,0.45))
 football_ballv=aim.normalized()*(330.0*power)
 football_ball+=aim.normalized()*8.0

func _football_reset():
 football_ball=Vector2(480,270)
 football_ballv=Vector2.ZERO
 football_player=Vector2(220,270)
 football_enemy=Vector2(720,270)

func _draw_football():
 # Lapangan hijau pixel-art dan garis pertandingan.
 draw_rect(Rect2(55,65,850,410),Color("#167044"))
 for i in range(10):
  if i%2==0: draw_rect(Rect2(55+i*85,65,85,410),Color(0.08,0.48,0.25,0.28))
 draw_rect(Rect2(55,65,850,410),Color("#d8f3dc"),false,3.0)
 draw_line(Vector2(480,65),Vector2(480,475),Color("#d8f3dc"),3.0)
 draw_arc(Vector2(480,270),62,0,TAU,48,Color("#d8f3dc"),3.0)
 draw_circle(Vector2(480,270),5,Color("#d8f3dc"))
 draw_rect(Rect2(55,175,95,190),Color("#d8f3dc"),false,3.0)
 draw_rect(Rect2(810,175,95,190),Color("#d8f3dc"),false,3.0)
 draw_rect(Rect2(25,225,30,90),Color("#f1faee"),false,4.0)
 draw_rect(Rect2(905,225,30,90),Color("#f1faee"),false,4.0)
 _txt("TATA FC   %d - %d   %02d:%02d"%[football_score.x,football_score.y,int(football_time)/60,int(football_time)%60],330,42,23,Color("#ffe66d"))
 # Pemain biru dan lawan merah.
 draw_circle(football_enemy,18,Color("#e63946"))
 draw_rect(Rect2(football_enemy.x-12,football_enemy.y-6,24,15),Color("#f1faee"))
 draw_circle(football_player,19,Color("#168aad"))
 draw_rect(Rect2(football_player.x-12,football_player.y-7,24,16),Color("#caf0f8"))
 draw_circle(football_ball,10,Color("#ffffff"))
 draw_circle(football_ball,3,Color("#202020"))
 # Kontrol sentuh sisi kanan.
 draw_circle(Vector2(710,380),42,Color(0.2,0.75,0.5,0.55))
 _txt("PASS",680,387,18,Color.WHITE)
 draw_circle(Vector2(850,430),53,Color(0.85,0.35,0.2,0.65))
 _txt("SHOOT",810,438,18,Color.WHITE)
 draw_circle(Vector2(125,430),78,Color(0.18,0.25,0.38,0.28))
 draw_circle(Vector2(125,430)+analog_axis*43.0,30,Color(0.65,0.85,1.0,0.5))

func _draw_snake():
 _txt("SNAKE CLASSIC   SCORE: %d"%score,24,38,22,Color("#ffe66d"))
 for x in range(30):
  for y in range(16): draw_rect(Rect2(90+x*26,75+y*26,24,24),Color("#1b2945"),false)
 for s in snake: draw_rect(Rect2(90+s.x*26,75+s.y*26,23,23),Color("#80ed99"))
 draw_rect(Rect2(90+food.x*26,75+food.y*26,23,23),Color("#ff595e"))
 _txt("Geser layar ke arah yang diinginkan untuk belok",285,515,18,Color("#8be9fd"))

func _draw_breaker():
 _txt("BRICK BREAKER   SCORE: %d"%score,24,38,22,Color("#ffe66d"))
 for b in bricks: draw_rect(b,Color("#ff595e"))
 draw_rect(Rect2(paddle-65,465,130,15),Color("#8be9fd"),true,5)
 draw_circle(ball,9,Color("#ffe66d"))
 _controls(false)

func _controls(can_jump):
 # Analog virtual: area ibu jari kiri, dengan knob yang mengikuti arah geseran.
 draw_circle(Vector2(125,430),78,Color(0.18,0.25,0.38,0.28))
 draw_circle(Vector2(125,430),58,Color(0.30,0.39,0.55,0.20))
 draw_arc(Vector2(125,430),78,0,TAU,64,Color(0.65,0.85,1.0,0.38),2.0)
 var knob=Vector2(125,430)+analog_axis*43.0
 draw_circle(knob,31,Color(0.55,0.85,1.0,0.42))
 draw_circle(knob,18,Color(0.85,0.97,1.0,0.58))
 if can_jump:
  draw_circle(Vector2(735,350),48,Color(0.12,0.58,0.78,0.30))
  draw_circle(Vector2(735,350),36,Color(0.18,0.72,0.92,0.62))
  _txt("SLASH",698,357,17,Color.WHITE)
  draw_circle(Vector2(850,430),63,Color(0.38,0.22,0.52,0.48))
  draw_circle(Vector2(850,430),49,Color(0.61,0.36,0.86,0.72))
  _txt("JUMP",812,438,22,Color.WHITE)

func _to_game_pos(screen_pos):
 return screen_pos*Vector2(W,H)/get_viewport_rect().size

func _move_analog(p):
 var delta=p-Vector2(125,430)
 if delta.length()>1.0:
  analog_axis=delta.normalized()*min(delta.length()/65.0,1.0)
 else:
  analog_axis=Vector2.ZERO
 left=analog_axis.x < -0.18
 right=analog_axis.x > 0.18

func _release_controls(index):
 if joystick_touch==index:
  joystick_touch=-1
  analog_axis=Vector2.ZERO
  left=false
  right=false
 if jump_touch==index:
  jump_touch=-1
  jump=false
 if attack_touch==index: attack_touch=-1

func _input(e):
 if e is InputEventKey and e.pressed and not e.echo:
  if mode=="menu":
   if e.keycode==KEY_1: _start("adventure")
   elif e.keycode==KEY_2: _start("snake")
   elif e.keycode==KEY_3: _start("breaker")
   elif e.keycode==KEY_4: _start("football")
  elif mode=="adventure" and (e.keycode==KEY_Z or e.keycode==KEY_X): _attack()
  elif mode=="football" and e.keycode==KEY_Z: _football_kick(0.72)
  elif mode=="football" and e.keycode==KEY_X: _football_kick(1.0)
  elif e.keycode==KEY_ESCAPE: mode="menu"

 if e is InputEventScreenTouch:
  var p=_to_game_pos(e.position)
  if e.pressed:
   if mode=="menu":
    if p.y>190 and p.y<410:
     if p.x<250: _start("adventure")
     elif p.x<480: _start("snake")
     elif p.x<710: _start("breaker")
     else: _start("football")
   elif mode=="over" or mode=="win":
    mode="menu"
   elif mode=="snake":
    snake_touch_index=e.index
    snake_touch_start=p
   elif mode=="adventure" or mode=="breaker" or mode=="football":
    if p.x<280 and p.y>330:
     joystick_touch=e.index
     _move_analog(p)
    elif mode=="adventure" and p.x>665 and p.x<805 and p.y>295 and p.y<405:
     attack_touch=e.index
     _attack()
    elif mode=="adventure" and p.x>805 and p.y>330:
     jump_touch=e.index
     jump=true
    elif mode=="football" and p.x>620 and p.x<805 and p.y>295 and p.y<410:
     _football_kick(0.72)
    elif mode=="football" and p.x>805 and p.y>330:
     _football_kick(1.0)
    elif mode=="breaker":
     paddle=p.x
  else:
   if mode=="snake" and snake_touch_index==e.index:
    _snake_swipe(p-snake_touch_start)
    snake_touch_index=-1
   _release_controls(e.index)

 elif e is InputEventScreenDrag:
  var p=_to_game_pos(e.position)
  if e.index==joystick_touch:
   _move_analog(p)
  elif mode=="breaker":
   paddle=clamp(p.x,65,895)

 elif e is InputEventMouseButton:
  var p=_to_game_pos(e.position)
  if e.pressed:
   if mode=="menu":
    if p.y>190 and p.y<410:
     if p.x<250: _start("adventure")
     elif p.x<480: _start("snake")
     elif p.x<710: _start("breaker")
     else: _start("football")
   elif mode=="over" or mode=="win":
    mode="menu"
   elif mode=="snake":
    snake_touch_index=-2
    snake_touch_start=p
   elif mode=="adventure" or mode=="breaker" or mode=="football":
    if p.x<280 and p.y>330:
     joystick_touch=-2
     _move_analog(p)
    elif mode=="adventure" and p.x>665 and p.x<805 and p.y>295 and p.y<405:
     attack_touch=-2
     _attack()
    elif mode=="adventure" and p.x>805 and p.y>330:
     jump_touch=-2
     jump=true
    elif mode=="football" and p.x>620 and p.x<805 and p.y>295 and p.y<410:
     _football_kick(0.72)
    elif mode=="football" and p.x>805 and p.y>330:
     _football_kick(1.0)
    elif mode=="breaker":
     paddle=p.x
  else:
   if mode=="snake" and snake_touch_index==-2:
    _snake_swipe(p-snake_touch_start)
    snake_touch_index=-1
   _release_controls(-2)

 elif e is InputEventMouseMotion:
  var p=_to_game_pos(e.position)
  if joystick_touch==-2:
   _move_analog(p)
  elif mode=="breaker":
   paddle=clamp(p.x,65,895)

func _start(which):
 mode=which
 analog_axis=Vector2.ZERO
 debris.clear()
 attack_timer=0.0
 attack_cooldown=0.0
 facing=1.0
 joystick_touch=-1
 jump_touch=-1
 left=false
 right=false
 jump=false
 score=0
 football_score=Vector2i.ZERO
 football_time=90.0
 football_ball=Vector2(480,270)
 football_ballv=Vector2.ZERO
 football_player=Vector2(220,270)
 football_enemy=Vector2(720,270)
 adventure_level=1
 _load_adventure_level()
 snake=[Vector2i(10,10),Vector2i(9,10),Vector2i(8,10)]
 dir=Vector2i.RIGHT
 food=Vector2i(18,10)
 tick=0
 ball=Vector2(480,390)
 ballv=Vector2(220,-250)
 paddle=480
 _reset_bricks()
