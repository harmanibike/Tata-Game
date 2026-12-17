extends Node2D
const W=960.0
const H=540.0
const GAME_CARD_ATLAS=preload("res://assets/game_cards.svg")
var mode="menu"
var last_played_mode="adventure"
var game_paused=false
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
var adventure_unlocked_level=1
var best_scores={"adventure":0,"snake":0,"breaker":0,"football":0,"moto":0,"tetris":0}
var resume_snapshot={}
var autosave_timer=0.0
var commando_world_x=180.0
var commando_camera=0.0
var commando_player_y=390.0
var commando_vy=0.0
var commando_grounded=true
var commando_facing=1.0
var commando_health=100.0
var commando_ammo=120
var commando_grenades=5
var commando_fire_timer=0.0
var commando_grenade_timer=0.0
var commando_spawn_timer=1.2
var commando_boss_hp=0.0
var commando_boss_active=false
var commando_boss_defeated=false
var commando_enemies=[]
var commando_bullets=[]
var commando_enemy_bullets=[]
var commando_grenade_list=[]
var commando_explosions=[]
var commando_pickups=[]
var commando_message="MISI 01 • TEMBUS GARIS PERTAHANAN"
var commando_fire_touch=-1
var commando_grenade_touch=-1
var commando_jump_touch=-1
var city_player=Vector2(470.0,270.0)
var city_car=Vector2(590.0,285.0)
var city_camera=Vector2.ZERO
var city_in_car=false
var city_car_speed=0.0
var city_health=100.0
var city_money=250
var city_mission=0
var city_mission_done=false
var city_police=[]
var city_traffic=[]
var city_pedestrians=[]
var city_bullets=[]
var city_fire_cooldown=0.0
var city_walk_phase=0.0
var city_player_moving=false
var city_shot_flash=0.0
var city_message="CARI KENDARAAN DAN MULAI MISI"
var city_time=0.0
var city_target=Vector2(760,115)
var city_wanted=0
var city_escape_timer=0.0
var city_disguise_timer=0.0
var city_disguise_cooldown=0.0
var city_player_facing=1.0
var city_car_heading=Vector2(1,0)
var city_vehicle_type="car"
var city_bike_pos=Vector2(520,330)
var city_motor_pos=Vector2(700,330)
var city_boat_pos=Vector2(2050,270)
var city_fish_count=0
var city_fishing_cooldown=0.0
var city_shop_open=false
var city_shop_index=-1
var city_bike_owned=false
var city_motor_owned=false
var city_food=0
var city_parts=0

var menu_selected_game=0
var selected_game_return="menu"
var menu_swipe_start=Vector2.ZERO
var menu_swipe_active=false
var exit_confirm_visible=false
var snake_touch_index=-1
var snake_touch_start=Vector2.ZERO
var bamboo=[]
var attack_touch=-1
var attack_timer=0.0
var attack_cooldown=0.0
var ultimate_timer=0.0
var ultimate_cooldown=0.0
var ultimate_hit_flash=0.0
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
var race_x=480.0
var race_lean=0.0
var race_speed=210.0
var race_distance=0.0
var race_elapsed=0.0
var race_lap_elapsed=0.0
var race_last_lap_time=0.0
var race_lap=1
var race_rivals=[]
var race_spawn=0.0
var race_position=21
var race_overtakes=0
var race_reward_paid=false
var race_reward_coins=0
var race_reward_diamonds=0
var race_gas=false
var race_brake=false
var race_gas_touch=-1
var race_brake_touch=-1
var chess_board=[]
var chess_turn="w"
var chess_selected=Vector2i(-1,-1)
var chess_last_from=Vector2i(-1,-1)
var chess_last_to=Vector2i(-1,-1)
var chess_legal_moves=[]
var chess_difficulty="Mudah"
var chess_status="Giliran Anda"
var chess_game_over=false
var chess_ai_busy=false
var pet_hatched=false
var pet_name="BYTE"
var pet_hunger=85.0
var pet_happiness=80.0
var pet_energy=90.0
var pet_clean=90.0
var pet_age=0.0
var pet_action_message="Telur digital menunggu menetas!"
var pet_action_timer=0.0
var coins_wallet=0
var points_wallet=0
var diamonds_wallet=0
var diamonds=[]
var adventure_lives=5
var adventure_double_jump_used=false
var owned_items={"heart":false,"speed":false,"double_jump":false,"blue_katana":false,"snake_slow":false,"breaker_wide":false,"football_power":false,"smack_power":false,"smack_speed":false,"smack_guard":false}
var adventure_invulnerable=0.0
var adventure_checkpoint=Vector2(65,390)
var adventure_enemies=[]
var adventure_zone="HUTAN BAMBU"
var shop_return_mode="adventure"
var shop_category=0
var owned_cosmetics={"skin_crimson":false,"skin_shadow":false,"skin_gold":false,"aura_blue":false,"aura_purple":false,"trail_lightning":false,"victory_spin":false,"victory_pose":false,"slash_wave":false}
var equipped_cosmetics={"skin":"skin_default","aura":"none","trail":"none","victory":"classic","slash":"classic"}
var card_deck=[]
var player_hand=[]
var dealer_hand=[]
var card_message="Pilih Blackjack untuk mulai."
var card_round_over=true
var card_wins=0
var card_streak=0
var card_reward_message=""
var high_card_player={}
var high_card_dealer={}
var high_card_revealed=false
var high_card_result=""
var capsa_hand=[]
var capsa_rows=[[],[],[]]
var capsa_cpu_rows=[[],[],[]]
var capsa_selected=-1
var capsa_stage=0
var capsa_message="Pilih kartu, lalu pilih baris depan/tengah/belakang."
var capsa_result=""
var crazy_hand=[]
var crazy_cpu_hand=[]
var crazy_pile={}
var crazy_stock=[]
var crazy_selected=-1
var crazy_stage=0
var crazy_message=""
var crazy_winner=""
var baccarat_player=[]
var baccarat_banker=[]
var baccarat_stage=0
var baccarat_result=""
var baccarat_player_total=0
var baccarat_banker_total=0
var baccarat_bet="PLAYER"
var poker_player=[]
var poker_cpu=[]
var poker_discards=[]
var poker_stage=0
var poker_result=""
var poker_player_score=0
var poker_cpu_score=0
var sol_tableau=[]
var sol_stock=[]
var sol_waste=[]
var sol_foundations=[[],[],[],[]]
var sol_selected_col=-1
var sol_selected_index=-1
var sol_message=""
var wild_player=Vector2(475,270)
var wild_wood=0
var wild_stone=0
var wild_fish=0
var wild_seeds=3
var wild_food=2
var wild_house_level=0
var wild_chickens=0
var wild_cows=0
var wild_crop_stage=0.0
var wild_day=1
var wild_time=0.0
var wild_message="Jelajahi hutan dan bangun tempat tinggalmu."
var wild_weather="CERAH"
var wild_weather_timer=0.0
var wild_hunger=100.0
var wild_health=100.0
var wild_meat=0
var wild_hide=0
var wild_hunger_timer=0.0
var wild_in_cave=false
var wild_pickaxe=false
var wild_ore=0
var wild_cave_attack_timer=0.0
var wild_particles=[]
var wild_action_cooldown=0.0
var wild_crop_count=0
var smack_player=Vector2(310,300)
var smack3d_viewport:SubViewport
var smack3d_player:Dictionary={}
var smack3d_enemy:Dictionary={}
var smack3d_world:Node3D
var smack3d_player_style_index=-1
var smack3d_enemy_style_index=-1
var smack3d_effects:Array=[]
var smack_enemy=Vector2(650,300)
var smack_player_hp=100.0
var smack_enemy_hp=100.0
var smack_timer=180.0
var smack_finish_pose_time=0.0
var smack_cd=0.0
var smack_special_cd=0.0
var smack_guard_timer=0.0
var smack_dodge_timer=0.0
var smack_dodge_cd=0.0
var smack_combo_count=0
var smack_combo_timer=0.0
var smack_enemy_guard_timer=0.0
var smack_enemy_guard_cd=3.2
var smack_selected_character=0
var smack_unlocked_characters={"0":true,"1":false,"2":false,"3":false,"4":false,"5":false}
var smack_character_message="PILIH PEGULAT ANDALANMU"
var smack_character_roster=[{"name":"TITAN BLUE","role":"POWERHOUSE","price":0,"currency":"KOIN","power":1.0,"speed":1.0,"defense":1.0,"shirt":Color("#168bd0"),"skin":Color("#d6a27f")},{"name":"CRIMSON FURY","role":"STRIKER","price":250,"currency":"KOIN","power":1.12,"speed":1.08,"defense":0.92,"shirt":Color("#b8324e"),"skin":Color("#c98d6d")},{"name":"IRON MAUL","role":"HEAVYWEIGHT","price":450,"currency":"KOIN","power":1.25,"speed":0.88,"defense":1.18,"shirt":Color("#555d69"),"skin":Color("#a9785c")},{"name":"SHADOW ACE","role":"TECHNICAL","price":650,"currency":"KOIN","power":0.98,"speed":1.22,"defense":1.0,"shirt":Color("#352d58"),"skin":Color("#d5a17e")},{"name":"GOLDEN VIPER","role":"LEGEND","price":8,"currency":"DIAMOND","power":1.18,"speed":1.12,"defense":1.12,"shirt":Color("#b58a2c"),"skin":Color("#c58c69")},{"name":"NIGHT REAPER","role":"ELITE","price":12,"currency":"DIAMOND","power":1.3,"speed":1.0,"defense":1.25,"shirt":Color("#202633"),"skin":Color("#986d59")}]
var smack_message="DEKATI LAWAN!"
var smack_anim="idle"
var smack_anim_timer=0.0
var smack_enemy_anim="idle"
var smack_enemy_anim_timer=0.0
var smack_enemy_attack_cd=1.2
var smack_pin_meter=0.0
var smack_pin_active=false
var smack_reward_paid=false
var smack_winner=false
var smack_tournament=false
var smack_tournament_match=0
var smack_enemy_power=1.0
var smack_opponent_name="THE ROOKIE"
var smack_champion_title=false
var smack_throw_phase=0
var smack_throw_timer=0.0
var smack_throw_enemy_y=300.0
var tetris_board=[]
var tetris_piece=[]
var tetris_next_piece=[]
var tetris_pos=Vector2i(3,0)
var tetris_gravity=0.0
var tetris_score=0
var tetris_lines=0
var tetris_level=1
var tetris_difficulty=0
var tetris_skin=0
var tetris_reward_paid=false

func _ready():
 DisplayServer.screen_set_orientation(DisplayServer.SCREEN_LANDSCAPE)
 randomize()
 _load_save()
 _reset_bricks()
 _smack3d_setup()

func _process(dt):
 if mode=="shop":
  animation_time+=dt
 if mode=="smack_finish":
  smack_finish_pose_time+=dt
 if game_paused:
  queue_redraw()
  return
 _smack3d_sync_roster()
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
 elif mode=="smackdown":
  _smack_update(dt)
  _smack3d_update(dt)
 elif mode=="tetris": _tetris_update(dt)
 elif mode=="moto": _race(dt)
 elif mode=="pet": _pet_update(dt)
 elif mode=="wild": _wild_update(dt)
 elif mode=="metal_slug": _commando_update(dt)
 elif mode=="tata_city": _city_update(dt)
 elif mode=="chess" and chess_turn=="b" and not chess_game_over and not chess_ai_busy: _chess_ai_move()
 if mode in ["adventure","snake","breaker","football","moto","chess","pet","wild","smackdown","tetris","metal_slug","tata_city"]:
  autosave_timer+=dt
  if autosave_timer>=5.0:
   _save_game()
   autosave_timer=0.0
 queue_redraw()

func _adventure(dt):
 attack_timer=maxf(0.0,attack_timer-dt)
 attack_cooldown=maxf(0.0,attack_cooldown-dt)
 ultimate_timer=maxf(0.0,ultimate_timer-dt)
 ultimate_cooldown=maxf(0.0,ultimate_cooldown-dt)
 ultimate_hit_flash=maxf(0.0,ultimate_hit_flash-dt)
 water_splash_timer=maxf(0.0,water_splash_timer-dt)
 adventure_invulnerable=maxf(0.0,adventure_invulnerable-dt)
 var axis=analog_axis.x if joystick_touch!=-1 else Input.get_axis("ui_left","ui_right")
 if left: axis=-1
 if right: axis=1
 var over_water=not _is_over_stone(player.x)
 var water_contact=over_water and player.y>300.0 and adventure_level>=6 and adventure_level<=10
 var max_run=190.0 if water_contact else (285.0 if owned_items["speed"] else 250.0)
 vel.x=move_toward(vel.x,axis*max_run,(650.0 if water_contact else 1100.0)*dt)
 if water_contact and absf(axis)<0.12: vel.x=move_toward(vel.x,0.0,430.0*dt)
 vel.y+=(1030.0 if water_contact and vel.y<0.0 else 850.0)*dt
 var on_ground=_ground()
 if on_ground: adventure_double_jump_used=false
 var jump_pressed=Input.is_action_just_pressed("ui_accept") or jump or (joystick_touch!=-1 and analog_axis.y < -0.65)
 if jump_pressed and (on_ground or (owned_items["double_jump"] and not adventure_double_jump_used)):
  if on_ground: vel.y=-430.0 if water_contact else -480.0
  else:
   vel.y=-390.0
   adventure_double_jump_used=true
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
   coins_wallet+=10
   score+=10
   points_wallet+=10
   _save_game()
 for i in range(diamonds.size()):
  if diamonds[i]!=Vector2.ZERO and player.distance_to(diamonds[i])<28:
   diamonds[i]=Vector2.ZERO
   diamonds_wallet+=1
   _save_game()
 for i in range(adventure_enemies.size()-1,-1,-1):
  var enemy=adventure_enemies[i]
  enemy["hit_timer"]=maxf(0.0,enemy.get("hit_timer",0.0)-dt)
  enemy["hurt_timer"]=maxf(0.0,enemy.get("hurt_timer",0.0)-dt)
  enemy["anim"]+=dt
  # Musuh yang terkena tebasan terangkat ke udara, lalu jatuh kembali.
  if enemy.get("airborne",false):
   enemy["pos"].y+=enemy.get("launch_vy",0.0)*dt
   enemy["launch_vy"]+=620.0*dt
   if enemy["pos"].y>=433.0:
    enemy["pos"].y=433.0
    enemy["launch_vy"]=0.0
    enemy["airborne"]=false
  else:
   var distance_x=player.x-enemy["pos"].x
   if absf(distance_x)<185.0:
    enemy["dir"]=signf(distance_x) if absf(distance_x)>8.0 else enemy["dir"]
    enemy["pos"].x+=enemy["dir"]*enemy["speed"]*1.25*dt
   else:
    enemy["pos"].x+=enemy["dir"]*enemy["speed"]*dt
  if enemy["pos"].x<enemy["min_x"]:
   enemy["pos"].x=enemy["min_x"]
   enemy["dir"]=1.0
  elif enemy["pos"].x>enemy["max_x"]:
   enemy["pos"].x=enemy["max_x"]
   enemy["dir"]=-1.0
  if adventure_invulnerable<=0.0 and player.distance_to(enemy["pos"])<31.0:
   adventure_lives-=1
   adventure_invulnerable=1.3
   vel=Vector2(-facing*140.0,-210.0)
   if adventure_lives<=0:
    adventure_lives=5 if not owned_items["heart"] else 6
    player=adventure_checkpoint
    vel=Vector2.ZERO
 if player.x>=925.0 and player.y>360.0:
  coins_wallet+=35+adventure_level*2
  points_wallet+=20+adventure_level*2
  if adventure_level%5==0: diamonds_wallet+=2
  _save_game()
  if adventure_level<30:
   adventure_level+=1
   adventure_unlocked_level=maxi(adventure_unlocked_level,adventure_level)
   _save_game()
   _load_adventure_level()
  else:
   mode="win"
   best_scores["adventure"]=maxi(int(best_scores.get("adventure",0)),score)
   resume_snapshot={}
   _save_game()
 if player.y>600:
  player=adventure_checkpoint
  vel=Vector2.ZERO
  adventure_lives=maxi(1,adventure_lives-1)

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
 for i in range(adventure_enemies.size()-1,-1,-1):
  var enemy=adventure_enemies[i]
  var enemy_pos=enemy["pos"]
  var hit_x=(enemy_pos.x-player.x)*facing
  if absf(enemy_pos.y-player.y)<72.0 and hit_x>0.0 and hit_x<112.0 and enemy.get("hit_timer",0.0)<=0.0:
   enemy["hp"]-=1
   enemy["hit_timer"]=0.38
   enemy["hurt_timer"]=0.32
   enemy["airborne"]=true
   enemy["launch_vy"]=-285.0 if int(enemy.get("kind",0))<2 else -235.0
   enemy["pos"].x=clampf(enemy["pos"].x+facing*22.0,float(enemy["min_x"]),float(enemy["max_x"]))
   if enemy["hp"]<=0:
    for piece in range(7):
     debris.append({"pos":Vector2(enemy_pos.x+randf_range(-12,12),enemy_pos.y-65+randf_range(-15,12)),"velocity":Vector2(randf_range(-135,135),randf_range(-190,-55)),"life":0.55})
    adventure_enemies.remove_at(i)
    score+=25
    points_wallet+=25
    coins_wallet+=5
    _save_game()

func _ultimate():
 if mode!="adventure" or ultimate_cooldown>0.0: return
 # Serangan kilat; posisi ninja tidak pernah diubah.
 ultimate_timer=0.72
 ultimate_cooldown=7.0
 ultimate_hit_flash=0.42
 attack_timer=0.28
 for i in range(adventure_enemies.size()-1,-1,-1):
  var enemy=adventure_enemies[i]
  var enemy_pos=enemy["pos"]
  if player.distance_to(enemy_pos)<255.0:
   enemy["hp"]-=2
   enemy["hurt_timer"]=0.55
   enemy["hit_timer"]=0.38
   enemy["airborne"]=true
   enemy["launch_vy"]=-330.0 if int(enemy.get("kind",0))<2 else -275.0
   enemy["pos"].x=clampf(enemy_pos.x+facing*18.0,float(enemy["min_x"]),float(enemy["max_x"]))
   if enemy["hp"]<=0:
    for piece in range(10):
     debris.append({"pos":Vector2(enemy_pos.x+randf_range(-18,18),enemy_pos.y-65+randf_range(-18,12)),"velocity":Vector2(randf_range(-190,190),randf_range(-240,-65)),"life":0.7})
    adventure_enemies.remove_at(i)
    score+=40
    points_wallet+=40
    coins_wallet+=8
    _save_game()
func _all_coins_collected():
 for coin in coins:
  if coin!=Vector2.ZERO: return false
 return true

func _load_adventure_level():
 platforms=[Rect2(0,455,960,85)]
 bamboo=[]
 adventure_enemies=[]
 var pattern=(adventure_level-1)%5
 var zone_index=int((adventure_level-1)/5)
 var zones=["HUTAN BAMBU","SUNGAI BATU","GUA KRISTAL","GUNUNG ES","KASTIL BAYANGAN","KUIL LANGIT"]
 adventure_zone=zones[mini(zone_index,5)]
 if pattern==0:
  platforms += [Rect2(190,410,170,18),Rect2(455,395,165,18),Rect2(700,410,150,18)]
 elif pattern==1:
  platforms += [Rect2(150,415,190,18),Rect2(420,405,180,18),Rect2(690,415,170,18)]
 elif pattern==2:
  platforms += [Rect2(180,405,180,18),Rect2(445,390,175,18),Rect2(710,405,160,18)]
 elif pattern==3:
  platforms += [Rect2(140,415,190,18),Rect2(405,400,190,18),Rect2(680,415,180,18)]
 else:
  platforms += [Rect2(170,410,190,18),Rect2(435,395,185,18),Rect2(705,410,165,18)]
 coins=[Vector2(245,425),Vector2(510,425),Vector2(785,425)]
 diamonds=[]
 if adventure_level%5==0: diamonds=[Vector2(520,360)]
 if adventure_level%3==0: coins.append(Vector2(520,365))
 if adventure_level%4==0: bamboo=[Rect2(340,390,30,65)]
 if adventure_level%5==0: bamboo.append(Rect2(690,390,30,65))
 if adventure_level>=3:
  var enemy_hp=2 if adventure_level>=11 else 1
  var enemy_speed=34.0+float(adventure_level)*0.45
  adventure_enemies.append({"pos":Vector2(570,433),"min_x":500.0,"max_x":665.0,"dir":1.0,"speed":enemy_speed,"hp":enemy_hp,"max_hp":enemy_hp,"kind":0,"hit_timer":0.0,"hurt_timer":0.0,"anim":0.0})
 if adventure_level>=11:
  var guard_hp=2 if adventure_level<21 else 3
  adventure_enemies.append({"pos":Vector2(815,433),"min_x":750.0,"max_x":885.0,"dir":-1.0,"speed":42.0+float(adventure_level)*0.35,"hp":guard_hp,"max_hp":guard_hp,"kind":1 if adventure_level<21 else 2,"hit_timer":0.0,"hurt_timer":0.0,"anim":0.0})
 player=Vector2(65,433)
 vel=Vector2.ZERO
 adventure_checkpoint=Vector2(65,433)
 adventure_invulnerable=0.0
 adventure_double_jump_used=false


func _load_save():
 var cfg=ConfigFile.new()
 if cfg.load("user://tata_retro_save.cfg")==OK:
  coins_wallet=int(cfg.get_value("wallet","coins",0))
  diamonds_wallet=int(cfg.get_value("wallet","diamonds",0))
  points_wallet=int(cfg.get_value("wallet","points",0))
  city_bike_owned=bool(cfg.get_value("city","bike_owned",false))
  city_motor_owned=bool(cfg.get_value("city","motor_owned",false))
  city_food=int(cfg.get_value("city","food",0))
  city_parts=int(cfg.get_value("city","parts",0))
  city_fish_count=int(cfg.get_value("city","fish_count",0))
  adventure_unlocked_level=clampi(int(cfg.get_value("progress","adventure_unlocked_level",1)),1,30)
  best_scores=cfg.get_value("progress","best_scores",best_scores)
  resume_snapshot=cfg.get_value("progress","resume_snapshot",{})
  smack_champion_title=bool(cfg.get_value("progress","smack_champion_title",false))
  smack_selected_character=clampi(int(cfg.get_value("smackdown","selected_character",0)),0,smack_character_roster.size()-1)
  smack_unlocked_characters=cfg.get_value("smackdown","unlocked_characters",smack_unlocked_characters)
  pet_hatched=bool(cfg.get_value("pet","hatched",pet_hatched))
  pet_name=str(cfg.get_value("pet","name",pet_name))
  pet_hunger=float(cfg.get_value("pet","hunger",pet_hunger))
  pet_happiness=float(cfg.get_value("pet","happiness",pet_happiness))
  pet_energy=float(cfg.get_value("pet","energy",pet_energy))
  pet_clean=float(cfg.get_value("pet","clean",pet_clean))
  pet_age=float(cfg.get_value("pet","age",pet_age))
  card_wins=int(cfg.get_value("cards","wins",0))
  card_streak=int(cfg.get_value("cards","streak",0))
  wild_wood=int(cfg.get_value("wild","wood",0))
  wild_stone=int(cfg.get_value("wild","stone",0))
  wild_fish=int(cfg.get_value("wild","fish",0))
  wild_seeds=int(cfg.get_value("wild","seeds",3))
  wild_food=int(cfg.get_value("wild","food",2))
  wild_house_level=int(cfg.get_value("wild","house",0))
  wild_chickens=int(cfg.get_value("wild","chickens",0))
  wild_cows=int(cfg.get_value("wild","cows",0))
  wild_crop_stage=float(cfg.get_value("wild","crop_stage",0.0))
  wild_day=int(cfg.get_value("wild","day",1))
  wild_weather=str(cfg.get_value("wild","weather","CERAH"))
  wild_hunger=float(cfg.get_value("wild","hunger",100.0))
  wild_health=float(cfg.get_value("wild","health",100.0))
  wild_meat=int(cfg.get_value("wild","meat",0))
  wild_hide=int(cfg.get_value("wild","hide",0))
  wild_pickaxe=bool(cfg.get_value("wild","pickaxe",false))
  wild_ore=int(cfg.get_value("wild","ore",0))
  var saved_items=cfg.get_value("wallet","items",{})
  for item_key in owned_items.keys():
   owned_items[item_key]=saved_items.get(item_key,false)
  var saved_cosmetics=cfg.get_value("wallet","cosmetics",owned_cosmetics)
  for cosmetic_key in owned_cosmetics.keys():
   owned_cosmetics[cosmetic_key]=saved_cosmetics.get(cosmetic_key,false)
  equipped_cosmetics=cfg.get_value("wallet","equipped",equipped_cosmetics)

func _save_game():
 if mode in ["adventure","snake","breaker"]:
  best_scores[mode]=maxi(int(best_scores.get(mode,0)),score)
 elif mode=="football":
  best_scores["football"]=maxi(int(best_scores.get("football",0)),football_score.x)
 elif mode=="moto":
  best_scores["moto"]=maxi(int(best_scores.get("moto",0)),score)
 elif mode=="tetris":
  best_scores["tetris"]=maxi(int(best_scores.get("tetris",0)),tetris_score)
 var cfg=ConfigFile.new()
 cfg.set_value("wallet","coins",coins_wallet)
 cfg.set_value("wallet","diamonds",diamonds_wallet)
 cfg.set_value("wallet","points",points_wallet)
 cfg.set_value("city","bike_owned",city_bike_owned)
 cfg.set_value("city","motor_owned",city_motor_owned)
 cfg.set_value("city","food",city_food)
 cfg.set_value("city","parts",city_parts)
 cfg.set_value("city","fish_count",city_fish_count)
 cfg.set_value("wallet","items",owned_items)
 cfg.set_value("wallet","cosmetics",owned_cosmetics)
 cfg.set_value("wallet","equipped",equipped_cosmetics)
 cfg.set_value("progress","adventure_unlocked_level",adventure_unlocked_level)
 cfg.set_value("progress","best_scores",best_scores)
 cfg.set_value("progress","smack_champion_title",smack_champion_title)
 cfg.set_value("smackdown","selected_character",smack_selected_character)
 cfg.set_value("smackdown","unlocked_characters",smack_unlocked_characters)
 cfg.set_value("pet","hatched",pet_hatched)
 cfg.set_value("pet","name",pet_name)
 cfg.set_value("pet","hunger",pet_hunger)
 cfg.set_value("pet","happiness",pet_happiness)
 cfg.set_value("pet","energy",pet_energy)
 cfg.set_value("pet","clean",pet_clean)
 cfg.set_value("pet","age",pet_age)
 cfg.set_value("cards","wins",card_wins)
 cfg.set_value("cards","streak",card_streak)
 cfg.set_value("wild","wood",wild_wood)
 cfg.set_value("wild","stone",wild_stone)
 cfg.set_value("wild","fish",wild_fish)
 cfg.set_value("wild","seeds",wild_seeds)
 cfg.set_value("wild","food",wild_food)
 cfg.set_value("wild","house",wild_house_level)
 cfg.set_value("wild","chickens",wild_chickens)
 cfg.set_value("wild","cows",wild_cows)
 cfg.set_value("wild","crop_stage",wild_crop_stage)
 cfg.set_value("wild","day",wild_day)
 cfg.set_value("wild","weather",wild_weather)
 cfg.set_value("wild","hunger",wild_hunger)
 cfg.set_value("wild","health",wild_health)
 cfg.set_value("wild","meat",wild_meat)
 cfg.set_value("wild","hide",wild_hide)
 cfg.set_value("wild","pickaxe",wild_pickaxe)
 cfg.set_value("wild","ore",wild_ore)
 if mode in ["adventure","snake","breaker","football","moto","chess","pet","wild"]:
  resume_snapshot={"mode":mode,"score":score}
  if mode=="adventure":
   resume_snapshot.merge({"level":adventure_level,"player":player,"vel":vel,"lives":adventure_lives,"checkpoint":adventure_checkpoint,"platforms":platforms,"coins":coins,"diamonds":diamonds,"bamboo":bamboo,"enemies":adventure_enemies,"zone":adventure_zone,"water_time":water_time,"double_jump_used":adventure_double_jump_used,"invulnerable":adventure_invulnerable,"ultimate_cooldown":ultimate_cooldown,"attack_cooldown":attack_cooldown},true)
  elif mode=="snake":
   resume_snapshot.merge({"snake":snake,"dir":dir,"food":food,"tick":tick},true)
  elif mode=="breaker":
   resume_snapshot.merge({"ball":ball,"ballv":ballv,"paddle":paddle,"bricks":bricks},true)
  elif mode=="football":
   resume_snapshot.merge({"football_player":football_player,"football_enemy":football_enemy,"football_ball":football_ball,"football_ballv":football_ballv,"football_score":football_score,"football_time":football_time},true)
  elif mode=="moto":
   resume_snapshot.merge({"race_x":race_x,"race_speed":race_speed,"race_distance":race_distance,"race_lap":race_lap,"race_rivals":race_rivals,"race_spawn":race_spawn},true)
  elif mode=="chess":
   resume_snapshot.merge({"chess_board":chess_board,"chess_turn":chess_turn,"chess_difficulty":chess_difficulty,"chess_status":chess_status,"chess_game_over":chess_game_over},true)
  elif mode=="wild":
   resume_snapshot.merge({"wild_player":wild_player,"wild_wood":wild_wood,"wild_stone":wild_stone,"wild_fish":wild_fish,"wild_seeds":wild_seeds,"wild_food":wild_food,"wild_house_level":wild_house_level,"wild_chickens":wild_chickens,"wild_cows":wild_cows,"wild_crop_stage":wild_crop_stage,"wild_day":wild_day,"wild_weather":wild_weather,"wild_hunger":wild_hunger,"wild_health":wild_health,"wild_meat":wild_meat,"wild_hide":wild_hide,"wild_pickaxe":wild_pickaxe,"wild_ore":wild_ore,"wild_in_cave":wild_in_cave},true)
  elif mode=="pet":
   resume_snapshot.merge({"pet_hatched":pet_hatched,"pet_name":pet_name,"pet_hunger":pet_hunger,"pet_happiness":pet_happiness,"pet_energy":pet_energy,"pet_clean":pet_clean,"pet_age":pet_age},true)
  elif mode=="moto":
   resume_snapshot.merge({"race_x":race_x,"race_speed":race_speed,"race_distance":race_distance,"race_lap":race_lap,"race_rivals":race_rivals,"race_spawn":race_spawn},true)
 cfg.set_value("progress","resume_snapshot",resume_snapshot)
 cfg.save("user://tata_retro_save.cfg")

func _shop_catalog():
 if shop_category==0:
  return [
   {"id":"skin_crimson","name":"NINJA MERAH","price":150,"currency":"KOIN","desc":"Kostum merah menyala"},
   {"id":"skin_shadow","name":"SHADOW NINJA","price":6,"currency":"DIAMOND","desc":"Hitam gelap dan ungu"},
   {"id":"skin_gold","name":"GOLDEN NINJA","price":10,"currency":"DIAMOND","desc":"Armor emas eksklusif"}
  ]
 if shop_category==1:
  return [
   {"id":"heart","name":"HATI TAMBAHAN","price":80,"currency":"KOIN","desc":"+1 nyawa, permanen"},
   {"id":"speed","name":"LARI CEPAT","price":120,"currency":"KOIN","desc":"Kecepatan lari +14%"},
   {"id":"double_jump","name":"DOUBLE JUMP","price":5,"currency":"DIAMOND","desc":"Lompat dua kali"},
   {"id":"blue_katana","name":"KATANA BIRU","price":8,"currency":"DIAMOND","desc":"Katana energi cyan"}
  ]
 if shop_category==2:
  return [
   {"id":"aura_blue","name":"AURA BIRU","price":120,"currency":"KOIN","desc":"Energi biru di sekitar ninja"},
   {"id":"aura_purple","name":"AURA UNGU","price":5,"currency":"DIAMOND","desc":"Aura bayangan misterius"},
   {"id":"trail_lightning","name":"JEJAK PETIR","price":7,"currency":"DIAMOND","desc":"Efek petir saat tebasan"}
  ]
 if shop_category==3:
  return [
   {"id":"victory_pose","name":"POSE JUARA","price":180,"currency":"KOIN","desc":"Gaya kemenangan ninja"},
   {"id":"victory_spin","name":"PUTARAN KATANA","price":8,"currency":"DIAMOND","desc":"Selebrasi berputar"},
   {"id":"slash_wave","name":"TEBASAN GELOMBANG","price":6,"currency":"DIAMOND","desc":"Animasi tebasan khusus"}
  ]
 if shop_category==4:
  return [
   {"id":"snake_slow","name":"SNAKE SANTAI","price":180,"currency":"POIN","desc":"Ular bergerak lebih mudah dikendalikan"},
   {"id":"breaker_wide","name":"PADDLE LEBAR","price":220,"currency":"POIN","desc":"Paddle lebih lebar di Brick Breaker"},
   {"id":"football_power","name":"TENDANGAN KUAT","price":250,"currency":"POIN","desc":"Tendangan bola 25% lebih kuat"}
  ]
 return [
  {"id":"smack_power","name":"SARUNG TANGAN PRO","price":300,"currency":"POIN","desc":"Damage pukulan dan bantingan +20%"},
  {"id":"smack_speed","name":"SEPATU PEGAS","price":250,"currency":"POIN","desc":"Kecepatan gerak pegulat +15%"},
  {"id":"smack_guard","name":"PELATIH DEFENSE","price":350,"currency":"POIN","desc":"Durasi blokir lebih lama, damage makin kecil"}
 ]

func _cosmetic_owned(item_id:String)->bool:
 if owned_items.has(item_id): return owned_items[item_id]
 return owned_cosmetics.get(item_id,false)

func _cosmetic_equipped(item_id:String)->bool:
 if item_id.begins_with("skin_"): return equipped_cosmetics["skin"]==item_id
 if item_id.begins_with("aura_"): return equipped_cosmetics["aura"]==item_id
 if item_id=="trail_lightning": return equipped_cosmetics["trail"]==item_id
 if item_id.begins_with("victory_"): return equipped_cosmetics["victory"]==item_id
 if item_id=="slash_wave": return equipped_cosmetics["slash"]==item_id
 return false

func _draw_shop():
 draw_rect(Rect2(0,0,W,H),Color("#081426"))
 draw_rect(Rect2(30,24,900,490),Color("#172b45"),true,18)
 _txt("TATA ITEM SHOP",55,65,30,Color("#ffe66d"))
 _txt("KOIN:%d  DIAMOND:%d  POIN:%d"%[coins_wallet,diamonds_wallet,points_wallet],520,62,16,Color("#9fe7ff"))
 var categories=["SKIN","ATRIBUT","EFEK","ANIMASI","GAME LAIN","SMACKDOWN"]
 for i in range(6):
  var tab=Rect2(55+i*145,83,138,38)
  draw_rect(tab,Color("#39718b") if shop_category==i else Color("#203750"),true,7)
  _txt(categories[i],tab.position.x+7,108,11,Color("#ffe66d") if shop_category==i else Color("#d5e4f4"))
 _txt("PREVIEW KARAKTER",70,198,14,Color("#ffe66d"))
 if shop_category==5:
  _draw_smack_shop_preview(Vector2(150,290))
  _txt("DEMO GERAKAN PEGULAT",68,390,10,Color("#9fe7ff"))
 else:
  _draw_shop_character(Vector2(154,285))
  _txt("Tampilan item terpasang",68,375,12,Color("#c4d8ee"))
  _txt("Pilih item di sebelah kanan.",68,394,10,Color("#9fb9d2"))
 draw_rect(Rect2(55,425,160,48),Color("#8c4660"),true,8)
 _txt("KEMBALI",87,456,18,Color.WHITE)
 var items=_shop_catalog()
 for i in range(items.size()):
  var item=items[i]
  var r=Rect2(270+i*160,170,150,230)
  draw_rect(r,Color("#294966") if _cosmetic_equipped(item.id) else Color("#243f60"),true,12)
  draw_rect(Rect2(r.position.x+12,r.position.y+12,126,84),Color("#10243b"),true,8)
  var cx=r.position.x+75
  var cy=r.position.y+54
  if shop_category==5:
   _draw_smack_shop_item_icon(item.id,Vector2(cx,cy))
  elif item.id.begins_with("skin_"):
   var suit=Color("#b83249") if item.id=="skin_crimson" else (Color("#4c397e") if item.id=="skin_shadow" else Color("#c59a36"))
   draw_rect(Rect2(cx-17,cy-13,34,39),suit,true,4)
   draw_rect(Rect2(cx-14,cy-35,28,24),Color("#10131f"),true,4)
   draw_rect(Rect2(cx-10,cy-23,20,4),Color("#8be9fd"))
  elif item.id=="heart":
   draw_circle(Vector2(cx-9,cy-3),13,Color("#ff647c"))
   draw_circle(Vector2(cx+9,cy-3),13,Color("#ff647c"))
   draw_colored_polygon(PackedVector2Array([Vector2(cx-21,cy),Vector2(cx+21,cy),Vector2(cx,cy+28)]),Color("#ff647c"))
  elif item.id=="speed":
   for j in range(3): draw_line(Vector2(cx-34,cy+17-j*14),Vector2(cx+31,cy-15-j*14),Color("#9fe7ff"),5)
  elif item.id=="double_jump":
   draw_line(Vector2(cx,cy+28),Vector2(cx,cy-25),Color("#73d9ff"),7)
   draw_line(Vector2(cx,cy-25),Vector2(cx-15,cy-8),Color("#73d9ff"),5)
   draw_line(Vector2(cx,cy-25),Vector2(cx+15,cy-8),Color("#73d9ff"),5)
  elif item.id=="blue_katana":
   draw_line(Vector2(cx-30,cy+25),Vector2(cx+30,cy-25),Color("#54dfff"),7)
  elif item.id.begins_with("aura_"):
   var aura_color=Color("#4bdcff") if item.id=="aura_blue" else Color("#bb80ff")
   draw_circle(Vector2(cx,cy),29,Color(aura_color.r,aura_color.g,aura_color.b,0.22))
   draw_arc(Vector2(cx,cy),27,0,TAU,32,aura_color,4)
   draw_circle(Vector2(cx,cy),10,Color("#dcecff"))
  elif item.id=="trail_lightning":
   draw_line(Vector2(cx-22,cy+22),Vector2(cx-3,cy-5),Color("#ffe66d"),5)
   draw_line(Vector2(cx-3,cy-5),Vector2(cx+8,cy+5),Color("#ffe66d"),5)
   draw_line(Vector2(cx+8,cy+5),Vector2(cx+24,cy-26),Color("#ffe66d"),5)
  else:
   draw_circle(Vector2(cx,cy),26,Color("#54dfff"))
   draw_arc(Vector2(cx,cy),34,0,TAU,32,Color("#ffe66d"),3)
   draw_line(Vector2(cx-20,cy+20),Vector2(cx+20,cy-20),Color("#ffffff"),3)
  _txt(item.name,r.position.x+8,r.position.y+122,11,Color.WHITE)
  _txt(item.desc,r.position.x+8,r.position.y+145,9,Color("#b9cee2"))
  var owned=_cosmetic_owned(item.id)
  var status="DIPAKAI" if _cosmetic_equipped(item.id) else ("PASANG" if owned else "%d %s"%[item.price,item.currency])
  _txt(status,r.position.x+8,r.position.y+180,11,Color("#a8f0b4") if owned else Color("#ffe28a"))
  draw_rect(Rect2(r.position.x+8,r.position.y+192,134,27),Color("#356c83"),true,6)
  _txt("PILIH" if owned else "BELI",r.position.x+57,r.position.y+211,12,Color.WHITE)
 _txt("Preview mengikuti kosmetik yang sedang dipakai.",270,455,12,Color("#9fb9d2"))

func _draw_smack_shop_preview(center:Vector2):
 var t=animation_time
 var pulse=0.5+0.5*sin(t*3.2)
 draw_rect(Rect2(48,168,204,238),Color("#0c1c31"),true,10)
 for lx in [76.0,150.0,224.0]:
  draw_circle(Vector2(lx,180),5.0+2.0*pulse,Color(1.0,0.83,0.48,0.55))
  draw_line(Vector2(lx,184),Vector2(150,255),Color(0.45,0.78,1.0,0.08),8.0)
 draw_rect(Rect2(61,290,178,92),Color("#27374e"),true,5)
 draw_rect(Rect2(61,290,178,7),Color("#e7eaf2"))
 draw_rect(Rect2(61,375,178,7),Color("#e7eaf2"))
 for rope_y in [311.0,338.0,365.0]:
  draw_line(Vector2(61,rope_y),Vector2(239,rope_y),Color("#d94c67"),2.5)
 var bob_a=sin(t*4.2)*3.0
 var bob_b=sin(t*4.2+1.1)*3.0
 var swing_a=sin(t*4.2)*0.28
 var swing_b=sin(t*4.2+1.1)*0.28
 _draw_smack_shop_fighter(Vector2(116,294+bob_a),Color("#167fc0"),swing_a,true)
 _draw_smack_shop_fighter(Vector2(184,294+bob_b),Color("#b93250"),swing_b,false)
 draw_circle(Vector2(150,265),24.0+5.0*pulse,Color(0.35,0.82,1.0,0.07+0.05*pulse))
 draw_arc(Vector2(150,265),25.0+5.0*pulse,0.0,TAU,32,Color(0.5,0.85,1.0,0.28),2.0)
 _txt("VS",139,270,18,Color("#ffe28a"))

func _draw_smack_shop_fighter(pos:Vector2,suit:Color,swing:float,is_left:bool):
 var dir=1.0 if is_left else -1.0
 var dark=Color("#101522")
 var skin=Color("#d5a17e")
 var arm_a=pos+Vector2(dir*9,-24)
 var arm_b=arm_a+Vector2(dir*(15.0+sin(swing)*7.0),-8.0+cos(swing)*7.0)
 var rear_a=pos+Vector2(-dir*9,-24)
 var rear_b=rear_a+Vector2(-dir*12,7.0-sin(swing)*5.0)
 draw_line(pos+Vector2(-7,4),pos+Vector2(-10,24),dark,8.0)
 draw_line(pos+Vector2(7,4),pos+Vector2(10,24),dark,8.0)
 draw_line(pos+Vector2(-10,24),pos+Vector2(-16,27),dark,7.0)
 draw_line(pos+Vector2(10,24),pos+Vector2(16,27),dark,7.0)
 draw_rect(Rect2(pos.x-12,pos.y-39,24,43),suit,true,5)
 draw_circle(pos+Vector2(0,-51),12.0,skin)
 draw_rect(Rect2(pos.x-13,pos.y-58,26,10),dark,true,4)
 draw_rect(Rect2(pos.x-10,pos.y-49,20,5),dark,true,2)
 draw_rect(Rect2(pos.x-9,pos.y-52,18,3),Color("#e8f5ff"))
 draw_line(arm_a,arm_b,dark,8.0)
 draw_line(arm_b,arm_b+Vector2(dir*5,-2),suit,9.0)
 draw_circle(arm_b+Vector2(dir*5,-2),5.0,skin)
 draw_line(rear_a,rear_b,dark,7.0)
 draw_circle(rear_b,4.5,skin)
 draw_polygon(PackedVector2Array([pos+Vector2(-9,-40),pos+Vector2(2,-45),pos+Vector2(22,-35),pos+Vector2(8,-32)]),PackedColorArray([Color("#38cfff") if is_left else Color("#ff7189")]))

func _draw_smack_shop_item_icon(item_id:String,center:Vector2):
 var t=animation_time
 var glow=0.45+0.35*(0.5+0.5*sin(t*4.0))
 if item_id=="smack_power":
  draw_circle(center,31.0,Color(1.0,0.55,0.2,0.08+glow*0.16))
  draw_line(center+Vector2(-23,12),center+Vector2(-8,-7),Color("#d5a17e"),12.0)
  draw_line(center+Vector2(-8,-7),center+Vector2(12,-14),Color("#d5a17e"),14.0)
  draw_rect(Rect2(center.x+2,center.y-23,24,19),Color("#263c62"),true,5)
  draw_rect(Rect2(center.x+4,center.y-18,20,5),Color("#f2c64d"),true,2)
  for i in range(3):
   draw_line(center+Vector2(18+i*4,-24),center+Vector2(27+i*4,-32),Color(1.0,0.83,0.45,glow),2.0)
 elif item_id=="smack_speed":
  var lift=sin(t*5.0)*3.0
  draw_polygon(PackedVector2Array([center+Vector2(-26,12+lift),center+Vector2(2,-13+lift),center+Vector2(25,-9+lift),center+Vector2(16,8+lift),center+Vector2(-8,19+lift)]),PackedColorArray([Color("#4aa6df")]))
  draw_line(center+Vector2(-25,19),center+Vector2(19,19),Color("#ffe28a"),4.0)
  for i in range(3):
   draw_line(center+Vector2(-34,-17+i*12),center+Vector2(-18,-17+i*12),Color(0.5,0.85,1.0,glow),2.5)
 else:
  var shield=PackedVector2Array([center+Vector2(0,-32),center+Vector2(27,-20),center+Vector2(22,13),center+Vector2(0,31),center+Vector2(-22,13),center+Vector2(-27,-20)])
  draw_colored_polygon(shield,Color(0.25,0.75,0.85,0.2+glow*0.25))
  draw_polyline(PackedVector2Array([shield[0],shield[1],shield[2],shield[3],shield[4],shield[5],shield[0]]),Color("#8be9ff"),3.0,true)
  draw_line(center+Vector2(-12,0),center+Vector2(-3,10),Color("#ffffff"),4.0)
  draw_line(center+Vector2(-3,10),center+Vector2(14,-12),Color("#ffffff"),4.0)

func _draw_shop_character(center:Vector2):
 var x=center.x
 var y=center.y
 var suit=Color("#183b66")
 if equipped_cosmetics["skin"]=="skin_crimson": suit=Color("#8f2942")
 elif equipped_cosmetics["skin"]=="skin_shadow": suit=Color("#3a315d")
 elif equipped_cosmetics["skin"]=="skin_gold": suit=Color("#92702e")
 if equipped_cosmetics["aura"]!="none":
  var aura=Color("#4bdcff") if equipped_cosmetics["aura"]=="aura_blue" else Color("#bb80ff")
  var pulse=1.0+sin(animation_time*2.5)*0.06
  draw_circle(Vector2(x,y-28),43*pulse,Color(aura.r,aura.g,aura.b,0.10))
  draw_arc(Vector2(x,y-28),43*pulse,0,TAU,40,aura,3)
 # Siluet ninja: kaki, badan, kepala, rambut dan syal.
 draw_rect(Rect2(x-13,y+22,10,22),Color("#10131f"))
 draw_rect(Rect2(x+3,y+22,10,22),Color("#10131f"))
 draw_rect(Rect2(x-17,y+40,15,6),Color("#080b14"))
 draw_rect(Rect2(x+2,y+40,15,6),Color("#080b14"))
 draw_rect(Rect2(x-15,y-12,30,37),suit,true,3)
 draw_rect(Rect2(x-19,y-8,7,25),Color("#10131f"))
 draw_rect(Rect2(x+12,y-8,7,25),Color("#10131f"))
 draw_rect(Rect2(x-12,y-43,24,27),Color("#10131f"),true,3)
 draw_rect(Rect2(x-15,y-49,30,9),Color("#080b14"))
 draw_polygon(PackedVector2Array([Vector2(x-13,y-43),Vector2(x-22,y-57),Vector2(x-5,y-49),Vector2(x+1,y-61),Vector2(x+6,y-49),Vector2(x+19,y-56),Vector2(x+14,y-40)]),PackedColorArray([Color("#080b14")]))
 draw_rect(Rect2(x-10,y-34,20,5),Color("#8be9fd"))
 draw_rect(Rect2(x-9,y-25,18,5),Color("#080b14"))
 draw_polygon(PackedVector2Array([Vector2(x-9,y-15),Vector2(x-16,y-10),Vector2(x+2,y-4),Vector2(x+34,y-15),Vector2(x+5,y-1)]),PackedColorArray([Color("#27c7ff")]))
 # Katana preview dan kilau bilah.
 var blade=Color("#54dfff") if owned_items["blue_katana"] else Color("#dcecff")
 draw_line(Vector2(x+17,y+1),Vector2(x+48,y-43),blade,4)
 draw_line(Vector2(x+11,y+5),Vector2(x+23,y-5),Color("#d6a34a"),4)
 if equipped_cosmetics["slash"]=="slash_wave":
  draw_arc(Vector2(x+20,y-23),48,deg_to_rad(-70),deg_to_rad(55),24,Color("#ffe66d"),3)
 if equipped_cosmetics["trail"]=="trail_lightning":
  draw_line(Vector2(x+38,y-25),Vector2(x+48,y-37),Color("#ffe66d"),2)
  draw_line(Vector2(x+48,y-37),Vector2(x+54,y-28),Color("#ffe66d"),2)

func _shop_click(p:Vector2):
 if p.y>415 and p.x<235:
  mode=shop_return_mode
  return
 if p.y>=80 and p.y<=125:
  shop_category=clampi(int((p.x-55.0)/145.0),0,5)
  return
 if p.y<160: return
 var index=int((p.x-270.0)/160.0)
 var items=_shop_catalog()
 if index<0 or index>=items.size() or p.x<270 or p.x>270+items.size()*160: return
 var item=items[index]
 var item_id=item.id
 var legacy=owned_items.has(item_id)
 var is_owned=_cosmetic_owned(item_id)
 if is_owned:
  if item_id.begins_with("skin_"): equipped_cosmetics["skin"]=item_id
  elif item_id.begins_with("aura_"): equipped_cosmetics["aura"]=item_id
  elif item_id=="trail_lightning": equipped_cosmetics["trail"]=item_id
  elif item_id.begins_with("victory_"): equipped_cosmetics["victory"]=item_id
  elif item_id=="slash_wave": equipped_cosmetics["slash"]=item_id
  _save_game()
  return
 var can_pay=coins_wallet>=item.price if item.currency=="KOIN" else (diamonds_wallet>=item.price if item.currency=="DIAMOND" else points_wallet>=item.price)
 if not can_pay: return
 if item.currency=="KOIN": coins_wallet-=item.price
 elif item.currency=="DIAMOND": diamonds_wallet-=item.price
 else: points_wallet-=item.price
 if legacy:
  owned_items[item_id]=true
  if item_id=="heart": adventure_lives=mini(6,adventure_lives+1)
 else:
  owned_cosmetics[item_id]=true
  if item_id.begins_with("skin_"): equipped_cosmetics["skin"]=item_id
  elif item_id.begins_with("aura_"): equipped_cosmetics["aura"]=item_id
  elif item_id=="trail_lightning": equipped_cosmetics["trail"]=item_id
  elif item_id.begins_with("victory_"): equipped_cosmetics["victory"]=item_id
  elif item_id=="slash_wave": equipped_cosmetics["slash"]=item_id
 _save_game()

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
 if tick<(0.19 if owned_items.get("snake_slow",false) else 0.14): return
 tick=0
 var head=snake[0]+dir
 # Tepi arena saling terhubung: keluar kanan muncul di kiri,
 # keluar atas muncul di bawah, dan sebaliknya.
 head.x=wrapi(head.x,0,30)
 head.y=wrapi(head.y,0,16)
 # Menabrak tubuh sendiri tetap mengakhiri permainan.
 if head in snake:
  mode="over"
  resume_snapshot={}
  _save_game()
  return
 snake.push_front(head)
 if head==food:
  score+=10
  points_wallet+=10
  _save_game()
  # Jangan letakkan makanan tepat di tubuh ular.
  food=Vector2i(randi_range(0,29),randi_range(0,15))
  while food in snake:
   food=Vector2i(randi_range(0,29),randi_range(0,15))
 else: snake.pop_back()

func _breaker(dt):
 var axis=analog_axis if joystick_touch!=-1 else Input.get_axis("ui_left","ui_right")
 if left: axis=-1
 if right: axis=1
 paddle=clamp(paddle+axis*430*dt,65,895)
 ball+=ballv*dt
 if ball.x<12 or ball.x>948: ballv.x*=-1
 if ball.y<65: ballv.y=abs(ballv.y)
 if ball.y>450 and ball.y<485 and abs(ball.x-paddle)<(94 if owned_items.get("breaker_wide",false) else 78): ballv.y=-abs(ballv.y)
 for i in range(bricks.size()-1,-1,-1):
  if bricks[i].has_point(ball):
   bricks.remove_at(i)
   ballv.y*=-1
   score+=5
   points_wallet+=5
   _save_game()
   break
 if ball.y>550 or bricks.is_empty():
  mode="over"
  resume_snapshot={}
  _save_game()

func _reset_bricks():
 bricks.clear()
 for row in range(3):
  for col in range(10): bricks.append(Rect2(62+col*85,90+row*35,72,22))

func _draw():
 draw_rect(Rect2(0,0,W,H),Color("#10172b"))
 if mode=="menu": _menu()
 elif mode=="game_select": _draw_game_select()
 elif mode=="adventure": _draw_adventure()
 elif mode=="snake": _draw_snake()
 elif mode=="breaker": _draw_breaker()
 elif mode=="football": _draw_football()
 elif mode=="smackdown": _draw_smackdown()
 elif mode=="smack_character_select": _draw_smack_character_select()
 elif mode=="smack_finish": _draw_smack_finish()
 elif mode=="tetris_setup": _draw_tetris_setup()
 elif mode=="tetris": _draw_tetris()
 elif mode=="moto" or mode=="race_finish":
  if mode=="moto": _draw_race()
  else: _draw_race_finish()
 elif mode=="chess_select": _draw_chess_select()
 elif mode=="chess": _draw_chess()
 elif mode=="pet": _draw_pet()
 elif mode=="wild": _draw_wild()
 elif mode=="metal_slug": _draw_commando()
 elif mode=="tata_city": _draw_city()
 elif mode=="cards": _draw_cards_menu()
 elif mode=="blackjack": _draw_blackjack()
 elif mode=="high_card": _draw_high_card()
 elif mode=="solitaire": _draw_solitaire()
 elif mode=="poker": _draw_poker()
 elif mode=="baccarat": _draw_baccarat()
 elif mode=="crazy_eights": _draw_crazy_eights()
 elif mode=="capsa": _draw_capsa()
 elif mode=="poker": _draw_poker()
 elif mode=="baccarat": _draw_baccarat()
 elif mode=="shop": _draw_shop()
 elif mode=="win":
  _txt("TATA RETRO - TAMAT!",300,205,38,Color("#ffe66d"))
  _txt("30 LEVEL SELESAI!",360,260,26,Color.WHITE)
  if equipped_cosmetics["victory"]=="victory_spin":
   draw_arc(Vector2(480,300),76,animation_time,animation_time+TAU*0.85,48,Color("#54dfff"),5.0)
  elif equipped_cosmetics["victory"]=="victory_pose":
   _txt("★ NINJA JUARA ★",365,345,24,Color("#ffe66d"))
  _txt("Koin: %d   Diamond: %d"%[coins_wallet,diamonds_wallet],330,310,22,Color("#8be9fd"))
  _txt("SCORE: %d"%score,400,310,26,Color("#8be9fd"))
  _draw_end_buttons("LEVEL SELESAI","Skor: %d"%score)
 else:
  _draw_end_buttons("GAME OVER","Skor: %d"%score)

 if mode in ["adventure","snake","breaker","football","moto","chess","pet","wild","metal_slug","tata_city"]:
  _draw_game_exit_button()
 if game_paused:
  _draw_pause_overlay()
 if exit_confirm_visible:
  _draw_exit_confirm()

func _draw_end_buttons(heading:String,detail:String):
 draw_rect(Rect2(220,135,520,330),Color("#172b45"),true,20)
 draw_rect(Rect2(228,143,504,314),Color("#42617e"),false,3,true)
 _txt(heading,350,205,34,Color("#ffe28a") if heading!="GAME OVER" else Color("#ff777d"))
 _txt(detail,390,255,22,Color.WHITE)
 draw_rect(Rect2(270,335,190,65),Color("#287b63"),true,11)
 _txt("MAIN LAGI",315,375,22,Color.WHITE)
 draw_rect(Rect2(500,335,190,65),Color("#416887"),true,11)
 _txt("KE LOBBY",545,375,22,Color.WHITE)

func _end_screen_click(p:Vector2):
 if mode=="race_finish":
  if p.y>=340 and p.y<=420 and p.x>=260 and p.x<=470: _start("moto")
  elif p.y>=340 and p.y<=420 and p.x>=490 and p.x<=710:
   mode="menu"
   game_paused=false
   resume_snapshot={}
   _save_game()
  return
 if p.y>=325 and p.y<=410 and p.x>=260 and p.x<=470:
  if last_played_mode=="chess":
   _start_chess()
  elif last_played_mode=="tetris":
   _start_tetris()
  else:
   _start(last_played_mode)
 elif p.y>=325 and p.y<=410 and p.x>=490 and p.x<=710:
  mode="menu"
  game_paused=false
  resume_snapshot={}
  _save_game()

func _draw_game_exit_button():
 draw_rect(Rect2(20,52,104,34),Color("#263f5d"),true,7)
 draw_rect(Rect2(23,55,98,28),Color("#416887"),false,2,true)
 _txt("KELUAR",40,75,14,Color.WHITE)

func _draw_pause_overlay():
 draw_rect(Rect2(0,0,W,H),Color(0.015,0.035,0.075,0.78))
 draw_rect(Rect2(275,145,410,260),Color("#172b45"),true,18)
 draw_rect(Rect2(282,152,396,246),Color("#31516f"),false,3,true)
 _txt("PERMAINAN DIJEDA",355,195,27,Color("#ffe66d"))
 _txt("Skor, koin, dan progres akan disimpan.",320,224,15,Color("#d5e4f4"))
 draw_rect(Rect2(330,250,300,55),Color("#287b63"),true,10)
 _txt("LANJUTKAN",410,285,20,Color.WHITE)
 draw_rect(Rect2(330,320,300,55),Color("#8b4654"),true,10)
 _txt("SIMPAN & KE MENU",365,355,18,Color.WHITE)

func _draw_exit_confirm():
 draw_rect(Rect2(0,0,W,H),Color(0.005,0.012,0.025,0.72))
 draw_rect(Rect2(285,165,390,210),Color("#1b2d48"),true,18)
 draw_rect(Rect2(292,172,376,196),Color("#55718e"),false,2,true)
 _txt("KELUAR DARI APLIKASI?",330,215,23,Color("#ffe66d"))
 _txt("Progres permainan akan disimpan.",337,247,15,Color("#d5e4f4"))
 draw_rect(Rect2(320,285,145,55),Color("#287b63"),true,10)
 _txt("YA, KELUAR",337,319,17,Color.WHITE)
 draw_rect(Rect2(495,285,145,55),Color("#416887"),true,10)
 _txt("TIDAK",539,319,17,Color.WHITE)

func _exit_confirm_click(p):
 if p.x>=310 and p.x<=475 and p.y>=275 and p.y<=350:
  _save_game()
  get_tree().quit()
 elif p.x>=485 and p.x<=655 and p.y>=275 and p.y<=350:
  exit_confirm_visible=false
  queue_redraw()

func _pause_menu_click(p):
 if exit_confirm_visible:
  _exit_confirm_click(p)
 elif p.x>=310 and p.x<=650 and p.y>=235 and p.y<=305:
  _save_game()
  game_paused=false
 elif p.x>=310 and p.x<=650 and p.y>=315 and p.y<=385:
  _save_game()
  game_paused=false
  mode="menu"

func _handle_back_request():
 if exit_confirm_visible:
  exit_confirm_visible=false
  queue_redraw()
  return
 if mode in ["adventure","snake","breaker","football","moto","chess","pet","wild","smackdown","tetris","metal_slug","tata_city"]:
  if not game_paused:
   game_paused=true
   _save_game()
  exit_confirm_visible=true
 elif mode=="game_select":
  mode="menu"
 elif mode=="tetris_setup":
  mode="game_select"
 elif mode=="chess_select":
  mode="game_select"
 elif mode=="cards":
  mode="game_select"
 elif mode in ["blackjack","high_card","solitaire","poker","baccarat"]:
  mode="cards"
 elif mode=="metal_slug":
  if not game_paused:
   game_paused=true
   _save_game()
 elif mode=="shop":
  mode=shop_return_mode
 else:
  exit_confirm_visible=true
 queue_redraw()

func _notification(what):
 if what==NOTIFICATION_WM_GO_BACK_REQUEST:
  _handle_back_request()
 elif what==NOTIFICATION_APPLICATION_PAUSED:
  if mode in ["adventure","snake","breaker","football","moto","chess","pet","wild","smackdown","tetris"]: _save_game()

func _txt(s,x,y,size=22,color=Color.WHITE):
 draw_string(ThemeDB.fallback_font,Vector2(x,y),s,HORIZONTAL_ALIGNMENT_LEFT,-1,size,color)

func _menu():
 draw_rect(Rect2(0,0,W,H),Color("#080d1c"))
 draw_rect(Rect2(0,0,W,8),Color("#35c8e8"))
 draw_rect(Rect2(18,18,924,504),Color("#17243b"),true,24)
 draw_rect(Rect2(25,25,910,490),Color("#101a2d"),true,20)
 draw_circle(Vector2(70,67),19,Color("#43d9f5"))
 draw_rect(Rect2(63,60,14,14),Color("#10243b"),true,3)
 _txt("TATA RETRO",102,69,30,Color("#f4f8ff"))
 _txt("ARCADE COLLECTION  •  OFFLINE",104,94,12,Color("#75cce5"))
 draw_rect(Rect2(805,43,110,42),Color("#356c83"),true,9)
 _txt("SHOP",837,70,17,Color("#ffe66d"))
 draw_line(Vector2(48,111),Vector2(912,111),Color("#3b5875"),2)
 _txt("PILIH PERMAINAN",55,139,17,Color("#ffe28a"))
 _txt("%02d / 13"%[menu_selected_game+1],840,139,13,Color("#8ba8c4"))
 var left_index=(menu_selected_game+12)%13
 var right_index=(menu_selected_game+1)%13
 _draw_game_card(left_index,Rect2(55,205,220,158),false)
 _draw_game_card(menu_selected_game,Rect2(300,165,360,238),true)
 _draw_game_card(right_index,Rect2(685,205,220,158),false)
 draw_circle(Vector2(35,284),17,Color("#29445f"))
 _txt("‹",27,293,28,Color("#e8f4ff"))
 draw_circle(Vector2(925,284),17,Color("#29445f"))
 _txt("›",917,293,28,Color("#e8f4ff"))
 _txt("GESER KE SAMPING UNTUK PILIH GAME",310,427,14,Color("#9fc6df"))
 draw_line(Vector2(48,445),Vector2(912,445),Color("#3b5875"),2)
 if not resume_snapshot.is_empty():
  draw_rect(Rect2(55,458,150,38),Color("#287b63"),true,8)
  _txt("LANJUTKAN",78,483,14,Color.WHITE)
 else:
  _txt("KETUK KARTU TENGAH UNTUK PILIH GAME",55,483,12,Color("#dce8f5"))
 _txt("KOIN %d   DIAMOND %d   POIN %d"%[coins_wallet,diamonds_wallet,points_wallet],600,483,13,Color("#9ed8bd"))

func _draw_game_card(index:int,rect:Rect2,selected:bool):
 var labels=["ADVENTURE","SNAKE","BREAKER","FOOTBALL","MOTO RACE","CHESS","DIGIMON PET","CARD GAMES","WILD SURVIVAL","SMACKDOWN","TETRIS","METAL COMMANDO","GTA • TATA CITY"]
 var x=rect.position.x
 var y=rect.position.y
 var w=rect.size.x
 var h=rect.size.y
 var radius=15 if selected else 11
 draw_rect(Rect2(x+4,y+7,w,h),Color("#050914"),true,radius)
 draw_rect(rect,Color("#263b59"),true,radius)
 var source=Rect2((index%3)*320,int(index/3)*200,320,200)
 if index<6:
  draw_texture_rect_region(GAME_CARD_ATLAS,Rect2(x+4,y+4,w-8,h-8),source,Color.WHITE,false,true)
 elif index==6:
  draw_rect(Rect2(x+4,y+4,w-8,h-8),Color("#6bc9c4"),true,8)
  draw_circle(Vector2(x+w*0.5,y+h*0.47),minf(w,h)*0.19,Color("#66a7e8"))
  draw_colored_polygon(PackedVector2Array([Vector2(x+w*0.34,y+h*0.39),Vector2(x+w*0.30,y+h*0.22),Vector2(x+w*0.44,y+h*0.34),Vector2(x+w*0.57,y+h*0.34),Vector2(x+w*0.70,y+h*0.22),Vector2(x+w*0.66,y+h*0.41)]),Color("#4385c8"))
  draw_circle(Vector2(x+w*0.44,y+h*0.46),4,Color.WHITE)
  draw_circle(Vector2(x+w*0.56,y+h*0.46),4,Color.WHITE)
 elif index==12:
  draw_rect(Rect2(x+4,y+4,w-8,h-8),Color("#203c35"),true,8)
  draw_rect(Rect2(x+w*0.08,y+h*0.12,w*0.84,h*0.76),Color("#354b4a"),true,5)
  draw_rect(Rect2(x+w*0.08,y+h*0.40,w*0.84,h*0.22),Color("#252b36"),true,3)
  for k in range(5):
   draw_rect(Rect2(x+w*0.12+k*w*0.16,y+h*0.18,w*0.10,h*0.16),Color("#71836f"),true,3)
   draw_rect(Rect2(x+w*0.12+k*w*0.16,y+h*0.67,w*0.10,h*0.12),Color("#71836f"),true,3)
  draw_rect(Rect2(x+w*0.43,y+h*0.44,w*0.16,h*0.12),Color("#d94c50"),true,4)
  draw_circle(Vector2(x+w*0.5,y+h*0.50),w*0.035,Color("#ffe28a"))
  _txt("OPEN WORLD",x+w*0.24,y+h*0.88,14,Color("#ffe28a"))
 elif index==11:
  draw_rect(Rect2(x+4,y+4,w-8,h-8),Color("#473c2e"),true,8)
  for k in range(5):
   var bx=x+w*0.12+k*w*0.17
   draw_rect(Rect2(bx,y+h*0.25,13,h*0.45),Color("#35483b"),true,3)
  draw_circle(Vector2(x+w*0.50,y+h*0.40),w*0.12,Color("#e0b68b"))
  draw_rect(Rect2(x+w*0.43,y+h*0.48,w*0.14,h*0.25),Color("#294e75"),true,5)
  _txt("COMMANDO",x+w*0.24,y+h*0.84,14,Color("#ffe28a"))
 elif index==10:
  draw_rect(Rect2(x+4,y+4,w-8,h-8),Color("#9bbd82"),true,8)
  for block in [Vector2(0,0),Vector2(1,0),Vector2(2,0),Vector2(1,1),Vector2(1,2),Vector2(2,2)]:
   draw_rect(Rect2(x+w*0.38+block.x*19,y+h*0.18+block.y*19,17,17),Color("#315b4a"),true,3)
   draw_rect(Rect2(x+w*0.38+block.x*19+3,y+h*0.18+block.y*19+3,11,3),Color("#d7edb5"),true,1)
  _txt("TETRIS",x+w*0.31,y+h*0.82,16,Color("#203d32"))
 else:
  draw_rect(Rect2(x+4,y+4,w-8,h-8),Color("#163a50"),true,8)
  for k in range(3):
   var card_x=x+w*0.5+(k-1)*w*0.14
   draw_rect(Rect2(card_x-22,y+h*0.24,44,h*0.42),Color("#f5f0df"),true,5)
   draw_rect(Rect2(card_x-18,y+h*0.27,36,h*0.36),Color("#244c70"),false,2,true)
  _txt("CARD",x+w*0.38,y+h*0.57,16,Color("#ffe28a"))
 draw_rect(Rect2(x+4,y+4,w-8,h-8),Color(0.015,0.035,0.075,0.16),true,radius-3)
 draw_rect(Rect2(x+4,y+h*0.64,w-8,h*0.36-4),Color(0.015,0.025,0.055,0.78),true,8)
 var title_size=19 if selected else 14
 _txt(labels[index],x+18,y+h-43,title_size,Color.WHITE)
 if selected:
  draw_rect(Rect2(x+2,y+2,w-4,h-4),Color("#ffd66b"),false,4,true)
  draw_rect(Rect2(x+8,y+8,w-16,h-16),Color("#fff0ad"),false,1,true)
  _txt("PILIH GAME  ›",x+18,y+h-12,11,Color("#e3f6ff"))
 else:
  draw_rect(Rect2(x+2,y+2,w-4,h-4),Color("#9bc9e9"),false,2,true)
  _txt("PILIH",x+18,y+h-14,10,Color("#d5e4f4"))

func _handle_menu_gesture(p:Vector2):
 var delta=p.x-menu_swipe_start.x
 if absf(delta)>42.0:
  var steps=maxi(1,int(absf(delta)/180.0))
  menu_selected_game=posmod(menu_selected_game+(steps if delta<0 else -steps),13)
 elif p.y>=155 and p.y<=415:
  if p.x<290:
   menu_selected_game=posmod(menu_selected_game-1,13)
  elif p.x>670:
   menu_selected_game=posmod(menu_selected_game+1,13)
  else:
   mode="game_select"
 menu_swipe_active=false
 queue_redraw()

func _launch_selected_game():
 mode="game_select"

func _start_selected_game():
 match menu_selected_game:
  0: _start("adventure")
  1: _start("snake")
  2: _start("breaker")
  3: _start("football")
  4: _start("moto")
  5: mode="chess_select"
  6: _start("pet")
  7: mode="cards"
  8: _start("wild")
  9:
   smack_tournament=false
   smack_tournament_match=0
   _start("smackdown")
  10: mode="tetris_setup"
  11: _start("metal_slug")
  12: _city_start()

func _draw_game_select():
 var labels=["ADVENTURE","SNAKE CLASSIC","BRICK BREAKER","FOOTBALL","MOTO RACE","CHESS","DIGIMON / TAMAGOTCHI","CARD GAMES","TATA WILD SURVIVAL","SMACKDOWN WRESTLING","TETRIS GAME BOY","METAL COMMANDO","GTA • TATA CITY OPEN WORLD"]
 var descriptions=[
  "Jelajahi 30 level, lawan musuh dan kumpulkan hadiah.",
  "Kendalikan ular, makan makanan dan raih skor tertinggi.",
  "Pantulkan bola untuk menghancurkan semua balok.",
  "Pertandingan sepak bola 1 lawan 1 melawan komputer.",
  "Balapan motor arcade, salip rival dan selesaikan 3 putaran.",
  "Permainan catur melawan komputer dengan 3 tingkat kesulitan.",
  "Rawat monster digital: makan, bermain, latihan, tidur, dan evolusi.",
  "Blackjack, Poker, Solitaire, Baccarat, Capsa Susun, Crazy Eights, dan High Card.",
  "Bertahan hidup, memancing, membangun rumah, berkebun, dan beternak.",
  "Gulat arcade 1 lawan 1: pukulan, bantingan, dan finisher.",
  "Susun balok klasik, putar bentuk, naik level, dan kejar rekor.",
  "Aksi tembak-menembak 2D, lompat, granat, kendaraan tempur, dan boss.",
  "GTA-style open world: jelajahi kota, curi/kemudikan mobil, jalankan misi, dan hindari kejaran polisi."
 ]
 draw_rect(Rect2(0,0,W,H),Color("#080d1c"))
 draw_rect(Rect2(18,18,924,504),Color("#17243b"),true,24)
 draw_rect(Rect2(25,25,910,490),Color("#101a2d"),true,20)
 draw_rect(Rect2(45,42,140,42),Color("#35516e"),true,8)
 _txt("‹ KEMBALI",62,70,16,Color.WHITE)
 _txt("DETAIL PERMAINAN",350,83,25,Color("#f4f8ff"))
 _draw_game_card(menu_selected_game,Rect2(95,145,300,220),true)
 _txt(labels[menu_selected_game],445,190,27,Color("#ffe28a"))
 _txt(descriptions[menu_selected_game],445,230,16,Color("#d5e4f4"))
 _txt("MODE OFFLINE  •  SIMPAN PROGRES OTOMATIS",445,270,13,Color("#75cce5"))
 var can_resume=menu_selected_game<9 and not resume_snapshot.is_empty() and str(resume_snapshot.get("mode",""))==["adventure","snake","breaker","football","moto","chess","pet","cards","wild"][menu_selected_game]
 draw_rect(Rect2(300,345,360,58),Color("#287b63"),true,10)
 _txt(("LANJUTKAN" if can_resume else ("BUKA KOLEKSI KARTU" if menu_selected_game==7 else ("PILIH KESULITAN" if menu_selected_game==5 else "MULAI PERMAINAN"))),345,382,20,Color.WHITE)
 draw_rect(Rect2(300,420,360,55),Color("#416887"),true,10)
 _txt("KEMBALI KE LOBBY",365,455,19,Color.WHITE)

func _draw_cards_menu():
 draw_rect(Rect2(0,0,W,H),Color("#081426"))
 draw_rect(Rect2(18,18,924,504),Color("#172b45"),true,20)
 draw_rect(Rect2(42,38,876,58),Color("#10243b"),true,10)
 _txt("TATA CARD GAMES",65,76,27,Color("#ffe28a"))
 _txt("KOIN %d   DIAMOND %d"%[coins_wallet,diamonds_wallet],650,74,17,Color("#9fe7ff"))
 var names=["BLACKJACK","POKER","SOLITAIRE","BACCARAT","CAPSA SUSUN","CRAZY EIGHTS","HIGH CARD"]
 var desc=["Kejar nilai 21 melawan dealer.","Texas Hold'em dan Five Card Draw.","Susun kartu hingga selesai.","Bandingkan Player dan Banker.","Susun 13 kartu terbaik.","Cocokkan angka atau simbol.","Ambil kartu tertinggi."]
 for i in range(7):
  var col=i%4
  var row=int(i/4)
  var x=55+col*220
  var y=125+row*165
  var active=i==0 or i==1 or i==2 or i==3 or i==4 or i==5 or i==6
  draw_rect(Rect2(x+3,y+5,198,140),Color("#050b16"),true,12)
  draw_rect(Rect2(x,y,198,140),Color("#28516a") if active else Color("#24374e"),true,12)
  draw_rect(Rect2(x+9,y+9,180,86),Color("#0e2d3c"),true,8)
  draw_rect(Rect2(x+65,y+20,54,66),Color("#f5f0df"),true,5)
  draw_rect(Rect2(x+70,y+25,44,56),Color("#244c70"),false,2,true)
  _txt("A" if i%2==0 else "K",x+84,y+57,22,Color("#ffe28a"))
  _txt(names[i],x+12,y+116,14,Color.WHITE)
  _txt("MAIN" if active else "SEGERA",x+137,y+116,10,Color("#9df0bc") if active else Color("#b5c2d1"))
  if active: draw_rect(Rect2(x+2,y+2,194,136),Color("#ffe28a"),false,3,true)
  _txt(desc[i],x+12,y+133,9,Color("#d5e4f4"))
 draw_rect(Rect2(55,455,180,42),Color("#416887"),true,8)
 _txt("KEMBALI",102,483,16,Color.WHITE)
 _txt("BLACKJACK • POKER • BACCARAT • SOLITAIRE • CAPSA SUSUN • HIGH CARD AKTIF",280,482,14,Color("#a9c7df"))
 if card_message!="Pilih Blackjack untuk mulai.": _txt(card_message,300,510,12,Color("#ffe28a"))

func _cards_click(p:Vector2):
 if p.y>=445 and p.x<250:
  mode="game_select"
 elif p.x>=55 and p.x<=253 and p.y>=120 and p.y<=280:
  _blackjack_start()
 elif p.x>=275 and p.x<=473 and p.y>=120 and p.y<=280:
  _poker_start()
 elif p.x>=715 and p.x<=913 and p.y>=120 and p.y<=280:
  _baccarat_start()
 elif p.x>=55 and p.x<=253 and p.y>=290 and p.y<=430:
  _capsa_start()
 elif p.x>=275 and p.x<=473 and p.y>=290 and p.y<=430:
  _crazy_start()
 elif p.x>=495 and p.x<=693 and p.y>=120 and p.y<=280:
  _solitaire_start()
 elif p.x>=495 and p.x<=693 and p.y>=290 and p.y<=430:
  _high_card_start()
 else:
  card_message="Mode kartu lainnya sedang disiapkan."
 queue_redraw()

func _card_draw_one():
 if card_deck.is_empty():
  for suit in ["S","H","D","C"]:
   for rank in range(1,14):
    card_deck.append({"rank":rank,"suit":suit})
 card_deck.shuffle()
 return card_deck.pop_back()

func _blackjack_start():
 card_deck.clear()
 player_hand.clear()
 dealer_hand.clear()
 card_round_over=false
 card_message="Giliran Anda: HIT untuk mengambil kartu atau STAND untuk berhenti."
 card_reward_message=""
 player_hand.append(_card_draw_one())
 dealer_hand.append(_card_draw_one())
 player_hand.append(_card_draw_one())
 dealer_hand.append(_card_draw_one())
 mode="blackjack"
 if _blackjack_value(player_hand)==21:
  _blackjack_finish()

func _blackjack_value(hand:Array)->int:
 var total=0
 var aces=0
 for card in hand:
  var rank=int(card.rank)
  if rank==1:
   total+=11
   aces+=1
  else:
   total+=mini(rank,10)
 while total>21 and aces>0:
  total-=10
  aces-=1
 return total

func _blackjack_finish():
 if card_round_over: return
 while _blackjack_value(dealer_hand)<17:
  dealer_hand.append(_card_draw_one())
 var player_total=_blackjack_value(player_hand)
 var dealer_total=_blackjack_value(dealer_hand)
 card_round_over=true
 if player_total>21:
  card_message="Bust! Dealer menang."
  card_streak=0
 elif dealer_total>21 or player_total>dealer_total:
  card_wins+=1
  card_streak+=1
  var coin_reward=30+mini(card_streak-1,5)*5
  coins_wallet+=coin_reward
  card_reward_message="+%d KOIN"%coin_reward
  if card_wins%3==0:
   diamonds_wallet+=1
   card_reward_message+="  +1 DIAMOND"
  card_message="MENANG! Anda %d • Dealer %d"%[player_total,dealer_total]
 elif player_total==dealer_total:
  card_message="SERI! Anda %d • Dealer %d"%[player_total,dealer_total]
 else:
  card_message="Dealer menang. Anda %d • Dealer %d"%[player_total,dealer_total]
  card_streak=0
 _save_game()

func _blackjack_click(p:Vector2):
 if p.y<100 and p.x<150:
  mode="cards"
 elif card_round_over:
  if p.x>=285 and p.x<=475 and p.y>=410 and p.y<=480:
   _blackjack_start()
  elif p.x>=490 and p.x<=700 and p.y>=410 and p.y<=480:
   mode="cards"
 else:
  if p.x>=270 and p.x<=470 and p.y>=410 and p.y<=480:
   player_hand.append(_card_draw_one())
   if _blackjack_value(player_hand)>21:
    card_message="Bust! Nilai Anda melewati 21."
    _blackjack_finish()
  elif p.x>=490 and p.x<=700 and p.y>=410 and p.y<=480:
   _blackjack_finish()
 queue_redraw()

func _high_card_start():
 card_deck.clear()
 high_card_player=_card_draw_one()
 high_card_dealer=_card_draw_one()
 high_card_revealed=false
 high_card_result=""
 card_reward_message=""
 card_message="Tekan BUKA KARTU untuk membandingkan."
 mode="high_card"

func _high_card_value(card:Dictionary)->int:
 var rank=int(card.get("rank",0))
 return 14 if rank==1 else rank

func _high_card_reveal():
 if high_card_revealed: return
 high_card_revealed=true
 var pv=_high_card_value(high_card_player)
 var dv=_high_card_value(high_card_dealer)
 if pv>dv:
  card_wins+=1
  card_streak+=1
  var reward=20+mini(card_streak-1,5)*5
  coins_wallet+=reward
  points_wallet+=25
  card_reward_message="+%d KOIN"%reward
  if card_wins%3==0:
   diamonds_wallet+=1
   card_reward_message+="  +1 DIAMOND"
  high_card_result="ANDA MENANG!"
 elif pv==dv:
  high_card_result="SERI!"
 else:
  high_card_result="DEALER MENANG"
  card_streak=0
 card_message=high_card_result
 _save_game()

func _draw_high_card():
 draw_rect(Rect2(0,0,W,H),Color("#073d35"))
 draw_rect(Rect2(18,18,924,504),Color("#0b5945"),true,24)
 draw_rect(Rect2(32,32,896,476),Color("#0b493d"),false,4,true)
 draw_rect(Rect2(20,20,120,38),Color("#294b61"),true,7)
 _txt("‹ MENU KARTU",27,46,13,Color.WHITE)
 _txt("HIGH CARD",390,65,25,Color("#ffe28a"))
 _txt("KOIN %d   DIAMOND %d"%[coins_wallet,diamonds_wallet],690,65,15,Color("#a9f0e0"))
 _txt("DEALER",370,145,18,Color("#e7f4e9"))
 _txt("ANDA",390,285,18,Color("#e7f4e9"))
 _draw_playing_card(high_card_dealer,Vector2(480,220),not high_card_revealed)
 _draw_playing_card(high_card_player,Vector2(480,350),not high_card_revealed)
 if high_card_revealed:
  _txt(high_card_result,385,485,23,Color("#ffe28a"))
  _txt(card_reward_message,405,510,14,Color("#8df0b6"))
  draw_rect(Rect2(265,430,190,52),Color("#287b63"),true,9)
  _txt("MAIN LAGI",310,463,18,Color.WHITE)
  draw_rect(Rect2(490,430,190,52),Color("#416887"),true,9)
  _txt("MENU KARTU",520,463,17,Color.WHITE)
 else:
  draw_rect(Rect2(365,430,230,55),Color("#287b63"),true,9)
  _txt("BUKA KARTU",415,464,18,Color.WHITE)

func _capsa_start():
 card_deck.clear()
 capsa_hand=[]
 capsa_rows=[[],[],[]]
 capsa_cpu_rows=[[],[],[]]
 capsa_selected=-1
 capsa_stage=0
 capsa_result=""
 for suit in ["S","H","D","C"]:
  for rank in range(1,14): card_deck.append({"rank":rank,"suit":suit})
 card_deck.shuffle()
 for i in range(13): capsa_hand.append(card_deck.pop_back())
 var cpu=[]
 for i in range(13): cpu.append(card_deck.pop_back())
 cpu.sort_custom(func(a,b):
  var ar=14 if int(a.rank)==1 else int(a.rank)
  var br=14 if int(b.rank)==1 else int(b.rank)
  return ar>br
 )
 capsa_cpu_rows[0]=cpu.slice(10,13)
 capsa_cpu_rows[1]=cpu.slice(5,10)
 capsa_cpu_rows[2]=cpu.slice(0,5)
 mode="capsa"

func _capsa_front_score(hand:Array)->int:
 if hand.size()!=3: return -1
 var ranks=[]
 var counts={}
 var flush=true
 var suit=str(hand[0].suit)
 for c in hand:
  var r=14 if int(c.rank)==1 else int(c.rank)
  ranks.append(r)
  counts[r]=int(counts.get(r,0))+1
  if str(c.suit)!=suit: flush=false
 ranks.sort()
 var pair=0
 var triple=0
 for k in counts:
  if counts[k]==2: pair=int(k)
  if counts[k]==3: triple=int(k)
 var straight=(ranks[2]-ranks[0]==2 and ranks[1]-ranks[0]==1)
 if ranks==[2,3,14]: straight=true
 var cat=4 if triple>0 else (3 if straight and flush else (2 if straight else (1 if pair>0 else 0)))
 return cat*100000+int(ranks[2])*100+int(ranks[1])*10+int(ranks[0])+pair*1000+triple*1000

func _capsa_row_score(row:Array)->int:
 if row.size()==3: return _capsa_front_score(row)
 if row.size()==5: return _poker_score(row)
 return -1

func _capsa_evaluate():
 var valid=true
 var p0=_capsa_row_score(capsa_rows[0])
 var p1=_capsa_row_score(capsa_rows[1])
 var p2=_capsa_row_score(capsa_rows[2])
 if p0<0 or p1<0 or p2<0: valid=false
 if valid and (p0>p1 or p1>p2):
  capsa_message="Susunan foul: baris depan harus lebih lemah dari tengah, lalu belakang."
  return
 var wins=0
 for i in range(3):
  var ps=_capsa_row_score(capsa_rows[i])
  var cs=_capsa_row_score(capsa_cpu_rows[i])
  if ps>cs: wins+=1
 if wins>=2:
  capsa_result="MENANG • %d dari 3 baris"%wins
  coins_wallet+=60
  diamonds_wallet+=2
  points_wallet+=50
  card_reward_message="+60 koin • +2 diamond • +50 poin"
 elif wins==1:
  capsa_result="IMBANG • 1 baris menang"
  coins_wallet+=15
  card_reward_message="+15 koin"
 else:
  capsa_result="CPU MENANG"
  card_reward_message="Coba susun ulang strategi."
 capsa_stage=1
 _save_game()

func _capsa_click(p:Vector2):
 if p.x<150 and p.y<100:
  mode="cards"
 elif capsa_stage==1 and p.y>=425 and p.y<=500:
  if p.x<480: _capsa_start()
  else: mode="cards"
 elif capsa_stage==0:
  if p.y>=425 and p.y<=510 and p.x>=35 and p.x<=925:
   var spacing=68.0
   var idx=clampi(roundi((p.x-55.0)/spacing),0,capsa_hand.size()-1)
   capsa_selected=idx
   capsa_message="Kartu dipilih. Ketuk baris tujuan."
  elif capsa_selected>=0 and p.y>=115 and p.y<=390:
   var row=0 if p.y<205 else (1 if p.y<300 else 2)
   var limit=3 if row==0 else 5
   if capsa_rows[row].size()<limit:
    capsa_rows[row].append(capsa_hand[capsa_selected])
    capsa_hand.remove_at(capsa_selected)
    capsa_selected=-1
    capsa_message="Kartu masuk baris %d."%(row+1)
    if capsa_hand.is_empty() and capsa_rows[0].size()==3 and capsa_rows[1].size()==5 and capsa_rows[2].size()==5:
     _capsa_evaluate()
  elif p.y>=390 and p.x>=720:
   if capsa_hand.size()==0: _capsa_evaluate()
 queue_redraw()

func _draw_capsa():
 draw_rect(Rect2(0,0,W,H),Color("#081426"))
 draw_rect(Rect2(18,18,924,504),Color("#123b36"),true,22)
 _txt("‹ MENU KARTU",28,48,14,Color.WHITE)
 _txt("CAPSA SUSUN • 13 KARTU",330,60,25,Color("#ffe28a"))
 _txt("CPU: 3 / 5 / 5 kartu",720,60,14,Color("#bce9d7"))
 var names=["DEPAN • 3 KARTU","TENGAH • 5 KARTU","BELAKANG • 5 KARTU"]
 for r in range(3):
  var y=105+r*95
  draw_rect(Rect2(45,y,870,82),Color("#1d594c"),true,9)
  _txt(names[r],58,y+20,13,Color("#ffe28a"))
  for i in range(capsa_rows[r].size()):
   _draw_playing_card_small(capsa_rows[r][i],Vector2(300+i*92,y+48),false)
  _txt("%d/%d"%[capsa_rows[r].size(),3 if r==0 else 5],860,y+48,15,Color.WHITE)
 _txt("KARTU TANGAN • %d tersisa"%capsa_hand.size(),50,410,15,Color.WHITE)
 for i in range(capsa_hand.size()):
  _draw_playing_card_small(capsa_hand[i],Vector2(55+i*68,470),i==capsa_selected)
 _txt(capsa_message,285,510,13,Color("#ffe28a"))
 if capsa_stage==0 and capsa_hand.is_empty():
  draw_rect(Rect2(725,385,185,38),Color("#287b63"),true,8)
  _txt("NILAI SUSUNAN",750,411,14,Color.WHITE)
 if capsa_stage==1:
  draw_rect(Rect2(245,170,470,200),Color("#101a2d"),true,16)
  _txt(capsa_result,330,230,24,Color("#ffe28a"))
  _txt(card_reward_message,350,275,16,Color("#8df0b6"))
  draw_rect(Rect2(270,315,185,45),Color("#287b63"),true,8)
  _txt("MAIN LAGI",310,344,16,Color.WHITE)
  draw_rect(Rect2(505,315,185,45),Color("#416887"),true,8)
  _txt("MENU KARTU",535,344,16,Color.WHITE)

func _crazy_start():
 card_deck.clear()
 crazy_hand=[]
 crazy_cpu_hand=[]
 crazy_stock=[]
 crazy_selected=-1
 crazy_stage=0
 crazy_winner=""
 for suit in ["S","H","D","C"]:
  for rank in range(1,14): card_deck.append({"rank":rank,"suit":suit})
 card_deck.shuffle()
 for i in range(7):
  crazy_hand.append(card_deck.pop_back())
  crazy_cpu_hand.append(card_deck.pop_back())
 crazy_pile=card_deck.pop_back()
 crazy_stock=card_deck
 crazy_message="Cocokkan angka atau simbol. Kartu 8 bebas."
 mode="crazy_eights"

func _crazy_match(c:Dictionary)->bool:
 return int(c.rank)==8 or int(c.rank)==int(crazy_pile.rank) or str(c.suit)==str(crazy_pile.suit)

func _crazy_draw(hand:Array)->bool:
 if crazy_stock.is_empty(): return false
 hand.append(crazy_stock.pop_back())
 return true

func _crazy_finish(player_wins:bool):
 crazy_stage=1
 crazy_winner="ANDA MENANG!" if player_wins else "CPU MENANG!"
 if player_wins:
  coins_wallet+=40
  diamonds_wallet+=1
  points_wallet+=30
  card_reward_message="+40 koin • +1 diamond • +30 poin"
 else:
  card_reward_message="Coba lagi untuk hadiah."
 _save_game()

func _crazy_cpu_turn():
 var choice=-1
 for i in range(crazy_cpu_hand.size()):
  if _crazy_match(crazy_cpu_hand[i]):
   choice=i
   if int(crazy_cpu_hand[i].rank)==8: break
 if choice>=0:
  crazy_pile=crazy_cpu_hand[choice]
  crazy_cpu_hand.remove_at(choice)
  if crazy_cpu_hand.is_empty():
   _crazy_finish(false)
   return
  crazy_message="CPU memainkan kartu."
 else:
  if _crazy_draw(crazy_cpu_hand):
   if _crazy_match(crazy_cpu_hand.back()):
    crazy_pile=crazy_cpu_hand.pop_back()
   crazy_message="CPU mengambil kartu."
  else:
   crazy_message="CPU melewati giliran."
 
func _crazy_play(index:int):
 if index<0 or index>=crazy_hand.size(): return
 if not _crazy_match(crazy_hand[index]):
  crazy_message="Kartu tidak cocok. Pilih angka/simbol sama atau 8."
  return
 crazy_pile=crazy_hand[index]
 crazy_hand.remove_at(index)
 if crazy_hand.is_empty():
  _crazy_finish(true)
  return
 crazy_message="Kartu Anda dimainkan."
 _crazy_cpu_turn()
 if crazy_cpu_hand.is_empty() and crazy_stage==0: _crazy_finish(false)
 queue_redraw()

func _crazy_click(p:Vector2):
 if p.x<150 and p.y<100:
  mode="cards"
 elif crazy_stage==1 and p.y>=420 and p.y<=500:
  if p.x<480: _crazy_start()
  else: mode="cards"
 elif crazy_stage==0:
  if p.x<180 and p.y>=390 and p.y<=490:
   if _crazy_draw(crazy_hand):
    crazy_message="Anda mengambil satu kartu."
    _crazy_cpu_turn()
  elif p.y>=380 and p.y<=500 and p.x>=180 and p.x<=850:
   var spacing=minf(96.0,650.0/maxf(1.0,crazy_hand.size()-1))
   var idx=clampi(roundi((p.x-190.0)/spacing),0,crazy_hand.size()-1)
   _crazy_play(idx)
 queue_redraw()

func _draw_crazy_eights():
 draw_rect(Rect2(0,0,W,H),Color("#073d35"))
 draw_rect(Rect2(18,18,924,504),Color("#0b5945"),true,24)
 _txt("‹ MENU KARTU",28,48,14,Color.WHITE)
 _txt("CRAZY EIGHTS",385,65,25,Color("#ffe28a"))
 _txt("CPU: %d kartu"%crazy_cpu_hand.size(),80,135,17,Color.WHITE)
 for i in range(mini(5,crazy_cpu_hand.size())):
  _draw_playing_card(crazy_cpu_hand[i],Vector2(350+i*55,200),true)
 _txt("KARTU TERATAS",400,270,15,Color.WHITE)
 if not crazy_pile.is_empty(): _draw_playing_card(crazy_pile,Vector2(480,325))
 _txt("AMBIL",75,400,14,Color.WHITE)
 _draw_sol_card_back(Vector2(105,445),not crazy_stock.is_empty())
 _txt("KARTU ANDA: %d"%crazy_hand.size(),360,390,16,Color.WHITE)
 for i in range(crazy_hand.size()):
  _draw_playing_card_small(crazy_hand[i],Vector2(190+i*minf(96.0,650.0/maxf(1.0,crazy_hand.size()-1)),455),false)
 _txt(crazy_message,260,515,13,Color("#ffe28a"))
 if crazy_stage==1:
  draw_rect(Rect2(265,170,430,205),Color("#101a2d"),true,16)
  _txt(crazy_winner,380,230,27,Color("#ffe28a"))
  _txt(card_reward_message,330,275,16,Color("#8df0b6"))
  draw_rect(Rect2(270,315,185,45),Color("#287b63"),true,8)
  _txt("MAIN LAGI",310,344,16,Color.WHITE)
  draw_rect(Rect2(505,315,185,45),Color("#416887"),true,8)
  _txt("MENU KARTU",535,344,16,Color.WHITE)

func _baccarat_start():
 card_deck.clear()
 baccarat_player=[]
 baccarat_banker=[]
 baccarat_stage=0
 baccarat_result=""
 baccarat_bet="PLAYER"
 card_reward_message=""
 for i in range(2):
  baccarat_player.append(_card_draw_one())
  baccarat_banker.append(_card_draw_one())
 mode="baccarat"

func _baccarat_value(hand:Array)->int:
 var total=0
 for c in hand:
  var r=int(c.rank)
  if r==1: total+=1
  elif r>=10: total+=0
  else: total+=r
 return total%10

func _baccarat_click(p:Vector2):
 if p.x<150 and p.y<100:
  mode="cards"
 elif baccarat_stage==0 and p.y>=390 and p.y<=495:
  if p.x>=245 and p.x<=455: baccarat_bet="PLAYER"
  elif p.x>=485 and p.x<=700: baccarat_bet="BANKER"
  elif p.x>=720 and p.x<=920:
   var pv=_baccarat_value(baccarat_player)
   var bv=_baccarat_value(baccarat_banker)
   if pv<8 and bv<8:
    var player_draw=false
    if pv<=5:
     var c=_card_draw_one()
     baccarat_player.append(c)
     player_draw=true
    if not player_draw:
     if bv<=5: baccarat_banker.append(_card_draw_one())
    else:
     var third=int(baccarat_player.back().rank)
     var third_value=0 if third>=10 else (1 if third==1 else third)
     if bv<=2 or (bv==3 and third_value!=8) or (bv==4 and third_value>=2 and third_value<=7) or (bv==5 and third_value>=4 and third_value<=7) or (bv==6 and third_value in [6,7]):
      baccarat_banker.append(_card_draw_one())
   baccarat_player_total=_baccarat_value(baccarat_player)
   baccarat_banker_total=_baccarat_value(baccarat_banker)
   var winner="PLAYER" if baccarat_player_total>baccarat_banker_total else ("BANKER" if baccarat_banker_total>baccarat_player_total else "TIE")
   if winner==baccarat_bet:
    if winner=="TIE":
     coins_wallet+=30
     card_reward_message="+30 koin"
    else:
     coins_wallet+=25
     if winner=="PLAYER": diamonds_wallet+=1
     card_reward_message="+25 koin"+(" • +1 diamond" if winner=="PLAYER" else "")
    baccarat_result="MENANG! %s menang."%winner
   elif winner=="TIE":
    coins_wallet+=5
    card_reward_message="+5 koin penghibur"
    baccarat_result="SERI. Nilai kedua pihak sama."
   else:
    card_reward_message="Pilihan belum tepat. Coba lagi."
    baccarat_result="%s menang kali ini."%winner
   baccarat_stage=1
   _save_game()
 elif baccarat_stage==1 and p.y>=420 and p.y<=500:
  if p.x>=250 and p.x<=475: _baccarat_start()
  elif p.x>=490 and p.x<=715: mode="cards"
 queue_redraw()

func _draw_baccarat():
 draw_rect(Rect2(0,0,W,H),Color("#073d35"))
 draw_rect(Rect2(18,18,924,504),Color("#0b5945"),true,24)
 draw_rect(Rect2(32,32,896,476),Color("#0b493d"),false,4,true)
 _txt("‹ MENU KARTU",28,48,14,Color.WHITE)
 _txt("BACCARAT • PLAYER VS BANKER",260,65,25,Color("#ffe28a"))
 _txt("KOIN %d   ♦ %d"%[coins_wallet,diamonds_wallet],700,65,15,Color("#a9f0e0"))
 _txt("BANKER  •  NILAI %d"%(_baccarat_value(baccarat_banker) if baccarat_stage==1 else 0),90,145,17,Color("#e7f4e9"))
 for i in range(baccarat_banker.size()):
  _draw_playing_card(baccarat_banker[i],Vector2(390+i*90,220))
 _txt("PLAYER  •  NILAI %d"%(_baccarat_value(baccarat_player) if baccarat_stage==1 else 0),90,305,17,Color("#e7f4e9"))
 for i in range(baccarat_player.size()):
  _draw_playing_card(baccarat_player[i],Vector2(390+i*90,365))
 if baccarat_stage==0:
  _txt("PILIH TARUHAN (simulasi, tanpa uang asli)",260,425,14,Color("#ffe28a"))
  draw_rect(Rect2(245,440,210,48),Color("#287b63") if baccarat_bet=="PLAYER" else Color("#416887"),true,8)
  _txt("PLAYER",315,470,18,Color.WHITE)
  draw_rect(Rect2(485,440,210,48),Color("#287b63") if baccarat_bet=="BANKER" else Color("#416887"),true,8)
  _txt("BANKER",555,470,18,Color.WHITE)
  draw_rect(Rect2(720,440,190,48),Color("#a06b35"),true,8)
  _txt("BAGIKAN",770,470,18,Color.WHITE)
 else:
  _txt(baccarat_result,250,425,17,Color("#ffe28a"))
  _txt(card_reward_message,385,450,14,Color("#8df0b6"))
  draw_rect(Rect2(265,460,190,42),Color("#287b63"),true,8)
  _txt("MAIN LAGI",310,487,16,Color.WHITE)
  draw_rect(Rect2(505,460,190,42),Color("#416887"),true,8)
  _txt("MENU KARTU",535,487,16,Color.WHITE)

func _poker_start():
 card_deck.clear()
 poker_player=[]
 poker_cpu=[]
 poker_discards=[]
 poker_stage=0
 poker_result="Pilih kartu yang ingin dibuang, lalu tekan TUKAR."
 card_reward_message=""
 for i in range(5):
  poker_player.append(_card_draw_one())
  poker_cpu.append(_card_draw_one())
 mode="poker"

func _poker_rank_label(rank:int)->String:
 return "A" if rank==1 else ("J" if rank==11 else ("Q" if rank==12 else ("K" if rank==13 else str(rank))))

func _poker_score(hand:Array)->int:
 var counts={}
 var ranks=[]
 var flush=true
 var suit=str(hand[0].suit)
 for c in hand:
  var r=int(c.rank)
  if r==1: r=14
  ranks.append(r)
  counts[r]=int(counts.get(r,0))+1
  if str(c.suit)!=suit: flush=false
 ranks.sort()
 var straight=true
 for i in range(1,5):
  if ranks[i]!=ranks[i-1]+1: straight=false
 if ranks==[2,3,4,5,14]:
  straight=true
  ranks=[1,2,3,4,5]
 var groups=[]
 for key in counts.keys():
  groups.append({"count":int(counts[key]),"rank":int(key)})
 groups.sort_custom(func(a,b):
  if a.count==b.count: return a.rank>b.rank
  return a.count>b.count
 )
 var category=0
 var tie=[]
 if straight and flush: category=8; tie=[ranks[4]]
 elif groups[0].count==4: category=7; tie=[groups[0].rank,groups[1].rank]
 elif groups[0].count==3 and groups[1].count==2: category=6; tie=[groups[0].rank,groups[1].rank]
 elif flush: category=5; tie=ranks.duplicate(); tie.reverse()
 elif straight: category=4; tie=[ranks[4]]
 elif groups[0].count==3:
  category=3; tie=[groups[0].rank]
  for g in groups.slice(1): tie.append(g.rank)
  tie.sort()
  tie.reverse()
 elif groups[0].count==2 and groups[1].count==2:
  category=2; tie=[maxi(groups[0].rank,groups[1].rank),mini(groups[0].rank,groups[1].rank),groups[2].rank]
 elif groups[0].count==2:
  category=1; tie=[groups[0].rank]
  for g in groups.slice(1): tie.append(g.rank)
  tie.sort()
  tie.reverse()
 else:
  category=0; tie=ranks.duplicate(); tie.reverse()
 while tie.size()<5:
  tie.append(0)
 var score=category
 for r in tie:
  score=score*15+int(r)
 return score

func _poker_hand_name(score:int)->String:
 var names=["Kartu Tinggi","One Pair","Two Pair","Three of a Kind","Straight","Flush","Full House","Four of a Kind","Straight Flush"]
 var value=score
 for i in range(5):
  value=int(value/15)
 return names[clampi(value,0,8)]

func _poker_click(p:Vector2):
 if p.x<150 and p.y<100:
  mode="cards"
 elif poker_stage==0:
  if p.y>=245 and p.y<=390:
   var idx=clampi(int((p.x-220)/112),0,4)
   if p.x>=190 and p.x<=790:
    if idx in poker_discards: poker_discards.erase(idx)
    else: poker_discards.append(idx)
  elif p.y>=410 and p.y<=490 and p.x>=340 and p.x<=620:
   for idx in poker_discards:
    poker_player[idx]=_card_draw_one()
   var cpu_count=randi_range(0,2)
   var cpu_indices=[0,1,2,3,4]
   cpu_indices.shuffle()
   for n in range(cpu_count):
    poker_cpu[cpu_indices[n]]=_card_draw_one()
   poker_player_score=_poker_score(poker_player)
   poker_cpu_score=_poker_score(poker_cpu)
   poker_stage=1
   var player_name=_poker_hand_name(poker_player_score)
   var cpu_name=_poker_hand_name(poker_cpu_score)
   if poker_player_score>poker_cpu_score:
    poker_result="MENANG! %s mengalahkan %s."%[player_name,cpu_name]
    coins_wallet+=35
    diamonds_wallet+=1
    card_reward_message="+35 koin • +1 diamond"
   elif poker_player_score==poker_cpu_score:
    poker_result="SERI! Kedua pemain: %s."%player_name
    coins_wallet+=10
    card_reward_message="+10 koin"
   else:
    poker_result="KALAH. %s lebih kuat dari %s."%[cpu_name,player_name]
    card_reward_message="Coba strategi buang kartu lain."
   _save_game()
 elif poker_stage==1 and p.y>=410 and p.y<=490:
  if p.x>=250 and p.x<=475: _poker_start()
  elif p.x>=490 and p.x<=715: mode="cards"
 queue_redraw()

func _draw_poker():
 draw_rect(Rect2(0,0,W,H),Color("#073d35"))
 draw_rect(Rect2(18,18,924,504),Color("#0b5945"),true,24)
 draw_rect(Rect2(32,32,896,476),Color("#0b493d"),false,4,true)
 _txt("‹ MENU KARTU",28,48,14,Color.WHITE)
 _txt("POKER • FIVE CARD DRAW",310,65,25,Color("#ffe28a"))
 _txt("KOIN %d   ♦ %d"%[coins_wallet,diamonds_wallet],700,65,15,Color("#a9f0e0"))
 _txt("CPU",445,135,18,Color("#e7f4e9"))
 for i in range(5):
  _draw_playing_card(poker_cpu[i],Vector2(285+i*105,205),poker_stage==0)
 _txt("KARTU ANDA",400,300,17,Color("#e7f4e9"))
 for i in range(5):
  _draw_playing_card(poker_player[i],Vector2(285+i*105,365),false)
  if poker_stage==0 and i in poker_discards:
   draw_rect(Rect2(259+i*105,305,52,8),Color("#ffe28a"),true,4)
 if poker_stage==0:
  _txt("Sentuh kartu untuk memilih buangan. Maksimal 5 kartu.",245,430,14,Color("#ffe28a"))
  draw_rect(Rect2(350,450,240,48),Color("#287b63"),true,9)
  _txt("TUKAR KARTU",405,480,18,Color.WHITE)
 else:
  _txt(poker_result,180,430,16,Color("#ffe28a"))
  _txt(card_reward_message,390,450,14,Color("#8df0b6"))
  draw_rect(Rect2(265,460,190,42),Color("#287b63"),true,8)
  _txt("MAIN LAGI",310,487,16,Color.WHITE)
  draw_rect(Rect2(505,460,190,42),Color("#416887"),true,8)
  _txt("MENU KARTU",535,487,16,Color.WHITE)

func _solitaire_start():
 var deck=[]
 for suit in ["S","H","D","C"]:
  for rank in range(1,14):
   deck.append({"rank":rank,"suit":suit,"face":false})
 deck.shuffle()
 sol_tableau=[]
 sol_stock=[]
 sol_waste=[]
 sol_foundations=[[],[],[],[]]
 sol_selected_col=-1
 sol_selected_index=-1
 for col in range(7):
  var pile=[]
  for j in range(col+1):
   var c=deck.pop_back()
   c.face=(j==col)
   pile.append(c)
  sol_tableau.append(pile)
 sol_stock=deck
 sol_message="Pindahkan kartu turun dengan warna selang-seling."
 mode="solitaire"

func _sol_color(card:Dictionary)->int:
 return 1 if card.suit in ["H","D"] else 0

func _sol_can_stack(card:Dictionary,target:Dictionary)->bool:
 return int(card.rank)==int(target.rank)-1 and _sol_color(card)!=_sol_color(target)

func _sol_reveal_top(col:int):
 if sol_tableau[col].size()>0:
  sol_tableau[col].back().face=true

func _sol_click(p:Vector2):
 if p.x<150 and p.y<100:
  mode="cards"
 elif p.y>=125 and p.y<=235 and p.x>=45 and p.x<=112:
  if sol_stock.size()>0:
   var c=sol_stock.pop_back()
   c.face=true
   sol_waste.append(c)
  elif sol_waste.size()>0:
   while sol_waste.size()>0:
    var c=sol_waste.pop_back()
    c.face=false
    sol_stock.append(c)
  sol_selected_col=-1
 elif p.y>=125 and p.y<=235 and p.x>=135 and p.x<=220:
  if sol_waste.size()>0:
   sol_selected_col=-2
   sol_selected_index=sol_waste.size()-1
 elif p.y>=125 and p.y<=235 and p.x>=590 and p.x<=930:
  var fi=clampi(int((p.x-590)/85),0,3)
  if sol_selected_col!=-1:
   var card={}
   if sol_selected_col==-2 and sol_waste.size()>0: card=sol_waste.back()
   elif sol_selected_col>=0 and sol_tableau[sol_selected_col].size()>0: card=sol_tableau[sol_selected_col].back()
   if not card.is_empty() and sol_foundations[fi].size()==int(card.rank)-1 and (sol_foundations[fi].is_empty() or sol_foundations[fi].back().suit==card.suit):
    sol_foundations[fi].append(card)
    if sol_selected_col==-2: sol_waste.pop_back()
    else:
     sol_tableau[sol_selected_col].pop_back()
     _sol_reveal_top(sol_selected_col)
    sol_selected_col=-1
 elif p.y>=250 and p.y<=525 and p.x>=35 and p.x<=925:
  var col=clampi(int((p.x-35)/128),0,6)
  var pile=sol_tableau[col]
  var idx=clampi(int((p.y-285)/27),0,maxi(0,pile.size()-1))
  if sol_selected_col!=-1:
   var moving=[]
   if sol_selected_col==-2 and sol_waste.size()>0:
    moving=[sol_waste.back()]
   elif sol_selected_col>=0 and sol_selected_col!=col and sol_selected_index>=0:
    moving=sol_tableau[sol_selected_col].slice(sol_selected_index)
   if moving.size()>0 and ((pile.is_empty() and int(moving[0].rank)==13) or (not pile.is_empty() and pile.back().face and _sol_can_stack(moving[0],pile.back()))):
    for card in moving: pile.append(card)
    if sol_selected_col==-2: sol_waste.pop_back()
    elif sol_selected_col>=0:
     sol_tableau[sol_selected_col]=sol_tableau[sol_selected_col].slice(0,sol_selected_index)
     _sol_reveal_top(sol_selected_col)
    sol_selected_col=-1
   else:
    sol_selected_col=col
    sol_selected_index=idx if pile.size()>0 and pile[idx].face else -1
  elif pile.size()>0 and pile[idx].face:
   sol_selected_col=col
   sol_selected_index=idx
  elif pile.size()>0 and not pile.back().face:
   sol_selected_col=col
   sol_selected_index=-1
 if sol_foundations.all(func(x): return x.size()==13):
  if sol_message!="MENANG! +100 KOIN +2 DIAMOND":
   coins_wallet+=100
   diamonds_wallet+=2
   card_wins+=1
   _save_game()
  sol_message="MENANG! +100 KOIN +2 DIAMOND"
 queue_redraw()

func _draw_solitaire():
 draw_rect(Rect2(0,0,W,H),Color("#073d35"))
 draw_rect(Rect2(18,18,924,504),Color("#0b5945"),true,22)
 _txt("‹ KARTU",28,48,14,Color.WHITE)
 _txt("KLONDIKE SOLITAIRE",340,65,25,Color("#ffe28a"))
 _txt("KOIN %d  ♦ %d"%[coins_wallet,diamonds_wallet],710,65,15,Color("#a9f0e0"))
 _draw_sol_card_back(Vector2(78,175),sol_stock.size()>0)
 if sol_stock.is_empty(): _txt("ULANG",48,230,11,Color.WHITE)
 if sol_waste.size()>0: _draw_playing_card(sol_waste.back(),Vector2(180,175))
 else: _draw_sol_empty(Vector2(180,175))
 for i in range(4):
  var x=625+i*82
  if sol_foundations[i].is_empty(): _draw_sol_empty(Vector2(x,175))
  else: _draw_playing_card(sol_foundations[i].back(),Vector2(x,175))
 for col in range(7):
  var x=48+col*128
  if sol_tableau[col].is_empty(): _draw_sol_empty(Vector2(x+25,300))
  for j in range(sol_tableau[col].size()):
   var c=sol_tableau[col][j]
   var y=285+j*27
   if c.face: _draw_playing_card_small(c,Vector2(x+25,y),sol_selected_col==col and j>=sol_selected_index)
   else: _draw_sol_card_back(Vector2(x+25,y),true,true)
 _txt(sol_message,250,515,14,Color("#ffe28a"))

func _draw_sol_empty(center:Vector2):
 draw_rect(Rect2(center.x-26,center.y-38,52,76),Color("#d5e8d8",0.15),false,2,true)

func _draw_sol_card_back(center:Vector2,filled:bool,small:bool=false):
 var w=52 if small else 78
 var h=76 if small else 114
 draw_rect(Rect2(center.x-w/2,center.y-h/2,w,h),Color("#f4f0e5") if not filled else Color("#214d70"),true,6)
 if filled: draw_rect(Rect2(center.x-w/2+5,center.y-h/2+5,w-10,h-10),Color("#326b8d"),false,2,true)

func _draw_playing_card_small(card:Dictionary,center:Vector2,selected:bool=false):
 var r=Rect2(center.x-26,center.y-38,52,76)
 draw_rect(r,Color("#ffe28a") if selected else Color("#f6f1e4"),true,5)
 var col=Color("#d94b55") if card.suit in ["H","D"] else Color("#17283a")
 var rank=int(card.rank)
 var label="A" if rank==1 else ("J" if rank==11 else ("Q" if rank==12 else ("K" if rank==13 else str(rank))))
 _txt(label,center.x-20,center.y-10,16,col)
 _txt(card.suit,center.x-18,center.y+15,13,col)

func _draw_playing_card(card:Dictionary,center:Vector2,hidden:bool=false):
 var rect=Rect2(center.x-39,center.y-57,78,114)
 draw_rect(Rect2(rect.position+Vector2(3,5),rect.size),Color(0,0,0,0.28),true,7)
 draw_rect(rect,Color("#f6f1e4") if not hidden else Color("#214d70"),true,7)
 if hidden:
  draw_rect(Rect2(rect.position+Vector2(6,6),rect.size-Vector2(12,12)),Color("#326b8d"),false,3,true)
 else:
  var rank=int(card.rank)
  var rank_text="A" if rank==1 else ("J" if rank==11 else ("Q" if rank==12 else ("K" if rank==13 else str(rank))))
  var col=Color("#d94b55") if card.suit in ["H","D"] else Color("#17283a")
  _txt(rank_text,rect.position.x+8,rect.position.y+27,20,col)
  _txt(card.suit,rect.position.x+9,rect.position.y+48,17,col)
  _txt(card.suit,rect.position.x+48,rect.position.y+99,17,col)

func _draw_blackjack():
 draw_rect(Rect2(0,0,W,H),Color("#073d35"))
 draw_rect(Rect2(18,18,924,504),Color("#0b5945"),true,24)
 draw_rect(Rect2(32,32,896,476),Color("#0b493d"),false,4,true)
 draw_rect(Rect2(20,20,120,38),Color("#294b61"),true,7)
 _txt("‹ KEMBALI",29,46,13,Color.WHITE)
 _txt("BLACKJACK  •  TARGET 21",330,64,25,Color("#ffe28a"))
 _txt("KOIN %d   DIAMOND %d"%[coins_wallet,diamonds_wallet],680,64,15,Color("#a9f0e0"))
 _txt("DEALER  •  NILAI %s"%("?" if not card_round_over else str(_blackjack_value(dealer_hand))),95,145,17,Color("#e7f4e9"))
 for i in range(dealer_hand.size()):
  _draw_playing_card(dealer_hand[i],Vector2(390+i*90,215),i==1 and not card_round_over)
 _txt("ANDA  •  NILAI %d"%_blackjack_value(player_hand),95,310,17,Color("#e7f4e9"))
 var start_x=390.0-(player_hand.size()-1)*45.0
 for i in range(player_hand.size()):
  _draw_playing_card(player_hand[i],Vector2(start_x+i*90,375),false)
 _txt(card_message,205,405,15,Color("#ffe28a"))
 _txt(card_reward_message,405,495,15,Color("#8df0b6"))
 if card_round_over:
  draw_rect(Rect2(285,430,185,55),Color("#287b63"),true,9)
  _txt("MAIN LAGI",333,464,18,Color.WHITE)
  draw_rect(Rect2(490,430,185,55),Color("#416887"),true,9)
  _txt("MENU KARTU",523,464,17,Color.WHITE)
 else:
  draw_rect(Rect2(270,430,200,55),Color("#287b63"),true,9)
  _txt("HIT  + KARTU",310,464,17,Color.WHITE)
  draw_rect(Rect2(490,430,200,55),Color("#416887"),true,9)
  _txt("STAND",557,464,17,Color.WHITE)

func _draw_chess_select():
 draw_rect(Rect2(0,0,W,H),Color("#101827"))
 _txt("PILIH TINGKAT KESULITAN",260,100,30,Color("#f5d9a6"))
 _txt("Kamu bermain putih • Komputer bermain hitam",275,145,17,Color("#cbd6e4"))
 var labels=["MUDAH","MEDIUM","SULIT"]
 var colors=[Color("#287b63"),Color("#326b9b"),Color("#9a4d43")]
 for i in range(3):
  var x=95+i*260
  draw_rect(Rect2(x,205,220,150),colors[i],true,14)
  draw_rect(Rect2(x+8,213,204,134),Color(0.02,0.04,0.08,0.2),false,2,true)
  _txt(labels[i],x+54,267,24,Color.WHITE)
  _txt("Pilih level",x+62,305,15,Color("#e6edf5"))
 _txt("Tap salah satu tingkat untuk mulai",320,425,18,Color("#f5d9a6"))
 draw_rect(Rect2(300,420,360,55),Color("#416887"),true,10)
 _txt("KEMBALI KE PILIH GAME",345,455,18,Color.WHITE)

func _start_chess():
 _start("chess")
 chess_board=[
  ["r","n","b","q","k","b","n","r"],
  ["p","p","p","p","p","p","p","p"],
  [".",".",".",".",".",".",".","."],
  [".",".",".",".",".",".",".","."],
  [".",".",".",".",".",".",".","."],
  [".",".",".",".",".",".",".","."],
  ["P","P","P","P","P","P","P","P"],
  ["R","N","B","Q","K","B","N","R"]]
 chess_turn="w"
 chess_selected=Vector2i(-1,-1)
 chess_last_from=Vector2i(-1,-1)
 chess_last_to=Vector2i(-1,-1)
 chess_legal_moves=[]
 chess_status="Giliran Anda"
 chess_game_over=false

func _chess_side(piece):
 if piece==".":
  return ""
 return "w" if piece==piece.to_upper() else "b"

func _chess_apply(board,move):
 var result=board.duplicate(true)
 var from=move["from"]
 var to=move["to"]
 var piece=result[from.y][from.x]
 result[from.y][from.x]="."
 if piece=="P" and to.y==0: piece="Q"
 if piece=="p" and to.y==7: piece="q"
 result[to.y][to.x]=piece
 return result

func _chess_pseudo(board,side):
 var moves=[]
 var dirs=[Vector2i(1,0),Vector2i(-1,0),Vector2i(0,1),Vector2i(0,-1),Vector2i(1,1),Vector2i(1,-1),Vector2i(-1,1),Vector2i(-1,-1)]
 for y in range(8):
  for x in range(8):
   var piece=board[y][x]
   if _chess_side(piece)!=side: continue
   var kind=piece.to_lower()
   if kind=="p":
    var step=-1 if side=="w" else 1
    var start=6 if side=="w" else 1
    var ny=y+step
    if ny>=0 and ny<8 and board[ny][x]==".":
     moves.append({"from":Vector2i(x,y),"to":Vector2i(x,ny)})
     if y==start and board[y+step*2][x]==".":
      moves.append({"from":Vector2i(x,y),"to":Vector2i(x,y+step*2)})
    for dx in [-1,1]:
     var nx=x+dx
     if nx>=0 and nx<8 and ny>=0 and ny<8 and _chess_side(board[ny][nx])==("b" if side=="w" else "w"):
      moves.append({"from":Vector2i(x,y),"to":Vector2i(nx,ny)})
   elif kind=="n":
    var jumps=[Vector2i(1,2),Vector2i(2,1),Vector2i(-1,2),Vector2i(-2,1),Vector2i(1,-2),Vector2i(2,-1),Vector2i(-1,-2),Vector2i(-2,-1)]
    for d in jumps:
     var nx=x+d.x
     var ny=y+d.y
     if nx>=0 and nx<8 and ny>=0 and ny<8 and _chess_side(board[ny][nx])!=side:
      moves.append({"from":Vector2i(x,y),"to":Vector2i(nx,ny)})
   else:
    var selected_dirs=[]
    var limit=1
    if kind=="b": selected_dirs=dirs.slice(4,8); limit=8
    elif kind=="r": selected_dirs=dirs.slice(0,4); limit=8
    elif kind=="q": selected_dirs=dirs; limit=8
    elif kind=="k": selected_dirs=dirs; limit=1
    for d in selected_dirs:
     for n in range(1,limit+1):
      var nx=x+d.x*n
      var ny=y+d.y*n
      if nx<0 or nx>=8 or ny<0 or ny>=8: break
      var target=board[ny][nx]
      if _chess_side(target)==side: break
      moves.append({"from":Vector2i(x,y),"to":Vector2i(nx,ny)})
      if target!=".": break
 return moves

func _chess_attacks_square(board,from,target,piece):
 var dx=target.x-from.x
 var dy=target.y-from.y
 var kind=piece.to_lower()
 var side=_chess_side(piece)
 if kind=="p":
  return abs(dx)==1 and dy==(-1 if side=="w" else 1)
 if kind=="n":
  return abs(dx)*abs(dy)==2
 if kind=="k":
  return maxi(abs(dx),abs(dy))==1
 if kind=="b" and abs(dx)!=abs(dy): return false
 if kind=="r" and dx!=0 and dy!=0: return false
 if kind=="q" and dx!=0 and dy!=0 and abs(dx)!=abs(dy): return false
 if kind not in ["b","r","q"]: return false
 var step=Vector2i(signi(dx),signi(dy))
 var cur=from+step
 while cur!=target:
  if board[cur.y][cur.x]!=".": return false
  cur+=step
 return true

func _chess_in_check(board,side):
 var king="K" if side=="w" else "k"
 var pos=Vector2i(-1,-1)
 for y in range(8):
  for x in range(8):
   if board[y][x]==king: pos=Vector2i(x,y)
 if pos.x<0: return true
 var enemy="b" if side=="w" else "w"
 for y in range(8):
  for x in range(8):
   var piece=board[y][x]
   if _chess_side(piece)==enemy and _chess_attacks_square(board,Vector2i(x,y),pos,piece):
    return true
 return false

func _chess_legal(board,side):
 var result=[]
 for move in _chess_pseudo(board,side):
  var next=_chess_apply(board,move)
  if not _chess_in_check(next,side):
   result.append(move)
 return result

func _chess_click(pos):
 if chess_game_over or chess_turn!="w": return
 if pos.x<72 or pos.x>=512 or pos.y<68 or pos.y>=508: return
 var x=int((pos.x-72)/55)
 var y=int((pos.y-68)/55)
 var piece=chess_board[y][x]
 if chess_selected.x<0:
  if _chess_side(piece)=="w":
   chess_selected=Vector2i(x,y)
   chess_legal_moves=[]
   for move in _chess_legal(chess_board,"w"):
    if move["from"]==chess_selected: chess_legal_moves.append(move)
 else:
  var chosen=null
  for move in chess_legal_moves:
   if move["to"]==Vector2i(x,y): chosen=move
  if chosen!=null:
   chess_last_from=chosen["from"]
   chess_last_to=chosen["to"]
   chess_board=_chess_apply(chess_board,chosen)
   chess_turn="b"
   chess_status="Komputer berpikir..."
   chess_selected=Vector2i(-1,-1)
   chess_legal_moves=[]
   _chess_check_end()
  elif _chess_side(piece)=="w":
   chess_selected=Vector2i(x,y)
   chess_legal_moves=[]
   for move in _chess_legal(chess_board,"w"):
    if move["from"]==chess_selected: chess_legal_moves.append(move)
  else:
   chess_selected=Vector2i(-1,-1)
   chess_legal_moves=[]

func _chess_value(piece):
 var values={"p":100,"n":320,"b":330,"r":500,"q":900,"k":20000}
 var value=int(values.get(piece.to_lower(),0))
 return value if _chess_side(piece)=="b" else -value

func _chess_evaluate(board):
 var total=0
 for row in board:
  for piece in row:
   total+=_chess_value(piece)
 return total

func _chess_ai_move():
 chess_ai_busy=true
 var moves=_chess_legal(chess_board,"b")
 if moves.is_empty():
  chess_ai_busy=false
  _chess_check_end()
  return
 var chosen=moves[randi_range(0,moves.size()-1)]
 if chess_difficulty!="Mudah":
  var best=-999999
  for move in moves:
   var next=_chess_apply(chess_board,move)
   var value=_chess_evaluate(next)
   if chess_difficulty=="Sulit":
    var replies=_chess_legal(next,"w")
    var worst=999999
    for reply in replies:
     var after=_chess_apply(next,reply)
     worst=mini(worst,_chess_evaluate(after))
    if not replies.is_empty(): value=worst
   if value>best:
    best=value
    chosen=move
 chess_last_from=chosen["from"]
 chess_last_to=chosen["to"]
 chess_board=_chess_apply(chess_board,chosen)
 chess_turn="w"
 chess_ai_busy=false
 _chess_check_end()

func _chess_check_end():
 var side=chess_turn
 var moves=_chess_legal(chess_board,side)
 if moves.is_empty():
  chess_game_over=true
  if _chess_in_check(chess_board,side):
   chess_status="SKAKMAT - "+("Anda kalah" if side=="w" else "Anda menang!")
  else:
   chess_status="REMIS - tidak ada langkah legal"
 else:
  chess_status="Giliran Anda" if side=="w" else "Giliran komputer"

func _draw_chess():
 draw_rect(Rect2(0,0,W,H),Color("#101827"))
 # Panel dan header bergaya papan catur klasik.
 draw_rect(Rect2(18,14,924,512),Color("#1b2940"),true,20)
 draw_rect(Rect2(30,24,900,62),Color("#243751"),true,13)
 _txt("TATA CHESS",52,62,26,Color("#f6d69b"))
 _txt("LEVEL  "+chess_difficulty.to_upper(),300,61,15,Color("#9fd8ff"))
 draw_rect(Rect2(690,37,220,34),Color("#152338"),true,9)
 _txt(chess_status,704,60,13,Color("#ffe28a"))
 # Papan 8x8 dengan koordinat dan bingkai kayu.
 draw_rect(Rect2(64,60,456,456),Color("#080e18"),true,12)
 draw_rect(Rect2(70,64,444,444),Color("#c99b62"),true,7)
 for y in range(8):
  for x in range(8):
   var rect=Rect2(72+x*55,68+y*55,55,55)
   var light=Color("#f0dfc2")
   var dark=Color("#78916f")
   draw_rect(rect,light if (x+y)%2==0 else dark)
   if chess_last_from==Vector2i(x,y) or chess_last_to==Vector2i(x,y):
    draw_rect(rect,Color("#f5d34f",0.58))
   if chess_selected==Vector2i(x,y):
    draw_rect(rect,Color("#38bdf8",0.48))
   for move in chess_legal_moves:
    if move["to"]==Vector2i(x,y):
     if chess_board[y][x]==".":
      draw_circle(rect.get_center(),7,Color("#176b50",0.72))
     else:
      draw_arc(rect.get_center(),23,0,TAU,40,Color("#e05c55"),4)
   var piece=chess_board[y][x]
   if piece!=".":
    var white_piece=_chess_side(piece)=="w"
    var center=rect.get_center()
    draw_circle(center+Vector2(1,3),22,Color(0,0,0,0.24))
    draw_circle(center,21,Color("#fff7e8") if white_piece else Color("#26364b"))
    draw_arc(center,20,0,TAU,36,Color("#b7a58b") if white_piece else Color("#8297b0"),1.5)
    var symbol={"K":"♔","Q":"♕","R":"♖","B":"♗","N":"♘","P":"♙","k":"♚","q":"♛","r":"♜","b":"♝","n":"♞","p":"♟"}
    _txt(symbol.get(piece,piece.to_upper()),rect.position.x+12,rect.position.y+43,34,Color("#243247") if white_piece else Color("#f8f4e9"))
   if x==0: _txt(str(8-y),rect.position.x-16,rect.position.y+19,12,Color("#f6d69b"))
   if y==7: _txt("abcdefgh"[x],rect.position.x+43,rect.position.y+53,12,Color("#f6d69b"))
 # Panel informasi dan legenda.
 draw_rect(Rect2(555,105,350,260),Color("#243751"),true,16)
 _txt("PANDUAN",580,145,18,Color("#f6d69b"))
 _txt("Pilih bidak putih untuk melihat langkah.",580,185,14,Color("#e4edf7"))
 _txt("Titik hijau = kotak tujuan legal.",580,215,14,Color("#a9e6c4"))
 _txt("Sorotan emas = perpindahan terakhir.",580,245,14,Color("#ffe28a"))
 _txt("Anda bermain sebagai Putih.",580,295,16,Color("#9fd8ff"))
 _txt("KOMPUTER  •  "+chess_difficulty.to_upper(),580,330,13,Color("#c4d2e4"))
 draw_rect(Rect2(555,390,350,82),Color("#152338"),true,12)
 _txt("TATA RETRO  /  CHESS",580,422,16,Color("#f6d69b"))
 _txt("Sentuh bidak, lalu pilih tujuan",580,450,13,Color("#cbd8e8"))
 if chess_game_over:
  draw_rect(Rect2(700,100,225,100),Color("#101827"),true,12)
  _txt("SELESAI",755,140,22,Color("#ffe28a"))
  _draw_end_buttons("PERMAINAN SELESAI",chess_status)

func _race(dt):
 var steer=analog_axis.x
 if Input.is_action_pressed("ui_left"): steer=-1.0
 elif Input.is_action_pressed("ui_right"): steer=1.0
 if race_gas or Input.is_action_pressed("ui_accept"):
  race_speed=move_toward(race_speed,350.0,190.0*dt)
 elif race_brake:
  race_speed=move_toward(race_speed,75.0,310.0*dt)
 else:
  race_speed=move_toward(race_speed,145.0,22.0*dt)
 race_x=clampf(race_x+steer*(250.0+race_speed*0.48)*dt,210.0,750.0)
 race_lean=move_toward(race_lean,steer,3.8*dt)
 var previous_laps=int(race_distance/1200.0)
 race_distance+=race_speed*dt
 race_elapsed+=dt
 race_lap_elapsed+=dt
 if int(race_distance/1200.0)>previous_laps:
  race_last_lap_time=race_lap_elapsed
  race_lap_elapsed=0.0
 score=int(race_distance/10.0)
 race_spawn-=dt
 if race_spawn<=0.0:
  race_spawn=randf_range(0.8,1.35)
  race_rivals.append({"x":randf_range(-0.72,0.72),"y":-45.0,"speed":randf_range(175.0,285.0),"color":randi_range(0,2)})
 for i in range(race_rivals.size()-1,-1,-1):
  var rival=race_rivals[i]
  rival.y+=(race_speed+float(rival.get("speed",220.0))*0.42)*dt
  var curve=sin((race_distance+rival.y*2.2)/680.0)*58.0
  var rival_screen_x=480.0+curve+float(rival.x)*lerpf(30.0,205.0,clampf(rival.y/540.0,0.0,1.0))
  if rival.y>330.0 and rival.y<505.0 and absf(rival_screen_x-race_x)<52.0:
   race_speed=maxf(95.0,race_speed-125.0)
   race_x=clampf(race_x+signf(race_x-rival_screen_x)*34.0,210.0,750.0)
   race_rivals.remove_at(i)
  elif rival.y>590.0:
   race_rivals.remove_at(i)
 race_lap=clampi(int(race_distance/1200.0)+1,1,3)
 if race_distance>=3600.0:
  mode="race_finish"
  race_speed=0.0
  race_gas=false
  race_brake=false
  if not race_reward_paid:
   if race_position==1:
    race_reward_coins=150
    race_reward_diamonds=8
   elif race_position==2:
    race_reward_coins=120
    race_reward_diamonds=6
   elif race_position==3:
    race_reward_coins=100
    race_reward_diamonds=5
   elif race_position<=10:
    race_reward_coins=75
    race_reward_diamonds=3
   else:
    race_reward_coins=50
    race_reward_diamonds=2
   coins_wallet+=race_reward_coins
   diamonds_wallet+=race_reward_diamonds
   points_wallet+=100+(11-race_position)*10
   race_reward_paid=true
  resume_snapshot={}
  _save_game()

func _draw_gp_bike(center:Vector2, scale:float, fairing:Color, lean:float, is_player:bool):
 var sx=lean*3.0*scale
 # Gerakan suspensi dan badan rider saat motor melaju serta menikung.
 center+=Vector2(lean*2.0*scale,sin(race_elapsed*maxf(1.0,race_speed/38.0))*0.75*scale)
 var dark=Color("#111923")
 var suit=Color("#202b38")
 var rubber=Color("#080a0d")
 var metal=Color("#aebbc5")
 var accent=Color("#b52e54") if is_player else Color("#d9e1e8")
 # Bayangan dan ban belakang berlapis dengan pelek serta jari-jari.
 draw_colored_polygon(PackedVector2Array([center+Vector2(-19*scale,34*scale),center+Vector2(-13*scale,30*scale),center+Vector2(0,29*scale),center+Vector2(13*scale,30*scale),center+Vector2(19*scale,34*scale),center+Vector2(13*scale,38*scale),center+Vector2(0,39*scale),center+Vector2(-13*scale,38*scale)]),Color(0,0,0,0.28))
 # Ban tampak tebal dengan sisi terang dan tapak gelap.
 draw_circle(center+Vector2(0,31*scale),13.0*scale,Color("#05070a"))
 draw_circle(center+Vector2(0,31*scale),11.2*scale,rubber)
 draw_arc(center+Vector2(0,31*scale),11.8*scale,PI*1.08,PI*1.92,24,Color("#424b55"),1.1*scale)
 draw_arc(center+Vector2(0,31*scale),9.3*scale,0.15,TAU-0.15,28,Color("#343b43"),1.2*scale)
 draw_circle(center+Vector2(0,31*scale),6.0*scale,Color("#697680"))
 draw_circle(center+Vector2(0,31*scale),4.0*scale,Color("#242d36"))
 draw_circle(center+Vector2(0,31*scale),1.8*scale,Color("#d8e0e5"))
 for spoke in range(6):
  var a=float(spoke)*TAU/6.0+race_distance*0.055
  draw_line(center+Vector2(0,31*scale)+Vector2(cos(a),sin(a))*2.0*scale,center+Vector2(0,31*scale)+Vector2(cos(a),sin(a))*5.2*scale,Color("#c1cbd2"),0.8*scale)
 # Swingarm, shock, rangka dan knalpot.
 draw_line(center+Vector2(-7*scale,13*scale),center+Vector2(0,31*scale),metal,2.4*scale)
 draw_line(center+Vector2(7*scale,13*scale),center+Vector2(0,31*scale),metal,2.4*scale)
 draw_line(center+Vector2(5*scale,16*scale),center+Vector2(2*scale,29*scale),Color("#e2b45d"),1.4*scale)
 draw_colored_polygon(PackedVector2Array([center+Vector2(7*scale,12*scale),center+Vector2(12*scale,14*scale),center+Vector2(11*scale,26*scale),center+Vector2(7*scale,27*scale)]),Color("#9aa7b0"))
 draw_circle(center+Vector2(9*scale,26*scale),2.0*scale,Color("#e2e7ea"))
 # Fairing belakang, panel samping dan lampu LED.
 draw_colored_polygon(PackedVector2Array([center+Vector2(-15*scale,15*scale),center+Vector2(-12*scale,-4*scale),center+Vector2(-8*scale,-17*scale),center+Vector2(8*scale,-17*scale),center+Vector2(12*scale,-4*scale),center+Vector2(15*scale,15*scale),center+Vector2(9*scale,22*scale),center+Vector2(-9*scale,22*scale)]),dark)
 draw_colored_polygon(PackedVector2Array([center+Vector2(-12*scale,9*scale),center+Vector2(-10*scale,-5*scale),center+Vector2(-6*scale,-14*scale),center+Vector2(6*scale,-14*scale),center+Vector2(10*scale,-5*scale),center+Vector2(12*scale,9*scale),center+Vector2(7*scale,16*scale),center+Vector2(-7*scale,16*scale)]),fairing)
 draw_colored_polygon(PackedVector2Array([center+Vector2(-10*scale,-3*scale),center+Vector2(-6*scale,-12*scale),center+Vector2(-2*scale,-8*scale),center+Vector2(-5*scale,6*scale),center+Vector2(-11*scale,10*scale)]),fairing.lightened(0.22))
 draw_colored_polygon(PackedVector2Array([center+Vector2(10*scale,-3*scale),center+Vector2(6*scale,-12*scale),center+Vector2(2*scale,-8*scale),center+Vector2(5*scale,6*scale),center+Vector2(11*scale,10*scale)]),fairing.darkened(0.22))
 # Pantulan cahaya dan garis panel memberi kesan fairing berlapis.
 draw_colored_polygon(PackedVector2Array([center+Vector2(-6*scale,-13*scale),center+Vector2(-2*scale,-15*scale),center+Vector2(1*scale,-8*scale),center+Vector2(-2*scale,5*scale),center+Vector2(-7*scale,8*scale)]),Color(1.0,1.0,1.0,0.18))
 draw_line(center+Vector2(-11*scale,2*scale),center+Vector2(-8*scale,12*scale),Color("#d9e6ef",0.55),0.9*scale)
 draw_line(center+Vector2(11*scale,2*scale),center+Vector2(8*scale,12*scale),Color("#080d13",0.72),1.2*scale)
 draw_colored_polygon(PackedVector2Array([center+Vector2(-4*scale,13*scale),center+Vector2(4*scale,13*scale),center+Vector2(3*scale,19*scale),center+Vector2(-3*scale,19*scale)]),Color("#151c25"))
 var brake_glow=Color("#ff2028") if race_brake and is_player else Color("#ff343b")
 draw_rect(Rect2(center+Vector2(-7*scale,8*scale),Vector2(14,3.5)*scale),brake_glow,true,1.4*scale)
 draw_line(center+Vector2(-5*scale,10*scale),center+Vector2(5*scale,10*scale),Color("#fff0e8") if race_brake and is_player else Color("#ffd0c9"),0.8*scale)
 if race_brake and is_player:
  draw_circle(center+Vector2(0,10*scale),5.0*scale,Color(1.0,0.08,0.08,0.16))
 # Jok dan posisi rider membungkuk dengan kaki serta sepatu balap.
 draw_colored_polygon(PackedVector2Array([center+Vector2(-7*scale,-15*scale),center+Vector2(-5*scale,-21*scale),center+Vector2(5*scale,-21*scale),center+Vector2(7*scale,-15*scale)]),Color("#151d27"))
 draw_colored_polygon(PackedVector2Array([center+Vector2(-9*scale,-21*scale),center+Vector2(-7*scale,-28*scale),center+Vector2(-4*scale,-32*scale),center+Vector2(4*scale,-32*scale),center+Vector2(7*scale,-28*scale),center+Vector2(9*scale,-21*scale),center+Vector2(5*scale,-13*scale),center+Vector2(-5*scale,-13*scale)]),suit)
 draw_colored_polygon(PackedVector2Array([center+Vector2(-5*scale,-27*scale),center+Vector2(-3*scale,-31*scale),center+Vector2(3*scale,-31*scale),center+Vector2(5*scale,-27*scale),center+Vector2(4*scale,-19*scale),center+Vector2(-4*scale,-19*scale)]),accent)
 draw_line(center+Vector2(-6*scale,-14*scale),center+Vector2(-11*scale,-3*scale),suit,4.0*scale)
 draw_line(center+Vector2(6*scale,-14*scale),center+Vector2(11*scale,-3*scale),suit,4.0*scale)
 draw_line(center+Vector2(-11*scale,-3*scale),center+Vector2(-7*scale,4*scale),dark,4.0*scale)
 draw_line(center+Vector2(11*scale,-3*scale),center+Vector2(7*scale,4*scale),dark,4.0*scale)
 draw_colored_polygon(PackedVector2Array([center+Vector2(-10*scale,1*scale),center+Vector2(-5*scale,2*scale),center+Vector2(-5*scale,7*scale),center+Vector2(-12*scale,7*scale)]),Color("#090e15"))
 draw_colored_polygon(PackedVector2Array([center+Vector2(10*scale,1*scale),center+Vector2(5*scale,2*scale),center+Vector2(5*scale,7*scale),center+Vector2(12*scale,7*scale)]),Color("#090e15"))
 # Bahu, lengan, sarung tangan dan setang.
 draw_line(center+Vector2(-8*scale,-24*scale),center+Vector2(-14*scale,-18*scale),suit,4.0*scale)
 draw_line(center+Vector2(8*scale,-24*scale),center+Vector2(14*scale,-18*scale),suit,4.0*scale)
 draw_line(center+Vector2(-14*scale,-18*scale),center+Vector2(-18*scale,-11*scale),dark,3.0*scale)
 draw_line(center+Vector2(14*scale,-18*scale),center+Vector2(18*scale,-11*scale),dark,3.0*scale)
 draw_circle(center+Vector2(-18*scale,-10*scale),2.4*scale,Color("#11151b"))
 draw_circle(center+Vector2(18*scale,-10*scale),2.4*scale,Color("#11151b"))
 draw_line(center+Vector2(-18*scale,-10*scale),center+Vector2(18*scale,-10*scale),metal,1.5*scale)
 # Helm full-face dengan shell, visor reflektif dan ventilasi.
 draw_colored_polygon(PackedVector2Array([center+Vector2(sx-7*scale,-32*scale),center+Vector2(sx-6*scale,-39*scale),center+Vector2(sx-3*scale,-43*scale),center+Vector2(sx+3*scale,-43*scale),center+Vector2(sx+6*scale,-39*scale),center+Vector2(sx+7*scale,-32*scale),center+Vector2(sx+4*scale,-27*scale),center+Vector2(sx-4*scale,-27*scale)]),Color("#111a25") if is_player else Color("#202b37"))
 draw_colored_polygon(PackedVector2Array([center+Vector2(sx-5*scale,-37*scale),center+Vector2(sx+5*scale,-37*scale),center+Vector2(sx+4*scale,-32*scale),center+Vector2(sx-4*scale,-32*scale)]),Color("#6fc9e8"))
 draw_line(center+Vector2(sx-4*scale,-36*scale),center+Vector2(sx+3*scale,-36*scale),Color("#e4f8ff"),0.9*scale)
 draw_line(center+Vector2(sx-3*scale,-28*scale),center+Vector2(sx+3*scale,-28*scale),Color("#596977"),1.0*scale)

func _draw_race():
 # Panorama sirkuit gaya balap motor konsol: langit, tribun, pit building.
 draw_rect(Rect2(0,0,W,H),Color("#6ea6e4"))
 draw_rect(Rect2(0,118,W,160),Color("#87b9e9"))
 draw_circle(Vector2(790,92),48,Color("#f9e9b0",0.8))
 # Pegunungan dan pepohonan jauh.
 draw_colored_polygon(PackedVector2Array([Vector2(0,245),Vector2(125,174),Vector2(245,226),Vector2(370,165),Vector2(510,232),Vector2(655,175),Vector2(805,224),Vector2(960,166),Vector2(960,315),Vector2(0,315)]),Color("#527d78"))
 draw_rect(Rect2(0,235,W,75),Color("#34754a"))
 # Tribun penonton kiri.
 draw_colored_polygon(PackedVector2Array([Vector2(0,170),Vector2(220,194),Vector2(300,296),Vector2(0,315)]),Color("#566575"))
 for row in range(7):
  var yy=195.0+row*14.0
  draw_line(Vector2(0,yy),Vector2(265+row*5,yy+62),Color("#a9b4bf"),2.0)
  for col in range(24):
   var px=8.0+col*11.0
   draw_circle(Vector2(px,yy+sin(float(col*17+row*31))*2.0),2.0,Color("#d6a6a0") if (col+row)%3==0 else Color("#e2e6ea"))
 # Gedung pit dan pagar sponsor di kanan.
 draw_colored_polygon(PackedVector2Array([Vector2(710,130),Vector2(960,86),Vector2(960,298),Vector2(710,270)]),Color("#d6d9dc"))
 draw_rect(Rect2(725,154,235,62),Color("#45515d"))
 draw_rect(Rect2(735,164,225,13),Color("#bd3f43"))
 for i in range(6):
  draw_rect(Rect2(738+i*36,185,25,20),Color("#8db5ce"))
 draw_rect(Rect2(0,270,960,30),Color("#b83239"))
 draw_rect(Rect2(705,260,255,37),Color("#b83239"))
 for i in range(9):
  _txt("TATA GP",8+i*108,291,10,Color("#f5e9d8"))
 # Rumput, gravel, dan lintasan perspektif.
 draw_rect(Rect2(0,300,W,240),Color("#347344"))
 var road_top=126.0
 var road_bottom=560.0
 var center_top=480.0+sin((race_distance+road_top*2.0)/680.0)*58.0
 var center_bottom=480.0+sin((race_distance+road_bottom*2.0)/680.0)*58.0
 var top_width=112.0
 var bottom_width=505.0
 draw_colored_polygon(PackedVector2Array([Vector2(center_top-top_width-32,road_top),Vector2(center_top+top_width+32,road_top),Vector2(center_bottom+bottom_width+32,road_bottom),Vector2(center_bottom-bottom_width-32,road_bottom)]),Color("#d7d9d5"))
 draw_colored_polygon(PackedVector2Array([Vector2(center_top-top_width,road_top),Vector2(center_top+top_width,road_top),Vector2(center_bottom+bottom_width,road_bottom),Vector2(center_bottom-bottom_width,road_bottom)]),Color("#45484d"))
 # Gradasi aspal dan bayangan sisi untuk ilusi kedalaman 3D.
 draw_colored_polygon(PackedVector2Array([Vector2(center_top-top_width*0.58,road_top),Vector2(center_top+top_width*0.58,road_top),Vector2(center_bottom+bottom_width*0.58,road_bottom),Vector2(center_bottom-bottom_width*0.58,road_bottom)]),Color("#555a60",0.72))
 draw_colored_polygon(PackedVector2Array([Vector2(center_top-top_width,road_top),Vector2(center_top-top_width*0.72,road_top),Vector2(center_bottom-bottom_width*0.72,road_bottom),Vector2(center_bottom-bottom_width,road_bottom)]),Color("#252a30",0.42))
 draw_colored_polygon(PackedVector2Array([Vector2(center_top+top_width*0.72,road_top),Vector2(center_top+top_width,road_top),Vector2(center_bottom+bottom_width,road_bottom),Vector2(center_bottom+bottom_width*0.72,road_bottom)]),Color("#252a30",0.42))
 # Kerb merah-putih bersegmen mengikuti lebar lintasan dan perspektif.
 for seg in range(16):
  var y1=fposmod(float(seg)*34.0+race_distance*2.4,434.0)+126.0
  var y2=minf(y1+18.0,560.0)
  var t1=clampf((y1-road_top)/(road_bottom-road_top),0.0,1.0)
  var t2=clampf((y2-road_top)/(road_bottom-road_top),0.0,1.0)
  var c1=480.0+sin((race_distance+y1*2.0)/680.0)*58.0
  var c2=480.0+sin((race_distance+y2*2.0)/680.0)*58.0
  var w1=lerpf(top_width,bottom_width,t1)
  var w2=lerpf(top_width,bottom_width,t2)
  var curb_color=Color("#e7e8e4") if seg%2==0 else Color("#d94349")
  for side in [-1.0,1.0]:
   var inner1=c1+side*w1
   var inner2=c2+side*w2
   var outer1=c1+side*(w1+lerpf(5.0,18.0,t1))
   var outer2=c2+side*(w2+lerpf(5.0,18.0,t2))
   draw_colored_polygon(PackedVector2Array([Vector2(inner1,y1),Vector2(outer1,y1),Vector2(outer2,y2),Vector2(inner2,y2)]),curb_color)
 # Patok keselamatan di pinggir lintasan membesar saat mendekati kamera.
 for post in range(9):
  var py=fposmod(float(post)*61.0+race_distance*2.0,430.0)+128.0
  var pt=clampf((py-road_top)/(road_bottom-road_top),0.0,1.0)
  var pc=480.0+sin((race_distance+py*2.0)/680.0)*58.0
  var pw=lerpf(top_width,bottom_width,pt)
  var ph=lerpf(5.0,17.0,pt)
  for side in [-1.0,1.0]:
   var px=pc+side*(pw+lerpf(36.0,58.0,pt))
   draw_rect(Rect2(px-ph*0.35,py-ph*2.0,ph*0.7,ph*2.0),Color("#dce3e7"))
   draw_rect(Rect2(px-ph*0.35,py-ph*2.0,ph*0.7,ph*0.65),Color("#d94b4e"))
 # Pagar pembatas mengikuti perspektif lintasan.
 for side in [-1.0,1.0]:
  var rail_top=Vector2(center_top+side*(top_width+27.0),road_top+8.0)
  var rail_bottom=Vector2(center_bottom+side*(bottom_width+30.0),road_bottom)
  draw_line(rail_top+Vector2(0,-12),rail_bottom+Vector2(0,-28),Color("#aeb9c1"),5.0)
  draw_line(rail_top+Vector2(0,-17),rail_bottom+Vector2(0,-33),Color("#eef2f4"),2.0)
 # Garis melintang bergerak, semakin tebal saat mendekati kamera.
 for mark in range(8):
  var my=fposmod(float(mark)*82.0+race_distance*2.7,430.0)+126.0
  var mt=clampf((my-road_top)/(road_bottom-road_top),0.0,1.0)
  var mc=480.0+sin((race_distance+my*2.0)/680.0)*58.0
  var mw=lerpf(top_width,bottom_width,mt)*0.82
  draw_line(Vector2(mc-mw,my),Vector2(mc+mw,my),Color(0.88,0.91,0.93,0.10+mt*0.13),1.0+mt*2.0)
 # Efek garis kecepatan di sisi lintasan saat motor melaju kencang.
 if race_speed>245.0:
  var streak_alpha=clampf((race_speed-245.0)/130.0,0.0,0.65)
  for streak in range(9):
   var sy=fposmod(float(streak)*67.0+race_distance*3.8,430.0)+120.0
   var sx=35.0+float((streak*73)%180)
   draw_line(Vector2(sx,sy),Vector2(sx-8.0,sy+24.0),Color(0.85,0.94,1.0,streak_alpha),2.0)
   draw_line(Vector2(925.0-sx*0.35,sy+12.0),Vector2(920.0-sx*0.35,sy+38.0),Color(0.85,0.94,1.0,streak_alpha),2.0)
 # Garis tepi merah-putih dan marka lintasan bergerak.
 for side in [-1.0,1.0]:
  var p1=Vector2(center_top+side*top_width,road_top)
  var p2=Vector2(center_bottom+side*bottom_width,road_bottom)
  draw_line(p1,p2,Color("#f5f3e8"),5.0)
  draw_line(p1+Vector2(side*7,0),p2+Vector2(side*18,0),Color("#d94a4d"),9.0)
 for lane in [-0.34,0.34]:
  for i in range(10):
   var y=fposmod(i*72.0+race_distance*2.1,520.0)+110.0
   var t=clampf((y-road_top)/(road_bottom-road_top),0.0,1.0)
   var xx=480.0+sin((race_distance+y*2.0)/680.0)*58.0+lane*lerpf(top_width,bottom_width,t)
   draw_rect(Rect2(xx-2,y,4,lerpf(5,34,t)),Color(0.9,0.91,0.88,0.75))
 # Semua motor memakai model 2D rear-view yang sama; ukuran mengikuti perspektif.
 for rival in race_rivals:
  var y=float(rival.y)
  if y<95.0: continue
  var t=clampf((y-road_top)/(road_bottom-road_top),0.08,1.0)
  var curve=480.0+sin((race_distance+y*2.0)/680.0)*58.0
  var rx=curve+float(rival.x)*lerpf(top_width*0.7,bottom_width*0.78,t)
  var bike_scale=lerpf(0.48,1.05,t)
  var rival_color=Color("#e34e43") if int(rival.get("color",0))==0 else (Color("#f0c64e") if int(rival.get("color",0))==1 else Color("#287eb7"))
  _draw_gp_bike(Vector2(rx,y+12.0*bike_scale),bike_scale,rival_color,0.0,false)
 # Efek ban belakang: asap tipis saat pengereman dan jejak kecepatan.
 if race_brake and race_speed>90.0:
  for puff in range(5):
   var phase=fposmod(race_elapsed*2.8+float(puff)*0.19,1.0)
   var smoke_x=race_x+sin(race_elapsed*5.0+float(puff))*float(8+puff*3)
   var smoke_y=475.0+phase*34.0
   var smoke_radius=(3.0+phase*8.0)*2.0
   draw_circle(Vector2(smoke_x,smoke_y),smoke_radius,Color(0.78,0.84,0.88,0.12*(1.0-phase)))
 # Motion streaks dekat motor ketika kecepatan tinggi.
 if race_speed>285.0:
  for streak in range(7):
   var side=-1.0 if streak%2==0 else 1.0
   var sy=385.0+float(streak)*17.0+fposmod(race_elapsed*95.0,24.0)
   var sx=race_x+side*(48.0+float(streak%3)*13.0)
   draw_line(Vector2(sx,sy),Vector2(sx-side*13.0,sy+19.0),Color(0.75,0.91,1.0,0.28),1.5)
 # Bayangan motor mengikuti kemiringan dan posisi di lintasan.
 draw_colored_polygon(PackedVector2Array([Vector2(race_x-47,486),Vector2(race_x-29,477),Vector2(race_x+29,477),Vector2(race_x+47,486),Vector2(race_x+25,492),Vector2(race_x-25,492)]),Color(0.01,0.02,0.03,0.36))
 _draw_gp_bike(Vector2(race_x,450.0),2.0,Color("#087eb7"),race_lean,true)
 # HUD posisi dan lap kiri atas.
 draw_rect(Rect2(18,18,290,90),Color("#071522",0.84),true,7)
 _txt("POSISI",32,44,15,Color("#c8f05c"))
 _txt("%02d"%race_position,32,91,42,Color.WHITE)
 _txt("OF 21",105,88,17,Color("#e5edf5"))
 _txt("LAWAN DILEWATI: %d"%race_overtakes,175,88,12,Color("#9edfff"))
 draw_rect(Rect2(18,115,290,38),Color("#071522",0.84),true,6)
 _txt("LAP  %d  OF  3"%race_lap,34,142,20,Color("#d8ed62"))
 # Mini map sirkuit bagian atas tengah.
 draw_rect(Rect2(350,18,270,104),Color("#071522",0.76),true,10)
 var track=PackedVector2Array([Vector2(375,75),Vector2(385,45),Vector2(450,38),Vector2(485,53),Vector2(545,40),Vector2(592,55),Vector2(575,83),Vector2(520,88),Vector2(490,105),Vector2(430,91),Vector2(390,98),Vector2(375,75)])
 for i in range(track.size()-1):
  draw_line(track[i],track[i+1],Color("#aab7c3"),5.0)
 draw_circle(track[clampi(int(race_distance/300.0)% (track.size()-1),0,track.size()-2)],6,Color("#ffe85c"))
 # Waktu sirkuit.
 draw_rect(Rect2(710,18,232,110),Color("#071522",0.84),true,8)
 _txt("TOTAL TIME",725,42,13,Color("#d7e3ef"))
 var elapsed=int(race_elapsed)
 _txt("%02d:%02d.%02d"%[elapsed/60,elapsed%60,int(fposmod(race_elapsed,1.0)*100)],725,76,22,Color("#e8f05c"))
 _txt("LAP %02d:%02d.%02d"%[int(race_lap_elapsed)/60,int(race_lap_elapsed)%60,int(fposmod(race_lap_elapsed,1.0)*100)],725,105,13,Color("#d7e3ef"))
 # Speedometer analog di kanan bawah.
 draw_circle(Vector2(825,430),104,Color("#080d13",0.88))
 draw_arc(Vector2(825,430),100,PI*0.82,PI*2.18,64,Color("#d4dce4"),4)
 for i in range(11):
  var a=PI*0.82+float(i)/10.0*(PI*1.36)
  var p1=Vector2(825,430)+Vector2(cos(a),sin(a))*81
  var p2=Vector2(825,430)+Vector2(cos(a),sin(a))*94
  draw_line(p1,p2,Color.WHITE,3)
  var label=str(i*4)
  _txt(label,int(825+cos(a)*65)-8,int(430+sin(a)*65)+5,11,Color("#e8edf2"))
 var needle_angle=PI*0.82+clampf(race_speed/360.0,0.0,1.0)*PI*1.36
 draw_line(Vector2(825,430),Vector2(825+cos(needle_angle)*78,430+sin(needle_angle)*78),Color("#ff554f"),4)
 draw_circle(Vector2(825,430),10,Color("#e9edf2"))
 draw_rect(Rect2(790,475,70,28),Color("#10243a"),true,5)
 _txt("%d"%int(race_speed),805,496,19,Color("#54f4e4"))
 _txt("KM/H",865,496,13,Color.WHITE)
 _draw_race_controls()
 
func _draw_race_controls():
 var center=Vector2(125,430)
 draw_circle(center,76,Color(0.05,0.10,0.18,0.62))
 draw_arc(center,76,0,TAU,64,Color("#8bdcff"),3.0)
 draw_circle(center+analog_axis*43.0,31,Color("#54cfff",0.62))
 draw_circle(center+analog_axis*43.0,17,Color("#e4faff",0.82))
 draw_circle(Vector2(700,430),55,Color("#d94b4b",0.72) if race_brake else Color("#7f3038",0.72))
 draw_arc(Vector2(700,430),55,0,TAU,48,Color("#ffb0a7"),3.0)
 _txt("REM",675,438,21,Color.WHITE)
 draw_circle(Vector2(845,430),61,Color("#28a85d",0.78) if race_gas else Color("#176b43",0.78))
 draw_arc(Vector2(845,430),61,0,TAU,48,Color("#a5ffc5"),3.0)
 _txt("GAS",817,438,23,Color.WHITE)

func _draw_race_finish():
 draw_rect(Rect2(0,0,W,H),Color("#101d2d",0.94))
 draw_rect(Rect2(170,55,620,430),Color("#173653"),true,20)
 draw_rect(Rect2(182,67,596,406),Color("#66d6ff"),false,3,true)
 _txt("GRAND PRIX  •  HASIL BALAP",285,105,27,Color("#ffe17a"))
 var rank_label="JUARA 1" if race_position==1 else ("JUARA 2" if race_position==2 else ("JUARA 3" if race_position==3 else "POSISI AKHIR"))
 _txt(rank_label,405,153,19,Color("#9feaff"))
 _txt("#%02d"%race_position,430,211,55,Color.WHITE)
 # Podium tiga tingkat sebagai penanda hasil akhir.
 draw_rect(Rect2(300,300,105,75),Color("#a7b8c9"),true,7)
 draw_rect(Rect2(428,265,105,110),Color("#e5b94e"),true,7)
 draw_rect(Rect2(556,320,105,55),Color("#b77b55"),true,7)
 _txt("2",343,345,28,Color.WHITE)
 _txt("1",470,315,30,Color("#3a2b12"))
 _txt("3",598,357,26,Color.WHITE)
 _txt("WAKTU  %02d:%02d"%[int(race_elapsed)/60,int(race_elapsed)%60],365,410,16,Color("#cce8fa"))
 _txt("+%d KOIN   +%d DIAMOND"%[race_reward_coins,race_reward_diamonds],350,443,19,Color("#8dffbb"))
 draw_rect(Rect2(220,455,210,42),Color("#287b63"),true,9)
 _txt("BALAP LAGI",265,483,18,Color.WHITE)
 draw_rect(Rect2(530,455,210,42),Color("#416887"),true,9)
 _txt("KE LOBBY",590,483,18,Color.WHITE)

func _draw_adventure():
 _draw_forest_backdrop()
 _draw_water_floor()
 draw_rect(Rect2(14,12,590,42),Color(0.025,0.07,0.12,0.78),true,9)
 draw_rect(Rect2(18,16,582,34),Color("#28516a"),false,2,true)
 _txt("ADVENTURE  %02d / 30"%adventure_level,28,39,18,Color("#ffe66d"))
 _txt(adventure_zone,255,39,14,Color("#b9eaff"))
 draw_rect(Rect2(640,12,304,42),Color(0.025,0.07,0.12,0.78),true,9)
 _txt("♥ %d"%adventure_lives,655,39,18,Color("#ff7b89"))
 _txt("● %d"%coins_wallet,720,39,16,Color("#ffd45c"))
 _txt("◆ %d"%diamonds_wallet,830,39,16,Color("#79eaff"))
 draw_rect(Rect2(842,52,94,34),Color("#324d70"),true,7)
 _txt("SHOP",863,75,16,Color.WHITE)
 for i in range(platforms.size()):
  var p=platforms[i]
  var raised=Rect2(p.position.x,p.position.y-65,p.size.x,p.size.y)
  _draw_terrain_platform(raised,i)
 for c in coins:
  if c!=Vector2.ZERO:
   draw_circle(c-Vector2(0,65),10,Color("#f5b82e"))
   draw_circle(c-Vector2(2,67),3,Color("#fff2a6"))
 for d in diamonds:
  if d!=Vector2.ZERO:
   var dp=d-Vector2(0,65)
   draw_colored_polygon(PackedVector2Array([dp+Vector2(0,-12),dp+Vector2(10,0),dp+Vector2(0,12),dp+Vector2(-10,0)]),Color("#4bdcff"))
   draw_line(dp+Vector2(-4,0),dp+Vector2(0,-7),Color("#e4fbff"),2)
 for b in bamboo: _draw_bamboo(b)
 for enemy in adventure_enemies: _draw_adventure_enemy(enemy)
 for piece in debris:
  draw_rect(Rect2(piece.pos.x,piece.pos.y,8,3),Color("#b7df69"))
 _draw_ninja()
 _draw_ultimate_effect()
 _controls(true)


func _draw_ultimate_effect():
 if ultimate_timer<=0.0: return
 var progress=1.0-ultimate_timer/0.72
 var alpha=clampf(ultimate_timer/0.25,0.0,1.0)
 for j in range(5):
  var center=player+Vector2(facing*(j-2)*27.0,-83.0)
  draw_circle(center,20.0,Color(0.20,0.82,1.0,0.10*alpha))
  draw_arc(center,28.0+progress*12.0,progress*TAU+j*0.7,progress*TAU+j*0.7+1.8,16,Color(0.45,0.9,1.0,0.8*alpha),4.0)
 for j in range(8):
  var angle=progress*TAU+j*TAU/8.0
  var start=player-Vector2(0,65)+Vector2(cos(angle),sin(angle))*35.0
  var finish=player-Vector2(0,65)+Vector2(cos(angle),sin(angle))*105.0
  draw_line(start,finish,Color(0.45,0.9,1.0,0.8*alpha),3.0)
 if ultimate_hit_flash>0.0:
  draw_circle(player-Vector2(0,65),75.0*(1.0-ultimate_hit_flash/0.42),Color(0.35,0.85,1.0,0.12))
func _draw_forest_backdrop():
 # Lapisan hutan bambu dengan kabut dan siluet pepohonan.
 draw_rect(Rect2(0,0,W,390),Color("#14283a"))
 draw_rect(Rect2(0,250,W,140),Color("#1c4050"))
 for layer in range(2):
  var base=285.0+layer*52.0
  var shift=fposmod(water_time*(5.0+layer*4.0),170.0)
  for i in range(8):
   var x=i*145.0-shift+(layer*37)
   var h=105.0+float((i*37+layer*19)%75)
   var trunk=Color("#173d37") if layer==0 else Color("#245044")
   draw_rect(Rect2(x+27,base-h,13,h),trunk)
   draw_circle(Vector2(x+33,base-h),34.0,Color("#245c45") if layer==0 else Color("#34734e"))
   draw_circle(Vector2(x+10,base-h+22),25.0,Color("#1d4b3f") if layer==0 else Color("#2b6248"))
   draw_circle(Vector2(x+57,base-h+18),27.0,Color("#1d4b3f") if layer==0 else Color("#2b6248"))
 # Kabut tipis di kejauhan.
 for i in range(5):
  var fx=fposmod(i*225.0+water_time*9.0,W)
  draw_circle(Vector2(fx,270.0+(i%2)*42.0),38.0,Color(0.55,0.82,0.82,0.045))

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

func _draw_adventure_enemy(enemy):
 var p=enemy["pos"]
 var x=p.x
 var y=p.y-65
 var kind=int(enemy.get("kind",0))
 var body=Color("#d94b55") if kind==0 else (Color("#8c4ed6") if kind==1 else Color("#bd8738"))
 var dark=Color("#54232e") if kind==0 else (Color("#30234f") if kind==1 else Color("#503b1e"))
 var bob=sin(enemy["anim"]*7.0)*2.0
 if enemy.get("hurt_timer",0.0)>0.0:
  body=Color("#fff0dc")
 draw_circle(Vector2(x,y-10+bob),20 if kind<2 else 25,Color(body.r,body.g,body.b,0.16))
 draw_rect(Rect2(x-12,y-12+bob,24,25),body,true,4)
 draw_rect(Rect2(x-15,y-9+bob,7,18),dark)
 draw_rect(Rect2(x+8,y-9+bob,7,18),dark)
 draw_rect(Rect2(x-11,y-31+bob,22,20),dark,true,4)
 draw_rect(Rect2(x-14,y-34+bob,28,7),body)
 draw_rect(Rect2(x-8,y-24+bob,5,3),Color("#ffe66d"))
 draw_rect(Rect2(x+3,y-24+bob,5,3),Color("#ffe66d"))
 draw_rect(Rect2(x-10,y+13+bob,8,9),dark)
 draw_rect(Rect2(x+2,y+13+bob,8,9),dark)
 if kind==1:
  draw_line(Vector2(x-18,y-33),Vector2(x,y-49),Color("#d8c5ff"),4)
  draw_line(Vector2(x,y-49),Vector2(x+18,y-33),Color("#d8c5ff"),4)
 elif kind==2:
  draw_rect(Rect2(x-17,y-42+bob,34,10),Color("#e7b84c"),true,3)
  draw_line(Vector2(x+14,y-10),Vector2(x+30,y-29),Color("#f4d58a"),5)
 draw_rect(Rect2(x-17,y-51,34,5),Color("#18243a"),true,2)
 var hp_ratio=float(enemy["hp"])/float(enemy["max_hp"])
 draw_rect(Rect2(x-16,y-50,32.0*hp_ratio,3),Color("#ff5964"))
 if kind==2:
  _txt("ELITE",x-19,y-60,9,Color("#ffe66d"))

func _draw_ninja():
 var x=player.x
 var y=player.y-65
 if equipped_cosmetics["aura"]!="none":
  var aura_color=Color("#4bdcff") if equipped_cosmetics["aura"]=="aura_blue" else Color("#bb80ff")
  var pulse=1.0+sin(animation_time*2.5)*0.08
  draw_arc(Vector2(x,y-22),27.0*pulse,0,TAU,32,Color(aura_color.r,aura_color.g,aura_color.b,0.78),3.0)
  draw_circle(Vector2(x,y-22),22.0*pulse,Color(aura_color.r,aura_color.g,aura_color.b,0.10))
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
 var suit_color=Color("#183b66")
 if equipped_cosmetics["skin"]=="skin_crimson": suit_color=Color("#8f2942")
 elif equipped_cosmetics["skin"]=="skin_shadow": suit_color=Color("#3a315d")
 elif equipped_cosmetics["skin"]=="skin_gold": suit_color=Color("#92702e")
 draw_rect(Rect2(x-10,y-25,20,23),suit_color)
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
 draw_line(hand,tip,Color("#54dfff") if owned_items["blue_katana"] else Color("#dcecff"),4.0)
 draw_line(hand-blade_dir*3.0+Vector2(-blade_dir.y,blade_dir.x)*5.0,hand-blade_dir*3.0-Vector2(-blade_dir.y,blade_dir.x)*5.0,Color("#d6a34a"),3.0)
 if attack_timer>0.0:
  var arc_center=Vector2(x+facing*18,y-22)
  var swing_progress=1.0-attack_timer/0.28
  var arc_start=deg_to_rad(-105.0+swing_progress*55.0) if facing>0 else deg_to_rad(285.0-swing_progress*55.0)
  var slash_color=Color("#ffe66d") if equipped_cosmetics["slash"]=="slash_wave" else Color(0.35,0.85,1.0,0.95)
  draw_arc(arc_center,55,arc_start,arc_start+deg_to_rad(105.0),24,slash_color,6.0)
  draw_arc(arc_center,43,arc_start,arc_start+deg_to_rad(105.0),20,Color(0.75,0.95,1.0,0.8),2.0)
  if equipped_cosmetics["trail"]=="trail_lightning":
   draw_line(hand,tip+Vector2(8,-8),Color("#ffe66d"),3.0)
   draw_line(tip+Vector2(8,-8),tip+Vector2(15,5),Color("#ffe66d"),3.0)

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
  points_wallet+=50
  _save_game()
  _football_reset()
 elif football_ball.x<40.0 and absf(football_ball.y-270.0)<85.0:
  football_score.y+=1
  points_wallet+=10
  _save_game()
  _football_reset()
 if football_ball.y<75.0 or football_ball.y>465.0: football_ballv.y*=-0.75
 if football_ball.x<25.0 or football_ball.x>935.0: football_ballv.x*=-0.7
 if football_time<=0.0:
  mode="over"
  resume_snapshot={}
  _save_game()

func _football_kick(power:float):
 if mode!="football" or football_player.distance_to(football_ball)>75.0: return
 var aim=Vector2(1.0,clamp((270.0-football_ball.y)/260.0,-0.45,0.45))
 football_ballv=aim.normalized()*(330.0*power*(1.25 if owned_items.get("football_power",false) else 1.0))
 football_ball+=aim.normalized()*8.0

func _football_reset():
 football_ball=Vector2(480,270)
 football_ballv=Vector2.ZERO
 football_player=Vector2(220,270)
 football_enemy=Vector2(720,270)

func _draw_football():
 # Stadium frame, striped pitch and detailed match HUD.
 draw_rect(Rect2(0,0,W,H),Color("#071522"))
 draw_rect(Rect2(35,52,890,438),Color("#26394a"),true,14)
 draw_rect(Rect2(45,60,870,420),Color("#0c5a39"),true,8)
 draw_rect(Rect2(55,65,850,410),Color("#167044"))
 for i in range(10):
  if i%2==0: draw_rect(Rect2(55+i*85,65,85,410),Color(0.08,0.48,0.25,0.28))
 draw_rect(Rect2(55,65,850,410),Color("#d8f3dc"),false,3.0)
 draw_line(Vector2(480,65),Vector2(480,475),Color("#d8f3dc"),3.0)
 draw_arc(Vector2(480,270),62,0,TAU,48,Color("#d8f3dc"),3.0)
 draw_circle(Vector2(480,270),5,Color("#d8f3dc"))
 draw_rect(Rect2(55,175,95,190),Color("#d8f3dc"),false,3.0)
 draw_rect(Rect2(810,175,95,190),Color("#d8f3dc"),false,3.0)
 # Detail jaring gawang.
 for gy in range(5):
  var yy=180.0+gy*43.0
  draw_line(Vector2(58,yy),Vector2(147,yy),Color(0.82,0.96,0.87,0.35),1.0)
  draw_line(Vector2(813,yy),Vector2(902,yy),Color(0.82,0.96,0.87,0.35),1.0)
 for gx in range(5):
  var lx=58.0+gx*22.0
  var rx=813.0+gx*22.0
  draw_line(Vector2(lx,178),Vector2(lx,362),Color(0.82,0.96,0.87,0.28),1.0)
  draw_line(Vector2(rx,178),Vector2(rx,362),Color(0.82,0.96,0.87,0.28),1.0)
 draw_rect(Rect2(25,225,30,90),Color("#f1faee"),false,4.0)
 draw_rect(Rect2(905,225,30,90),Color("#f1faee"),false,4.0)
 draw_rect(Rect2(345,12,270,40),Color("#081c2b"),true,10)
 _txt("TATA FC   %d - %d"%[football_score.x,football_score.y],390,34,23,Color("#ffe66d"))
 _txt("%02d:%02d"%[int(football_time)/60,int(football_time)%60],450,51,13,Color("#d7f6ff"))
 # Players with shadows, kits and direction details.
 draw_circle(football_enemy+Vector2(0,7),21,Color(0,0,0,0.22))
 draw_circle(football_enemy,19,Color("#e63946"))
 draw_rect(Rect2(football_enemy.x-12,football_enemy.y-8,24,17),Color("#f1faee"),true,4)
 draw_line(football_enemy+Vector2(-9,12),football_enemy+Vector2(-13,20),Color("#18202b"),5)
 draw_line(football_enemy+Vector2(9,12),football_enemy+Vector2(13,20),Color("#18202b"),5)
 draw_circle(football_enemy+Vector2(0,-4),5,Color("#ffe0bd"))
 draw_circle(football_player+Vector2(0,7),22,Color(0,0,0,0.24))
 draw_circle(football_player,20,Color("#168aad"))
 draw_rect(Rect2(football_player.x-13,football_player.y-9,26,19),Color("#caf0f8"),true,4)
 draw_line(football_player+Vector2(-9,13),football_player+Vector2(-13,21),Color("#101827"),5)
 draw_line(football_player+Vector2(9,13),football_player+Vector2(13,21),Color("#101827"),5)
 draw_circle(football_player+Vector2(0,-5),5,Color("#f4d1b2"))
 draw_circle(football_ball+Vector2(0,3),12,Color(0,0,0,0.25))
 draw_circle(football_ball,10,Color("#ffffff"))
 draw_circle(football_ball,3,Color("#202020"))
 # Kontrol sentuh sisi kanan.
 draw_circle(Vector2(710,380),42,Color(0.2,0.75,0.5,0.55))
 _txt("PASS",680,387,18,Color.WHITE)
 draw_circle(Vector2(850,430),53,Color(0.85,0.35,0.2,0.65))
 _txt("SHOOT",810,438,18,Color.WHITE)
 draw_circle(Vector2(125,430),78,Color(0.18,0.25,0.38,0.28))
 draw_circle(Vector2(125,430)+analog_axis*43.0,30,Color(0.65,0.85,1.0,0.5))

func _pet_update(dt):
 pet_age+=dt
 pet_hunger=maxf(0.0,pet_hunger-0.10*dt)
 pet_happiness=maxf(0.0,pet_happiness-0.035*dt)
 pet_energy=maxf(0.0,pet_energy-0.045*dt)
 pet_clean=maxf(0.0,pet_clean-0.025*dt)
 if pet_hunger<15.0 or pet_clean<12.0:
  pet_happiness=maxf(0.0,pet_happiness-0.12*dt)
 pet_action_timer=maxf(0.0,pet_action_timer-dt)

func _pet_action(action:String):
 if not pet_hatched:
  if action=="hatch":
   pet_hatched=true
   pet_action_message="Telur menetas! Kenalkan BYTE, monster digitalmu."
  else: pet_action_message="Tetaskan telur terlebih dahulu."
 else:
  match action:
   "feed":
    pet_hunger=minf(100.0,pet_hunger+32.0)
    pet_action_message="Nyam! BYTE sudah kenyang."
   "play":
    if pet_energy>=12.0:
     pet_happiness=minf(100.0,pet_happiness+25.0)
     pet_energy=maxf(0.0,pet_energy-12.0)
     pet_hunger=maxf(0.0,pet_hunger-5.0)
     pet_action_message="BYTE senang bermain!"
    else: pet_action_message="BYTE lelah. Ajak tidur dulu."
   "train":
    if pet_energy>=20.0:
     pet_age+=18.0
     pet_happiness=maxf(0.0,pet_happiness-5.0)
     pet_energy=maxf(0.0,pet_energy-20.0)
     pet_action_message="Latihan berhasil! EXP bertambah."
    else: pet_action_message="Energi kurang untuk latihan."
   "clean":
    pet_clean=100.0
    pet_happiness=minf(100.0,pet_happiness+8.0)
    pet_action_message="Kandang sudah bersih."
   "sleep":
    pet_energy=100.0
    pet_action_message="BYTE sudah beristirahat."
 _save_game()
 queue_redraw()

func _draw_pet():
 draw_rect(Rect2(0,0,W,H),Color("#101c32"))
 draw_rect(Rect2(18,18,924,504),Color("#1a2e4b"),true,22)
 draw_rect(Rect2(42,42,876,60),Color("#13263e"),true,12)
 _txt("DIGITAL PET WORLD",65,80,25,Color("#9be8ff"))
 _txt("PELIHARAAN VIRTUAL • OFFLINE",650,76,13,Color("#b8d8ed"))
 draw_rect(Rect2(70,125,820,260),Color("#8ac8c4"),true,18)
 draw_rect(Rect2(82,137,796,236),Color("#b6e2d4"),true,14)
 draw_rect(Rect2(82,290,796,83),Color("#6ba68c"),true,12)
 for i in range(18):
  draw_circle(Vector2(105+i*44,315+(i%3)*12),3,Color("#e5f4c9"))
 if not pet_hatched:
  draw_colored_polygon(PackedVector2Array([Vector2(445,250),Vector2(455,205),Vector2(480,185),Vector2(505,205),Vector2(515,250),Vector2(505,285),Vector2(455,285)]),Color("#f5e8a8"))
  draw_arc(Vector2(480,238),42,0,TAU,48,Color("#c49b58"),4)
  draw_circle(Vector2(466,240),4,Color("#34445a"))
  draw_circle(Vector2(494,240),4,Color("#34445a"))
  _txt("TELUR DIGITAL",420,330,18,Color("#34536b"))
 else:
  var stage="BABY" if pet_age<120.0 else ("CHAMPION" if pet_age<360.0 else "ULTIMATE")
  var body=Color("#52d6c6") if stage=="BABY" else (Color("#68a8ff") if stage=="CHAMPION" else Color("#bb83f5"))
  draw_colored_polygon(PackedVector2Array([Vector2(415,250),Vector2(390,205),Vector2(420,218),Vector2(440,180),Vector2(462,212),Vector2(498,212),Vector2(520,180),Vector2(540,220),Vector2(565,205),Vector2(545,255)]),body.darkened(0.12))
  draw_circle(Vector2(480,260),62,body)
  draw_circle(Vector2(438,300),24,body)
  draw_circle(Vector2(522,300),24,body)
  draw_circle(Vector2(460,248),10,Color.WHITE)
  draw_circle(Vector2(500,248),10,Color.WHITE)
  draw_circle(Vector2(462,250),5,Color("#17243b"))
  draw_circle(Vector2(502,250),5,Color("#17243b"))
  draw_arc(Vector2(480,272),18,0.2,PI-0.2,20,Color("#24334a"),3)
  draw_circle(Vector2(480,205),16,Color("#ffe27b"))
  _txt(stage,445,350,18,Color("#17364a"))
 _txt(pet_name,445,165,18,Color("#17364a"))
 _txt(pet_action_message,250,120,15,Color("#17364a"))
 draw_rect(Rect2(70,400,820,48),Color("#142940"),true,10)
 _txt("LAPAR %d%%"%int(pet_hunger),88,430,16,Color("#ffd47a"))
 draw_rect(Rect2(230,413,140,12),Color("#43576d"),true,5)
 draw_rect(Rect2(230,413,140.0*pet_hunger/100.0,12),Color("#ffbd59"),true,5)
 _txt("SENANG %d%%"%int(pet_happiness),405,430,16,Color("#ff9bc8"))
 draw_rect(Rect2(570,413,120,12),Color("#43576d"),true,5)
 draw_rect(Rect2(570,413,120.0*pet_happiness/100.0,12),Color("#ed83b9"),true,5)
 _txt("ENERGI %d%%"%int(pet_energy),715,430,16,Color("#a7e8ff"))
 draw_rect(Rect2(70,463,820,12),Color("#43576d"),true,5)
 draw_rect(Rect2(70,463,820.0*pet_clean/100.0,12),Color("#70dcae"),true,5)
 _txt("BERSIH %d%%"%int(pet_clean),72,495,12,Color("#d7f4e7"))
 _txt("USIA %.1f MENIT"%[pet_age/60.0],720,495,12,Color("#d7f4e7"))
 if not pet_hatched:
  draw_rect(Rect2(370,455,220,48),Color("#d69d42"),true,9)
  _txt("TETASKAN TELUR",395,485,17,Color.WHITE)
 else:
  var labels=["MAKAN","BERMAIN","LATIHAN","BERSIHKAN","TIDUR"]
  for i in range(5):
   var x=48+i*174
   draw_rect(Rect2(x,455,158,48),Color("#315b78") if i%2==0 else Color("#386b66"),true,9)
   _txt(labels[i],x+24,485,15,Color.WHITE)

func _pet_click(p:Vector2):
 if p.y<100 and p.x<140:
  game_paused=true
  _save_game()
 elif not pet_hatched:
  if p.y>=450 and p.y<=515 and p.x>=350 and p.x<=610:
   _pet_action("hatch")
 else:
  if p.y>=450 and p.y<=515:
   var idx=clampi(int((p.x-48)/174.0),0,4)
   _pet_action(["feed","play","train","clean","sleep"][idx])


func _wild_update(dt:float):
 wild_time+=dt
 for i in range(wild_particles.size()-1,-1,-1):
  var particle=wild_particles[i]
  particle["life"]-=dt
  particle["pos"]+=particle["velocity"]*dt
  particle["velocity"].y+=65.0*dt
  if particle["life"]<=0.0:
   wild_particles.remove_at(i)
 wild_action_cooldown=maxf(0.0,wild_action_cooldown-dt)
 wild_weather_timer+=dt
 wild_hunger_timer+=dt
 if wild_in_cave:
  wild_cave_attack_timer+=dt
  if wild_cave_attack_timer>=28.0:
   wild_cave_attack_timer=0.0
   wild_health=maxf(0.0,wild_health-7.0)
   wild_message="Kelelawar gua menyerang! Segera keluar atau siapkan perlengkapan."
 if wild_weather_timer>=90.0:
  wild_weather_timer=0.0
  wild_weather="HUJAN" if wild_weather=="CERAH" else "CERAH"
  wild_message="Hujan turun. Tanaman tumbuh lebih cepat." if wild_weather=="HUJAN" else "Cuaca kembali cerah."
 if wild_hunger_timer>=45.0:
  wild_hunger_timer=0.0
  wild_hunger=maxf(0.0,wild_hunger-8.0)
  if wild_hunger<=0.0: wild_health=maxf(0.0,wild_health-5.0)
  elif wild_hunger<35.0 and wild_food>0:
   wild_food-=1
   wild_hunger=minf(100.0,wild_hunger+22.0)
  if wild_health<=0.0:
   wild_health=55.0
   wild_hunger=35.0
   wild_food=maxi(0,wild_food-1)
   wild_message="Kamu kelelahan dan kembali ke rumah. Jaga makananmu!"
 if wild_time>=150.0:
  wild_time=0.0
  wild_day+=1
  if wild_crop_stage>0.0 and wild_crop_stage<3.0: wild_crop_stage=minf(3.0,wild_crop_stage+(2.0 if wild_weather=="HUJAN" else 1.0))
  _save_game()
 var axis=analog_axis
 if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT): axis.x=-1.0
 elif Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT): axis.x=1.0
 else: axis.x=analog_axis.x
 if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP): axis.y=-1.0
 elif Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN): axis.y=1.0
 else: axis.y=analog_axis.y
 if axis.length()>1.0: axis=axis.normalized()
 wild_player+=axis*175.0*dt
 wild_player.x=clampf(wild_player.x,55.0,905.0)
 wild_player.y=clampf(wild_player.y,115.0,370.0)

func _wild_burst(origin:Vector2,tint:Color,count:int=10,power:float=95.0):
 for i in range(count):
  var angle=randf_range(0.0,TAU)
  var speed=randf_range(power*0.35,power)
  wild_particles.append({"pos":origin+Vector2(randf_range(-5.0,5.0),randf_range(-4.0,4.0)),"velocity":Vector2(cos(angle),sin(angle))*speed,"life":randf_range(0.28,0.62),"max_life":0.62,"color":tint,"size":randf_range(2.0,5.0)})

func _wild_action(action:String):
 if wild_action_cooldown>0.0: return
 wild_action_cooldown=0.35
 match action:
  "gather":
   if wild_in_cave:
    if wild_pickaxe:
     wild_ore+=2
     wild_stone+=1
     wild_message="Menambang berhasil: bijih +2, batu +1."
    else:
     wild_message="Buat beliung dahulu: 5 kayu + 3 batu."
   elif wild_player.distance_to(Vector2(250,185))<115.0:
    wild_wood+=3
    wild_message="Kayu +3 berhasil dikumpulkan."
   elif wild_player.distance_to(Vector2(420,320))<110.0:
    wild_stone+=2
    wild_message="Batu +2 berhasil dikumpulkan."
   else:
    wild_food+=1
    wild_message="Buah liar +1 ditemukan."
  "fish":
   if wild_player.x>690.0 and wild_player.y<305.0:
    wild_fish+=1
    wild_message="Berhasil menangkap ikan! Total: %d."%wild_fish
   else:
    wild_message="Dekati sungai di sisi kanan untuk memancing."
  "plant":
   if wild_crop_stage>=3.0:
    wild_crop_count+=2
    wild_food+=2
    wild_crop_stage=0.0
    wild_message="Panen berhasil! +2 hasil kebun."
   elif wild_crop_stage<=0.0 and wild_seeds>0:
    wild_seeds-=1
    wild_crop_stage=1.0
    wild_message="Benih ditanam. Tunggu pergantian hari."
   elif wild_crop_stage>0.0:
    wild_crop_stage=minf(3.0,wild_crop_stage+1.0)
    wild_message="Tanaman disiram dan dirawat."
   else:
    wild_message="Benih habis. Cari persediaan benih."
  "build":
   if not wild_pickaxe and wild_wood>=5 and wild_stone>=3:
    wild_wood-=5
    wild_stone-=3
    wild_pickaxe=true
    wild_message="Beliung batu berhasil dibuat! Sekarang bisa menambang di gua."
   elif wild_house_level==0 and wild_wood>=12 and wild_stone>=4:
    wild_wood-=12
    wild_stone-=4
    wild_house_level=1
    wild_message="Rumah kayu berhasil dibangun!"
   elif wild_house_level>0 and wild_wood>=10 and wild_stone>=6:
    wild_wood-=10
    wild_stone-=6
    wild_house_level+=1
    wild_message="Rumah ditingkatkan ke level %d."%wild_house_level
   else:
    wild_message="Rumah perlu 12 kayu + 4 batu."
  "hunt":
   if wild_player.distance_to(Vector2(350,205))<105.0:
    wild_meat+=2
    wild_hide+=1
    wild_food+=2
    wild_message="Berhasil berburu babi hutan! Daging +2, kulit +1."
   else:
    wild_message="Dekati babi hutan di dekat pepohonan untuk berburu."
  "cave":
   if wild_in_cave:
    wild_in_cave=false
    wild_message="Kamu keluar dari gua dengan selamat."
   elif wild_player.distance_to(Vector2(650,340))<115.0:
    wild_in_cave=true
    wild_cave_attack_timer=0.0
    wild_message="Masuk gua! Tekan AMBIL untuk menambang. Waspadai kelelawar."
   else:
    wild_message="Dekati mulut gua di sisi kanan hutan."
  "animal":
   if wild_chickens<5 and wild_food>=2:
    wild_food-=2
    wild_chickens+=1
    wild_message="Ayam baru bergabung dengan peternakan!"
   elif wild_cows<3 and wild_food>=4:
    wild_food-=4
    wild_cows+=1
    wild_message="Sapi baru bergabung dengan peternakan!"
   else:
    wild_message="Butuh makanan: 2 untuk ayam, 4 untuk sapi."
 var fx_color=Color("#e5b36c")
 var fx_count=8
 var fx_power=85.0
 match action:
  "gather":
   fx_color=Color("#e8c27b") if wild_in_cave else Color("#a8d77b")
   fx_count=14
   fx_power=125.0
  "fish":
   fx_color=Color("#80eaff")
   fx_count=16
   fx_power=115.0
  "plant":
   fx_color=Color("#a8f078") if wild_crop_stage>0.0 else Color("#f4d36f")
   fx_count=12
   fx_power=75.0
  "build":
   fx_color=Color("#e8b879")
   fx_count=18
   fx_power=105.0
  "animal":
   fx_color=Color("#fff0bd")
   fx_count=10
  "hunt":
   fx_color=Color("#ff8b72")
   fx_count=13
   fx_power=120.0
  "cave":
   fx_color=Color("#a58cff")
   fx_count=18
   fx_power=135.0
 _wild_burst(wild_player+Vector2(0,-14),fx_color,fx_count,fx_power)
 _save_game()
 queue_redraw()

func _draw_wild():
 draw_rect(Rect2(0,0,W,H),Color("#183d35"))
 draw_rect(Rect2(35,105,890,285),Color("#477c4b"),true,18)
 for x in range(7):
  for y in range(3):
   var p=Vector2(90+x*125+(y%2)*35,145+y*92)
   draw_circle(p+Vector2(5,8),25,Color("#274d36"))
   draw_circle(p,24,Color("#286b43"))
   draw_circle(p+Vector2(-7,-8),13,Color("#438b4c"))
 draw_colored_polygon(PackedVector2Array([Vector2(720,105),Vector2(925,105),Vector2(925,390),Vector2(790,390),Vector2(750,315),Vector2(815,245),Vector2(760,190)]),Color("#3b9fbd"))
 for i in range(6):
  draw_arc(Vector2(820+i*16,180+i*30),18,0.2,2.7,20,Color("#9de8ee",0.55),2.0)
 for p in [Vector2(420,320),Vector2(450,330),Vector2(395,340)]:
  draw_circle(p,11,Color("#9aa9a0"))
  draw_circle(p+Vector2(-3,-3),4,Color("#d4ddd5"))
 draw_rect(Rect2(105,285,190,82),Color("#765338"),true,8)
 for i in range(5):
  draw_line(Vector2(115+i*36,292),Vector2(115+i*36,360),Color("#b28a58"),2)
 if wild_crop_stage>0.0:
  for i in range(5):
   var h=10.0+wild_crop_stage*7.0
   draw_line(Vector2(125+i*34,350),Vector2(125+i*34,350-h),Color("#b5e47a"),3)
   draw_circle(Vector2(125+i*34,350-h),5,Color("#e8c95b") if wild_crop_stage>=3.0 else Color("#65b95c"))
 if wild_house_level>0:
  draw_rect(Rect2(500,205,120,95),Color("#a96d43"),true,5)
  draw_colored_polygon(PackedVector2Array([Vector2(485,215),Vector2(560,155),Vector2(635,215)]),Color("#693f36"))
  draw_rect(Rect2(548,245,28,55),Color("#573a2c"),true,3)
  _txt("RUMAH LV.%d"%wild_house_level,505,320,12,Color.WHITE)
 else:
  draw_rect(Rect2(500,245,70,45),Color("#8d7650"),false,2,true)
 draw_circle(Vector2(650,340),26,Color("#342c32"))
 draw_arc(Vector2(650,340),27,PI,TAU,24,Color("#b4a58d"),4)
 _txt("GUA",630,380,11,Color("#f0d9ad"))
 if wild_in_cave:
  draw_rect(Rect2(35,105,890,285),Color("#171b2b"),true,18)
  for i in range(12):
   var rock=Vector2(75+(i*73)%810,145+(i*47)%220)
   draw_circle(rock,10+(i%4)*3,Color("#59606d"))
   draw_circle(rock-Vector2(3,3),4,Color("#8e98a2"))
  draw_circle(Vector2(650,340),35,Color("#302c3a"))
  draw_circle(Vector2(650,340),25,Color("#11131d"))
  _txt("GUA BATU - BIJIH TERSEMBUNYI",300,130,19,Color("#f1d5a4"))
 draw_circle(Vector2(350,205),12,Color("#543a2d"))
 draw_circle(Vector2(339,199),5,Color("#654938"))
 draw_circle(Vector2(360,199),5,Color("#654938"))
 draw_circle(Vector2(346,204),2,Color("#f2d7a2"))
 draw_circle(Vector2(354,204),2,Color("#f2d7a2"))
 draw_circle(wild_player+Vector2(0,7),13,Color(0,0,0,0.28))
 draw_circle(wild_player,12,Color("#e8bd8b"))
 draw_rect(Rect2(wild_player.x-10,wild_player.y+7,20,18),Color("#315d82"),true,5)
 draw_circle(wild_player+Vector2(-4,-2),2,Color("#24313b"))
 draw_circle(wild_player+Vector2(4,-2),2,Color("#24313b"))
 # Partikel pixel: serpihan, percikan air, daun, debu dan kilau gua.
 for particle in wild_particles:
  var alpha=clampf(float(particle["life"])/float(particle["max_life"]),0.0,1.0)
  var tint:Color=particle["color"]
  tint.a=alpha
  var p:Vector2=particle["pos"]
  var sz=float(particle["size"])
  draw_rect(Rect2(round(p.x),round(p.y),sz,sz),tint)
  if alpha>0.55:
   draw_rect(Rect2(round(p.x+1),round(p.y+1),maxf(1.0,sz*0.35),maxf(1.0,sz*0.35)),Color(1,1,1,alpha*0.7))
 # Cahaya berdenyut pada kristal di dalam gua.
 if wild_in_cave:
  var pulse=0.5+sin(wild_time*4.0)*0.5
  for i in range(5):
   var crystal=Vector2(175+i*145,225+(i%2)*75)
   draw_circle(crystal,13.0+pulse*4.0,Color(0.35,0.65,1.0,0.10+pulse*0.10))
   draw_colored_polygon(PackedVector2Array([crystal+Vector2(0,-13),crystal+Vector2(8,0),crystal+Vector2(0,13),crystal+Vector2(-8,0)]),Color(0.40,0.82,1.0,0.65+pulse*0.25))
 draw_rect(Rect2(18,12,924,78),Color("#10283a"),true,12)
 _txt("TATA WILD SURVIVAL",38,42,23,Color("#d5f4c1"))
 _txt("HARI %d"%wild_day,40,72,14,Color("#ffe28a"))
 _txt("KAYU %d   BATU %d   IKAN %d   MAKANAN %d   BENIH %d"%[wild_wood,wild_stone,wild_fish,wild_food,wild_seeds],220,43,16,Color.WHITE)
 _txt("AYAM %d  SAPI %d  RUMAH LV.%d  CUACA %s"%[wild_chickens,wild_cows,wild_house_level,wild_weather],220,70,13,Color("#bde8ff"))
 _txt("BELIUNG: %s  BIJIH: %d"%["ADA" if wild_pickaxe else "BELUM",wild_ore],610,43,12,Color("#ffe1b0"))
 _txt("LAPAR %d%%  NYAWA %d%%  DAGING %d  KULIT %d"%[int(wild_hunger),int(wild_health),wild_meat,wild_hide],610,70,12,Color("#ffe1b0"))
 if wild_weather=="HUJAN":
  for i in range(38):
   var rx=fposmod(i*79.0+animation_time*190.0,W)
   var ry=fposmod(i*53.0+animation_time*270.0,390.0)
   draw_line(Vector2(rx,ry),Vector2(rx-5,ry+12),Color("#b9eaff",0.55),1.5)
 draw_rect(Rect2(25,400,910,112),Color("#10283a"),true,14)
 _txt(wild_message,45,425,14,Color("#ffe7a5"))
 var labels=["AMBIL","MANCING","KEBUN","BANGUN","TERNAK","BURU","GUA"]
 # Tombol dibuat lebih pendek dan diberi jarak agar tidak saling bertabrakan.
 var button_width=112.0
 var button_gap=16.0
 var total_width=button_width*7.0+button_gap*6.0
 var start_x=(W-total_width)*0.5
 for i in range(7):
  var x=start_x+i*(button_width+button_gap)
  draw_rect(Rect2(x,445,button_width,50),Color("#39745a") if i==0 else Color("#315c78"),true,8)
  draw_rect(Rect2(x+2,447,button_width-4,46),Color("#8ac7a5",0.20),false,2,true)
  _txt(labels[i],x+31,476,12,Color.WHITE)
 _txt("Gerakkan karakter dengan tombol arah / joystick",270,389,12,Color("#e1f2dc"))

func _wild_click(p:Vector2):
 if p.x>=20 and p.x<=124 and p.y>=52 and p.y<=86:
  game_paused=true
  _save_game()
 elif p.y>=438 and p.y<=505:
  var button_width=112.0
  var button_gap=16.0
  var start_x=(W-(button_width*7.0+button_gap*6.0))*0.5
  for idx in range(7):
   var left=start_x+idx*(button_width+button_gap)
   if p.x>=left and p.x<=left+button_width:
    _wild_action(["gather","fish","plant","build","animal","hunt","cave"][idx])
    break
 else:
  wild_player=Vector2(clampf(p.x,55.0,905.0),clampf(p.y,115.0,370.0))
  queue_redraw()

func _draw_snake():
 draw_rect(Rect2(0,0,W,H),Color("#071522"))
 draw_rect(Rect2(68,57,824,440),Color("#152d3b"),true,16)
 draw_rect(Rect2(78,67,804,420),Color("#0b1c28"),true,12)
 draw_rect(Rect2(90,75,780,416),Color("#102b31"),true,5)
 draw_rect(Rect2(90,75,780,416),Color("#63d89a"),false,3,true)
 draw_rect(Rect2(24,12,360,42),Color("#102b3a"),true,9)
 _txt("SNAKE CLASSIC",40,39,20,Color("#8dffc0"))
 draw_rect(Rect2(740,12,196,42),Color("#102b3a"),true,9)
 _txt("SCORE  %05d"%score,765,39,19,Color("#ffe66d"))
 for x in range(30):
  for y in range(16):
   if (x+y)%2==0:
    draw_rect(Rect2(90+x*26,75+y*26,24,24),Color(0.12,0.30,0.32,0.24))
 for i in range(snake.size()-1,-1,-1):
  var cell=snake[i]
  var r=Rect2(90+cell.x*26,75+cell.y*26,23,23)
  draw_rect(Rect2(r.position+Vector2(2,3),r.size),Color(0,0,0,0.25),true,5)
  draw_rect(r,Color("#36a86d") if i>0 else Color("#8dffc0"),true,5)
  draw_rect(Rect2(r.position+Vector2(4,4),Vector2(6,6)),Color("#d8ffe9"),true,2)
 var fx=90+food.x*26+11.5
 var fy=75+food.y*26+11.5
 draw_circle(Vector2(fx,fy+3),12,Color(0,0,0,0.25))
 draw_circle(Vector2(fx,fy),10,Color("#ff536b"))
 draw_circle(Vector2(fx-3,fy-3),3,Color("#ffd5a5"))
 draw_line(Vector2(fx,fy-10),Vector2(fx+4,fy-15),Color("#9dff8d"),3)
 _txt("GESER LAYAR UNTUK MENGARAHKAN ULAR",270,520,15,Color("#9edfcf"))

func _draw_breaker():
 draw_rect(Rect2(0,0,W,H),Color("#090f24"))
 for i in range(18):
  var xx=fposmod(i*83.0+animation_time*8.0,W)
  draw_circle(Vector2(xx,80.0+fposmod(i*47.0,330.0)),2.0,Color(0.35,0.62,0.95,0.24))
 draw_rect(Rect2(18,12,360,42),Color("#1b2344"),true,9)
 _txt("BRICK BREAKER",34,39,20,Color("#c9b4ff"))
 draw_rect(Rect2(760,12,176,42),Color("#1b2344"),true,9)
 _txt("SCORE  %05d"%score,782,39,18,Color("#ffe66d"))
 var row_colors=[Color("#ff647c"),Color("#ffb45c"),Color("#ffe36e"),Color("#72e0b0"),Color("#6acbff")]
 for i in range(bricks.size()):
  var b=bricks[i]
  var col=row_colors[int(i/10)%row_colors.size()]
  draw_rect(Rect2(b.position+Vector2(3,4),b.size),Color(0,0,0,0.25),true,5)
  draw_rect(b,col,true,5)
  draw_rect(Rect2(b.position.x+3,b.position.y+3,b.size.x-6,4),Color(1,1,1,0.36),true,2)
 var paddle_width=180.0 if owned_items.get("breaker_wide",false) else 130.0
 draw_rect(Rect2(paddle-paddle_width*0.5,465,paddle_width,15),Color("#183c66"),true,8)
 draw_rect(Rect2(paddle-paddle_width*0.5+5,466,paddle_width-10,5),Color("#8be9fd"),true,4)
 draw_circle(ball+Vector2(0,3),12,Color(0,0,0,0.28))
 draw_circle(ball,9,Color("#ffe66d"))
 draw_circle(ball-Vector2(3,3),3,Color("#fff9c4"))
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
  draw_circle(Vector2(865,175),42,Color(0.12,0.38,0.62,0.42) if ultimate_cooldown<=0.0 else Color(0.22,0.27,0.34,0.55))
  draw_arc(Vector2(865,175),34,0,TAU,32,Color("#65e6ff"),3.0)
  _txt("ULT" if ultimate_cooldown<=0.0 else str(int(ceil(ultimate_cooldown))),842,181,17,Color.WHITE)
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
 if race_gas_touch==index:
  race_gas_touch=-1
  race_gas=false
 if race_brake_touch==index:
  race_brake_touch=-1
  race_brake=false
 if attack_touch==index: attack_touch=-1
 if commando_fire_touch==index: commando_fire_touch=-1
 if commando_grenade_touch==index: commando_grenade_touch=-1
 if commando_jump_touch==index: commando_jump_touch=-1

func _input(e):
 if e is InputEventKey and e.pressed and not e.echo:
  if mode=="menu":
   if e.keycode==KEY_S:
    shop_return_mode="menu"
    mode="shop"
   elif e.keycode==KEY_1: menu_selected_game=0; mode="game_select"
   elif e.keycode==KEY_2: menu_selected_game=1; mode="game_select"
   elif e.keycode==KEY_3: menu_selected_game=2; mode="game_select"
   elif e.keycode==KEY_4: menu_selected_game=3; mode="game_select"
   elif e.keycode==KEY_5: menu_selected_game=4; mode="game_select"
   elif e.keycode==KEY_6: menu_selected_game=5; mode="game_select"
  elif mode=="adventure" and (e.keycode==KEY_Z or e.keycode==KEY_X): _attack()
  elif mode=="adventure" and e.keycode==KEY_C: _ultimate()
  elif mode=="smackdown" and e.keycode==KEY_Z: _smack_action("strike")
  elif mode=="smackdown" and e.keycode==KEY_X: _smack_action("grapple")
  elif mode=="smackdown" and e.keycode==KEY_C: _smack_action("finisher")
  elif mode=="smackdown" and e.keycode==KEY_V: _smack_action("pin")
  elif mode=="smackdown" and e.keycode==KEY_B: _smack_action("guard")
  elif mode=="smackdown" and e.keycode==KEY_N: _smack_action("dodge")
  elif mode=="metal_slug" and e.keycode==KEY_Z: _commando_fire()
  elif mode=="tata_city" and city_shop_open and e.keycode==KEY_1: _city_shop_purchase(0)
  elif mode=="tata_city" and city_shop_open and e.keycode==KEY_2: _city_shop_purchase(1)
  elif mode=="tata_city" and city_shop_open and e.keycode==KEY_3: _city_shop_purchase(2)
  elif mode=="tata_city" and city_shop_open and (e.keycode==KEY_ESCAPE or e.keycode==KEY_Z): city_shop_open=false
  elif mode=="tata_city" and e.keycode==KEY_Z: _city_action()
  elif mode=="tata_city" and e.keycode==KEY_X: _city_fire()
  elif mode=="tata_city" and e.keycode==KEY_C: _city_disguise()
  elif mode=="metal_slug" and e.keycode==KEY_X: _commando_grenade()
  elif mode=="metal_slug" and (e.keycode==KEY_SPACE or e.keycode==KEY_UP): _commando_jump()
  elif mode=="tetris":
   if e.keycode==KEY_LEFT: _tetris_move(-1)
   elif e.keycode==KEY_RIGHT: _tetris_move(1)
   elif e.keycode==KEY_DOWN: _tetris_soft_drop()
   elif e.keycode==KEY_UP or e.keycode==KEY_X: _tetris_rotate()
   elif e.keycode==KEY_SPACE: _tetris_hard_drop()
   elif e.keycode==KEY_C: tetris_skin=(tetris_skin+1)%4
   elif e.keycode==KEY_P or e.keycode==KEY_ESCAPE: game_paused=true; _save_game()
  elif mode=="football" and e.keycode==KEY_Z: _football_kick(0.72)
  elif mode=="football" and e.keycode==KEY_X: _football_kick(1.0)
  elif e.keycode==KEY_ESCAPE: _handle_back_request()

 if e is InputEventScreenTouch:
  var p=_to_game_pos(e.position)
  if e.pressed:
   if exit_confirm_visible:
    _exit_confirm_click(p)
    return
   if game_paused:
    _pause_menu_click(p)
    return
   if mode=="menu":
    if p.y>=450 and p.y<=505 and p.x>=55 and p.x<=215 and not resume_snapshot.is_empty():
     _resume_game()
    elif p.x>790 and p.y<115:
     shop_return_mode="menu"
     mode="shop"
    elif p.y>=150 and p.y<=420:
     menu_swipe_start=p
     menu_swipe_active=true
   elif mode=="game_select":
    if p.y>=340 and p.y<=410 and p.x>=300 and p.x<=660:
     if menu_selected_game==7:
      mode="cards"
     elif menu_selected_game==8:
      _start("wild")
     elif not resume_snapshot.is_empty() and menu_selected_game<7 and str(resume_snapshot.get("mode",""))==["adventure","snake","breaker","football","moto","chess","pet"][menu_selected_game]:
      _resume_game()
     elif menu_selected_game==5:
      mode="chess_select"
     else:
      _start_selected_game()
    elif (p.y>=420 and p.y<=490 and p.x>=300 and p.x<=660) or (p.y>=35 and p.y<=95 and p.x>=35 and p.x<=200):
     mode="menu"
   elif mode=="tetris_setup":
    if p.x>=35 and p.x<=200 and p.y>=35 and p.y<=95: mode="game_select"
    elif p.y>=165 and p.y<=285: tetris_difficulty=0 if p.x<355 else (1 if p.x<615 else 2)
    elif p.y>=310 and p.y<=375: tetris_skin=(tetris_skin+1)%4
    elif p.y>=420 and p.y<=490 and p.x>=300 and p.x<=660: _start_tetris()
   elif mode=="tetris":
    if p.x>=20 and p.x<=124 and p.y>=52 and p.y<=86: game_paused=true; _save_game()
    elif p.x>=730 and p.y>=150 and p.y<=310: _tetris_rotate()
    elif p.x>=790 and p.y>330: _tetris_hard_drop()
    elif p.x>=610 and p.y>330: _tetris_soft_drop()
    elif p.x<155 and p.y>350: _tetris_move(-1)
    elif p.x<290 and p.y>350: _tetris_move(1)
    elif p.x>790 and p.y<110: tetris_skin=(tetris_skin+1)%4
   elif mode=="chess_select":
    if p.y>=420 and p.y<=495 and p.x>=300 and p.x<=660:
     mode="game_select"
    elif p.y>180 and p.y<390:
     chess_difficulty="Mudah" if p.x<355 else ("Medium" if p.x<615 else "Sulit")
     _start_chess()
   elif mode=="chess":
    if p.x>=20 and p.x<=124 and p.y>=52 and p.y<=86:
     game_paused=true
     _save_game()
    elif chess_game_over: _end_screen_click(p)
    else: _chess_click(p)
   elif mode=="game_select":
    if p.y>=340 and p.y<=410 and p.x>=300 and p.x<=660:
     if menu_selected_game==7:
      mode="cards"
     elif not resume_snapshot.is_empty() and str(resume_snapshot.get("mode",""))==["adventure","snake","breaker","football","moto","chess","pet"][menu_selected_game]:
      _resume_game()
     elif menu_selected_game==5:
      mode="chess_select"
     else:
      _start_selected_game()
    elif (p.y>=420 and p.y<=490 and p.x>=300 and p.x<=660) or (p.y>=35 and p.y<=95 and p.x>=35 and p.x<=200):
     mode="menu"
   elif mode=="cards":
    _cards_click(p)
   elif mode=="blackjack":
    _blackjack_click(p)
   elif mode=="high_card":
    if p.x<150 and p.y<100: mode="cards"
    elif high_card_revealed:
     if p.y>=410 and p.y<=490 and p.x>=250 and p.x<=470: _high_card_start()
     elif p.y>=410 and p.y<=490 and p.x>=490 and p.x<=710: mode="cards"
    elif p.y>=410 and p.y<=490 and p.x>=350 and p.x<=610: _high_card_reveal()
   elif mode=="solitaire":
    _sol_click(p)
   elif mode=="poker":
    _poker_click(p)
   elif mode=="baccarat":
    _baccarat_click(p)
   elif mode=="crazy_eights":
    _crazy_click(p)
   elif mode=="capsa":
    _capsa_click(p)
   elif mode=="shop":
    _shop_click(p)
   elif mode=="tetris_setup":
    if p.x>=35 and p.x<=200 and p.y>=35 and p.y<=95: mode="game_select"
    elif p.y>=165 and p.y<=285: tetris_difficulty=0 if p.x<355 else (1 if p.x<615 else 2)
    elif p.y>=310 and p.y<=375: tetris_skin=(tetris_skin+1)%4
    elif p.y>=420 and p.y<=490 and p.x>=300 and p.x<=660: _start_tetris()
   elif mode=="tetris":
    if p.x>=20 and p.x<=124 and p.y>=52 and p.y<=86: game_paused=true; _save_game()
    elif p.x>=730 and p.y>=150 and p.y<=310: _tetris_rotate()
    elif p.x>=790 and p.y>330: _tetris_hard_drop()
    elif p.x>=610 and p.y>330: _tetris_soft_drop()
    elif p.x<155 and p.y>350: _tetris_move(-1)
    elif p.x<290 and p.y>350: _tetris_move(1)
    elif p.x>790 and p.y<110: tetris_skin=(tetris_skin+1)%4
   elif mode=="tata_city":
    if city_shop_open:
     _city_shop_click(p)
    elif p.x>=20 and p.x<=124 and p.y>=52 and p.y<=86: game_paused=true; _save_game()
    elif _city_shop_from_tap(p)>=0:
     city_shop_index=_city_shop_from_tap(p)
     city_shop_open=true
     city_message="SELAMAT DATANG DI "+["TOKO SEPEDA","BENGKEL SEPEDA","TOKO MOTOR","BENGKEL MOTOR","RESTORAN","MINIMARKET","SUPERMARKET"][city_shop_index]
    elif p.x>760 and p.y>350: _city_fire()
    elif p.x>660 and p.y>350: _city_disguise()
    elif p.x>510 and p.y>350: _city_action()
    elif p.x<280 and p.y>330: joystick_touch=e.index; _move_analog(p)
   elif mode=="metal_slug":
    if p.x>=20 and p.x<=124 and p.y>=52 and p.y<=86:
     game_paused=true
     _save_game()
    elif p.x<280 and p.y>330:
     joystick_touch=e.index
     _move_analog(p)
    elif p.x>790 and p.y>350:
     commando_grenade_touch=e.index
     _commando_grenade()
    elif p.x>620 and p.y>330:
     commando_fire_touch=e.index
     _commando_fire()
    elif p.x>390 and p.y>330:
     commando_jump_touch=e.index
     _commando_jump()
   elif mode=="smack_finish":
     if p.y>=320 and p.y<=390 and p.x>=270 and p.x<=470:
      if smack_tournament and smack_winner and smack_tournament_match<3: _advance_smack_tournament()
      else: _start_smack_tournament()
     elif p.y>=320 and p.y<=390 and p.x>=490 and p.x<=700:
      smack_tournament=false
      smack_tournament_match=0
      mode="menu"
   elif mode=="over" or mode=="win" or mode=="race_finish":
    _end_screen_click(p)
   elif mode=="pet":
    _pet_click(p)
   elif mode=="wild":
    _wild_click(p)
   elif mode=="snake":
    if p.x>=20 and p.x<=124 and p.y>=52 and p.y<=86:
     game_paused=true
     _save_game()
    else:
     snake_touch_index=e.index
     snake_touch_start=p
   elif mode=="smack_character_select":
    _smack_character_select_click(p)
   elif mode=="smackdown":
    if p.x>=20 and p.x<=124 and p.y>=52 and p.y<=86: game_paused=true
    elif p.x<280 and p.y>330:
     joystick_touch=e.index
     _move_analog(p)
    elif p.x>810 and p.y>350: _smack_action("finisher")
    elif p.x>700 and p.y>350: _smack_action("pin")
    elif p.x>585 and p.y>350: _smack_action("grapple")
    elif p.x>470 and p.y>350: _smack_action("strike")
    elif p.x>350 and p.y>350: _smack_action("dodge")
    elif p.x>270 and p.y>350: _smack_action("guard")
   elif mode=="adventure" or mode=="breaker" or mode=="football" or mode=="moto":
    if p.x>=20 and p.x<=124 and p.y>=52 and p.y<=86:
     game_paused=true
     _save_game()
    elif mode=="moto" and p.x<280 and p.y>330:
     joystick_touch=e.index
     _move_analog(p)
    elif mode=="moto" and p.x>790 and p.y>350:
     race_gas_touch=e.index
     race_gas=true
    elif mode=="moto" and p.x>610 and p.x<=790 and p.y>350:
     race_brake_touch=e.index
     race_brake=true
    elif p.x<280 and p.y>330:
     joystick_touch=e.index
     _move_analog(p)
    elif mode=="adventure" and p.x>815 and p.x<925 and p.y>125 and p.y<225:
     _ultimate()
    elif mode=="adventure" and p.y<100 and p.x>820:
     shop_return_mode="adventure"
     mode="shop"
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
   if mode=="menu" and menu_swipe_active:
    _handle_menu_gesture(p)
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
  # Android can emit a mouse event for the same physical touch.
  # Ignore emulated mouse input to prevent launching another game after exiting.
  if e.device==InputEvent.DEVICE_ID_EMULATION:
   return
  var p=_to_game_pos(e.position)
  if e.pressed:
   if exit_confirm_visible:
    _exit_confirm_click(p)
    return
   if game_paused:
    _pause_menu_click(p)
    return
   if mode=="menu":
    if p.y>=450 and p.y<=505 and p.x>=55 and p.x<=215 and not resume_snapshot.is_empty():
     _resume_game()
    elif p.x>790 and p.y<115:
     shop_return_mode="menu"
     mode="shop"
    elif p.y>=150 and p.y<=420:
     menu_swipe_start=p
     menu_swipe_active=true
   elif mode=="shop":
    _shop_click(p)
   elif mode=="smack_finish":
    if p.y>=320 and p.y<=390 and p.x>=270 and p.x<=470:
     if smack_tournament and smack_winner and smack_tournament_match<3: _advance_smack_tournament()
     else: _start_smack_tournament()
    elif p.y>=320 and p.y<=390 and p.x>=490 and p.x<=700:
     smack_tournament=false
     smack_tournament_match=0
     mode="menu"
   elif mode=="smackdown":
    if p.x>=20 and p.x<=124 and p.y>=52 and p.y<=86: game_paused=true
    elif p.x<280 and p.y>330:
     joystick_touch=-2
     _move_analog(p)
    elif p.x>805 and p.y>350: _smack_action("finisher")
    elif p.x>655 and p.y>350: _smack_action("pin")
    elif p.x>500 and p.y>350: _smack_action("grapple")
    elif p.x>350 and p.y>350: _smack_action("strike")
   elif mode=="over" or mode=="win" or mode=="race_finish":
    _end_screen_click(p)
   elif mode=="pet":
    _pet_click(p)
   elif mode=="snake":
    if p.x>=20 and p.x<=124 and p.y>=52 and p.y<=86:
     game_paused=true
     _save_game()
    else:
     snake_touch_index=-2
     snake_touch_start=p
   elif mode=="tetris_setup":
    if p.x>=35 and p.x<=200 and p.y>=35 and p.y<=95: mode="game_select"
    elif p.y>=165 and p.y<=285: tetris_difficulty=0 if p.x<355 else (1 if p.x<615 else 2)
    elif p.y>=310 and p.y<=375: tetris_skin=(tetris_skin+1)%4
    elif p.y>=420 and p.y<=490 and p.x>=300 and p.x<=660: _start_tetris()
   elif mode=="tetris":
    if p.x>=20 and p.x<=124 and p.y>=52 and p.y<=86: game_paused=true; _save_game()
    elif p.x>=730 and p.y>=150 and p.y<=310: _tetris_rotate()
    elif p.x>=790 and p.y>330: _tetris_hard_drop()
    elif p.x>=610 and p.y>330: _tetris_soft_drop()
    elif p.x<155 and p.y>350: _tetris_move(-1)
    elif p.x<290 and p.y>350: _tetris_move(1)
    elif p.x>790 and p.y<110: tetris_skin=(tetris_skin+1)%4
   elif mode=="chess_select":
    if p.y>=420 and p.y<=495 and p.x>=300 and p.x<=660:
     mode="game_select"
    elif p.y>180 and p.y<390:
     chess_difficulty="Mudah" if p.x<355 else ("Medium" if p.x<615 else "Sulit")
     _start_chess()
   elif mode=="chess":
    if p.x>=20 and p.x<=124 and p.y>=52 and p.y<=86:
     game_paused=true
     _save_game()
    elif chess_game_over: _end_screen_click(p)
    else: _chess_click(p)
   elif mode=="adventure" or mode=="breaker" or mode=="football" or mode=="moto":
    if p.x>=20 and p.x<=124 and p.y>=52 and p.y<=86:
     game_paused=true
     _save_game()
    elif mode=="moto" and p.x<280 and p.y>330:
     joystick_touch=-2
     _move_analog(p)
    elif mode=="moto" and p.x>790 and p.y>350:
     race_gas_touch=-2
     race_gas=true
    elif mode=="moto" and p.x>610 and p.x<=790 and p.y>350:
     race_brake_touch=-2
     race_brake=true
    elif p.x<280 and p.y>330:
     joystick_touch=-2
     _move_analog(p)
    elif mode=="adventure" and p.x>815 and p.x<925 and p.y>125 and p.y<225:
     _ultimate()
    elif mode=="adventure" and p.y<100 and p.x>820:
     shop_return_mode="adventure"
     mode="shop"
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
   if mode=="menu" and menu_swipe_active:
    _handle_menu_gesture(p)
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

func _resume_game():
 if resume_snapshot.is_empty(): return
 var data=resume_snapshot
 mode=str(data.get("mode","menu"))
 score=int(data.get("score",0))
 game_paused=false
 if mode=="adventure":
  adventure_level=clampi(int(data.get("level",adventure_unlocked_level)),1,30)
  _load_adventure_level()
  player=data.get("player",player)
  vel=data.get("vel",Vector2.ZERO)
  adventure_lives=int(data.get("lives",5))
  adventure_checkpoint=data.get("checkpoint",player)
  platforms=data.get("platforms",platforms)
  coins=data.get("coins",coins)
  diamonds=data.get("diamonds",diamonds)
  bamboo=data.get("bamboo",bamboo)
  adventure_enemies=data.get("enemies",adventure_enemies)
  adventure_zone=str(data.get("zone",adventure_zone))
  water_time=float(data.get("water_time",0.0))
  adventure_double_jump_used=bool(data.get("double_jump_used",false))
  adventure_invulnerable=float(data.get("invulnerable",0.0))
  ultimate_cooldown=float(data.get("ultimate_cooldown",0.0))
  attack_cooldown=float(data.get("attack_cooldown",0.0))
 elif mode=="snake":
  snake=data.get("snake",snake)
  dir=data.get("dir",Vector2i.RIGHT)
  food=data.get("food",food)
  tick=float(data.get("tick",0.0))
 elif mode=="breaker":
  ball=data.get("ball",ball)
  ballv=data.get("ballv",ballv)
  paddle=float(data.get("paddle",paddle))
  bricks=data.get("bricks",bricks)
 elif mode=="football":
  football_player=data.get("football_player",football_player)
  football_enemy=data.get("football_enemy",football_enemy)
  football_ball=data.get("football_ball",football_ball)
  football_ballv=data.get("football_ballv",football_ballv)
  football_score=data.get("football_score",football_score)
  football_time=float(data.get("football_time",90.0))
 elif mode=="pet":
  pet_hatched=bool(data.get("pet_hatched",pet_hatched))
  pet_name=str(data.get("pet_name",pet_name))
  pet_hunger=float(data.get("pet_hunger",pet_hunger))
  pet_happiness=float(data.get("pet_happiness",pet_happiness))
  pet_energy=float(data.get("pet_energy",pet_energy))
  pet_clean=float(data.get("pet_clean",pet_clean))
  pet_age=float(data.get("pet_age",pet_age))
 elif mode=="chess":
  chess_board=data.get("chess_board",chess_board)
  chess_turn=str(data.get("chess_turn","w"))
  chess_difficulty=str(data.get("chess_difficulty","Mudah"))
  chess_status=str(data.get("chess_status","Giliran Anda"))
  chess_game_over=bool(data.get("chess_game_over",false))
  chess_selected=Vector2i(-1,-1)
  chess_legal_moves=[]
 elif mode=="wild":
  wild_player=data.get("wild_player",Vector2(475,270))
  wild_wood=int(data.get("wild_wood",wild_wood))
  wild_stone=int(data.get("wild_stone",wild_stone))
  wild_fish=int(data.get("wild_fish",wild_fish))
  wild_seeds=int(data.get("wild_seeds",wild_seeds))
  wild_food=int(data.get("wild_food",wild_food))
  wild_house_level=int(data.get("wild_house_level",wild_house_level))
  wild_chickens=int(data.get("wild_chickens",wild_chickens))
  wild_cows=int(data.get("wild_cows",wild_cows))
  wild_crop_stage=float(data.get("wild_crop_stage",wild_crop_stage))
  wild_day=int(data.get("wild_day",wild_day))
  wild_weather=str(data.get("wild_weather",wild_weather))
  wild_hunger=float(data.get("wild_hunger",wild_hunger))
  wild_health=float(data.get("wild_health",wild_health))
  wild_meat=int(data.get("wild_meat",wild_meat))
  wild_hide=int(data.get("wild_hide",wild_hide))
  wild_pickaxe=bool(data.get("wild_pickaxe",wild_pickaxe))
  wild_ore=int(data.get("wild_ore",wild_ore))
  wild_in_cave=bool(data.get("wild_in_cave",false))
 elif mode=="moto":
  race_x=float(data.get("race_x",480.0))
  race_speed=float(data.get("race_speed",210.0))
  race_distance=float(data.get("race_distance",0.0))
  race_lap=int(data.get("race_lap",1))
  race_rivals=data.get("race_rivals",[])
  race_spawn=float(data.get("race_spawn",0.0))
 analog_axis=Vector2.ZERO
 joystick_touch=-1
 left=false
 right=false
 jump=false
 queue_redraw()

func _commando_start():
 commando_world_x=180.0
 commando_camera=0.0
 commando_player_y=390.0
 commando_vy=0.0
 commando_grounded=true
 commando_facing=1.0
 commando_health=100.0
 commando_ammo=120
 commando_grenades=5
 commando_fire_timer=0.0
 commando_grenade_timer=0.0
 commando_spawn_timer=1.0
 commando_boss_hp=0.0
 commando_boss_active=false
 commando_boss_defeated=false
 commando_enemies=[]
 commando_bullets=[]
 commando_enemy_bullets=[]
 commando_grenade_list=[]
 commando_explosions=[]
 commando_pickups=[]
 commando_message="MISI 01 • TEMBUS GARIS PERTAHANAN"

func _commando_fire():
 if commando_ammo<=0 or commando_fire_timer>0.0: return
 commando_ammo-=1
 commando_fire_timer=0.16
 commando_bullets.append({"pos":Vector2(commando_world_x+commando_facing*28.0,commando_player_y-42),"vel":Vector2(commando_facing*760.0,0),"life":1.2})
 if commando_boss_active and commando_facing>0.0:
  commando_boss_hp=maxf(0.0,commando_boss_hp-1.0)

func _commando_grenade():
 if commando_grenades<=0 or commando_grenade_timer>0.0: return
 commando_grenades-=1
 commando_grenade_timer=0.7
 commando_grenade_list.append({"pos":Vector2(commando_world_x+commando_facing*20.0,commando_player_y-55),"vel":Vector2(commando_facing*330.0,-360.0),"life":1.0})


func _city_start():
 mode="tata_city"
 city_player=Vector2(470,270)
 city_car=Vector2(590,285)
 city_bike_pos=Vector2(520,330)
 city_motor_pos=Vector2(700,330)
 city_boat_pos=Vector2(2050,270)
 city_vehicle_type="car"
 city_fishing_cooldown=0.0
 city_camera=Vector2.ZERO
 city_in_car=false
 city_car_speed=0.0
 city_health=100.0
 city_mission=0
 city_mission_done=false
 city_police.clear()
 city_traffic.clear()
 city_pedestrians.clear()
 for n in range(12):
  city_pedestrians.append({"pos":Vector2(90.0+float(n)*145.0,105.0+float(n%3)*185.0),"dir":1.0 if n%2==0 else -1.0,"speed":float(18+n%4*7),"phase":float(n)*0.7})
 for n in range(8):
  city_traffic.append({"pos":Vector2(180.0+float(n)*205.0,[36.0,226.0,416.0][n%3]),"dir":1.0 if n%2==0 else -1.0,"speed":float(75+n%4*18),"color":[Color("#d6a64b"),Color("#4b9ca4"),Color("#8995b0"),Color("#d16d59")][n%4]})
 city_wanted=0
 city_escape_timer=0.0
 city_disguise_timer=0.0
 city_disguise_cooldown=0.0
 city_target=Vector2(760,115)
 city_bullets.clear()
 city_fire_cooldown=0.0
 city_message="MISI 1: AMBIL MOBIL DI JALAN"
 city_time=0.0
 score=0

func _city_near_shop()->int:
 if city_in_car: return -1
 var shop_fronts=[Vector2(157,195),Vector2(377,195),Vector2(597,195),Vector2(817,195),Vector2(1037,195),Vector2(1257,195),Vector2(1477,195)]
 for i in range(shop_fronts.size()):
  if city_player.distance_to(shop_fronts[i])<88.0:
   return i
 return -1

func _city_shop_from_tap(p:Vector2)->int:
 if city_in_car: return -1
 var world_point=p+city_camera
 var shop_fronts=[Vector2(157,195),Vector2(377,195),Vector2(597,195),Vector2(817,195),Vector2(1037,195),Vector2(1257,195),Vector2(1477,195)]
 for i in range(shop_fronts.size()):
  # Tap the visible storefront/sign area; no need to stand beside the action button.
  var storefront=Rect2(shop_fronts[i].x-55.0,125.0,110.0,65.0)
  if storefront.has_point(world_point):
   return i
 return -1

func _city_shop_click(p:Vector2):
 if p.x>=865.0 and p.y<=90.0:
  city_shop_open=false
  city_message="KELUAR DARI TOKO"
 elif p.x>=700.0 and p.y>=225.0 and p.y<=295.0:
  _city_shop_purchase(0)
 elif p.x>=700.0 and p.y>295.0 and p.y<=365.0:
  _city_shop_purchase(1)
 elif p.x>=700.0 and p.y>365.0 and p.y<=435.0:
  _city_shop_purchase(2)

func _city_shop_purchase(option:int):
 if city_shop_index<0: return
 if option==2:
  city_shop_open=false
  city_message="TERIMA KASIH SUDAH BERBELANJA"
  return
 var shop=city_shop_index
 if shop==0:
  if city_bike_owned:
   city_message="SEPEDA SUDAH DIMILIKI"
  elif coins_wallet>=180:
   coins_wallet-=180
   city_bike_owned=true
   city_message="SEPEDA BARU BERHASIL DIBELI!"
  else: city_message="KOIN KURANG! BUTUH 180"
 elif shop==1 or shop==3:
  var cost=45 if option==0 else 70
  if coins_wallet>=cost:
   coins_wallet-=cost
   city_health=minf(100.0,city_health+35.0)
   city_parts+=1
   city_message="SERVIS SELESAI! KENDARAAN LEBIH SEHAT"
  else: city_message="BIAYA SERVIS %d KOIN"%cost
 elif shop==2:
  if city_motor_owned:
   city_message="MOTOR SUDAH DIMILIKI"
  elif coins_wallet>=320:
   coins_wallet-=320
   city_motor_owned=true
   city_message="MOTOR BARU BERHASIL DIBELI!"
  else: city_message="KOIN KURANG! BUTUH 320"
 elif shop==4:
  if coins_wallet>=20:
   coins_wallet-=20
   city_food+=2
   city_health=minf(100.0,city_health+12.0)
   city_message="MAKANAN DIBELI! HP BERTAMBAH"
  else: city_message="KOIN KURANG! BUTUH 20"
 elif shop==5:
  if coins_wallet>=25:
   coins_wallet-=25
   city_food+=3
   city_message="BELANJA MINIMARKET BERHASIL"
  else: city_message="KOIN KURANG! BUTUH 25"
 else:
  if coins_wallet>=60:
   coins_wallet-=60
   city_food+=8
   city_parts+=1
   city_message="BELANJA SUPERMARKET BERHASIL"
  else: city_message="KOIN KURANG! BUTUH 60"
 _save_game()

func _city_action():
 if city_shop_open:
  city_shop_open=false
  city_message="KELUAR DARI TOKO"
  return
 var nearby_shop=_city_near_shop()
 if nearby_shop>=0:
  city_shop_index=nearby_shop
  city_shop_open=true
  city_message="SELAMAT DATANG!"
  return
 if not city_in_car and city_bike_owned and city_player.distance_to(city_bike_pos)<72.0:
  city_car=city_bike_pos
  city_vehicle_type="bike"
  city_car_heading=Vector2.RIGHT
  city_in_car=true
  city_message="SEPEDA DIGUNAKAN! KAYUH UNTUK BERKELILING"
 elif not city_in_car and city_motor_owned and city_player.distance_to(city_motor_pos)<72.0:
  city_car=city_motor_pos
  city_vehicle_type="motorcycle"
  city_car_heading=Vector2.RIGHT
  city_in_car=true
  city_message="MOTOR DINYALAKAN! SIAP MENJELAJAH"
 elif not city_in_car and city_player.distance_to(city_boat_pos)<78.0:
  city_car=city_boat_pos
  city_vehicle_type="boat"
  city_car_heading=Vector2.RIGHT
  city_in_car=true
  city_message="NAIK PERAHU! JELAJAHI SUNGAI TATA"
 elif not city_in_car and city_player.distance_to(Vector2(1885.0,350.0))<72.0:
  if city_fish_count>0:
   var sold=city_fish_count
   var earnings=sold*18
   city_fish_count=0
   coins_wallet+=earnings
   city_message="PASAR IKAN: %d IKAN TERJUAL • +%d KOIN"%[sold,earnings]
   _save_game()
  else:
   city_message="PASAR IKAN: BELUM ADA HASIL TANGKAPAN"
 elif not city_in_car and city_player.x>=1590.0 and city_player.x<=1625.0 and city_player.y>=215.0 and city_player.y<=300.0 and city_fishing_cooldown<=0.0:
  city_fishing_cooldown=3.0
  var caught=randi_range(1,3)
  city_fish_count+=caught
  coins_wallet+=caught*5
  city_message="MEMANCING DI DERMAGA! +%d IKAN • +%d KOIN"%[caught,caught*5]
  _save_game()
 elif not city_in_car and city_player.distance_to(city_car)<90.0:
  city_vehicle_type="car"
  city_in_car=true
  city_player=city_car
  city_message="MOBIL DIAMBIL! ANTARKAN KE TITIK KUNING"
 elif city_in_car and city_vehicle_type=="car" and city_car.distance_to(city_target)<95.0:
  if city_mission==0:
   city_mission=1
   city_wanted=2
   city_police.clear()
   for n in range(3):
    city_police.append({"pos":city_car+Vector2(-300.0-float(n)*90.0,-100.0+float(n)*70.0),"hp":3})
   city_target=Vector2(1320,350)
   city_message="MISI 2: KALAHKAN POLISI YANG MENGEJAR!"
   coins_wallet+=100
   points_wallet+=50
   score+=500
  elif city_mission==2:
   city_mission=3
   city_message="MISI SELESAI! GARASI BERHASIL DICAPAI"
   coins_wallet+=200
   points_wallet+=100
   score+=1000
   _save_game()
  else:
   city_message="SEMUA MISI SELESAI! KOTA BEBAS DIJELAJAHI"
 elif city_in_car:
  city_in_car=false
  city_player=city_car
  city_car_speed=0.0
  city_message="KAMU TURUN DARI "+("SEPEDA" if city_vehicle_type=="bike" else ("MOTOR" if city_vehicle_type=="motorcycle" else "KENDARAAN"))
 else:
  city_message="DEKATI MOBIL MERAH UNTUK MASUK"

func _city_disguise():
 if city_in_car:
  city_message="TURUN DARI KENDARAAN UNTUK MENYAMAR"
  return
 if city_disguise_cooldown>0.0:
  city_message="PENYAMARAN SIAP DALAM %d DETIK"%int(ceil(city_disguise_cooldown))
  return
 city_disguise_timer=30.0
 city_disguise_cooldown=60.0
 city_message="MENYAMAR! POLISI SULIT MENGENALI SELAMA 30 DETIK"

func _city_fire():
 if city_fire_cooldown>0.0: return
 city_fire_cooldown=0.24
 city_shot_flash=0.10
 var aim=Vector2(city_player_facing,0.0)
 if city_in_car:
  aim=city_car_heading.normalized()
 elif not city_police.is_empty():
  var nearest=city_police[0]
  var nearest_distance=city_player.distance_to(nearest.pos)
  for cop in city_police:
   var d=city_player.distance_to(cop.pos)
   if d<nearest_distance:
    nearest= cop
    nearest_distance=d
  if nearest_distance<620.0:
   aim=(nearest.pos+Vector2(0,-10)-city_player-Vector2(0,-8)).normalized()
 if aim.length()<0.1: aim=Vector2(city_player_facing,0.0)
 if absf(aim.x)>0.15: city_player_facing=signf(aim.x)
 city_bullets.append({"pos":city_player+Vector2(0,-8)+aim*17.0,"vel":aim*760.0,"life":1.15})
 city_message="BIDIKAN KE POLISI" if not city_police.is_empty() and not city_in_car else "TEMBAKAN"

func _city_blocked(world_pos:Vector2)->bool:
 # The expanded beach and river approach are open terrain, not building collision.
 if world_pos.x>=1840.0: return false
 # Buildings are solid; keep a small body margin so the player cannot clip through walls.
 for bx in range(-1,9):
  for by in range(3):
   # Some residential lots are deliberately open parks rather than buildings.
   var is_park_lot=by>0 and posmod(bx*2+by,4)==0
   if is_park_lot: continue
   var wall=Rect2(float(bx)*220.0+105.0-9.0,float(by)*190.0+80.0-9.0,122.0,118.0)
   if wall.has_point(world_pos):
    return true
 return false

func _city_update(dt):
 city_time+=dt
 city_fire_cooldown=maxf(0.0,city_fire_cooldown-dt)
 city_shot_flash=maxf(0.0,city_shot_flash-dt)
 city_disguise_timer=maxf(0.0,city_disguise_timer-dt)
 city_disguise_cooldown=maxf(0.0,city_disguise_cooldown-dt)
 city_fishing_cooldown=maxf(0.0,city_fishing_cooldown-dt)
 var axis=analog_axis if joystick_touch!=-1 else Vector2(Input.get_axis("ui_left","ui_right"),Input.get_axis("ui_up","ui_down"))
 if left: axis.x=-1
 if right: axis.x=1
 city_player_moving=not city_in_car and axis.length()>0.12
 if city_in_car:
  if axis.length()>0.12:
   var throttle=clampf(axis.length(),0.0,1.0)
   var vehicle_max_speed=145.0
   if city_vehicle_type=="bike": vehicle_max_speed=78.0
   elif city_vehicle_type=="motorcycle": vehicle_max_speed=178.0
   elif city_vehicle_type=="boat": vehicle_max_speed=112.0
   city_car_speed=move_toward(city_car_speed,vehicle_max_speed*throttle,190.0*dt)
   var desired_heading=axis.normalized()
   city_car_heading=city_car_heading.lerp(desired_heading,clampf(4.5*dt,0.0,1.0)).normalized()
   city_car+=city_car_heading*city_car_speed*2.15*dt
  else:
   city_car_speed=move_toward(city_car_speed,0.0,115.0*dt)
  var vehicle_limit=1840.0
  var vehicle_min_x=60.0
  if city_vehicle_type=="boat":
   vehicle_min_x=1983.0
   vehicle_limit=2125.0
  city_car=Vector2(clampf(city_car.x,vehicle_min_x,vehicle_limit),clampf(city_car.y,70,470))
  city_player=city_car
 else:
  city_car_speed=move_toward(city_car_speed,0.0,180.0*dt)
  if axis.length()>0.12 and absf(axis.x)>0.2: city_player_facing=signf(axis.x)
  var walking_speed=190.0
  if city_player.x>=1968.0:
   walking_speed=105.0
   if city_player.x<1983.0 and axis.length()>0.12: city_message="MENDEKATI TEPI SUNGAI"
   elif city_player.x>=1983.0 and axis.length()>0.12: city_message="KAMU SEDANG MENYUSURI AIR SUNGAI"
  var movement=axis.normalized()*walking_speed*dt
  var candidate_x=Vector2(clampf(city_player.x+movement.x,60,2125),city_player.y)
  if not _city_blocked(candidate_x):
   city_player.x=candidate_x.x
  var candidate_y=Vector2(city_player.x,clampf(city_player.y+movement.y,70,470))
  if not _city_blocked(candidate_y):
   city_player.y=candidate_y.y
  if axis.length()>0.12:
   city_walk_phase+=dt*10.5*clampf(axis.length(),0.0,1.0)
 city_camera=Vector2(clampf(city_player.x-480,0,1165),clampf(city_player.y-270,-20,40))
 for traffic in city_traffic:
  var traffic_speed=traffic.speed
  if not city_in_car:
   var player_ahead=(city_player.x-traffic.pos.x)*traffic.dir
   if absf(city_player.y-traffic.pos.y)<46.0 and player_ahead>8.0 and player_ahead<112.0:
    traffic_speed=0.0
  traffic.pos.x+=traffic.dir*traffic_speed*dt
  if traffic.pos.x>2160.0: traffic.pos.x=-40.0
  elif traffic.pos.x< -50.0: traffic.pos.x=2150.0
  if city_in_car and city_car.distance_to(traffic.pos)<40.0:
   city_car-=city_car_heading*(90.0+city_car_speed)*dt
   city_car_speed=move_toward(city_car_speed,0.0,260.0*dt)
   city_health=maxf(0.0,city_health-5.0*dt)
   city_message="TABRAKAN! KENDARAAN MELAMBAT"
 for pedestrian in city_pedestrians:
  pedestrian.pos.x+=pedestrian.dir*pedestrian.speed*dt
  pedestrian.phase+=dt*5.0
  if pedestrian.pos.x>1770.0: pedestrian.pos.x=-20.0
  elif pedestrian.pos.x< -30.0: pedestrian.pos.x=1760.0
 for i in range(city_bullets.size()-1,-1,-1):
  var bullet=city_bullets[i]
  bullet.pos+=bullet.vel*dt
  bullet.life-=dt
  var hit=false
  for j in range(city_police.size()-1,-1,-1):
   if bullet.pos.distance_to(city_police[j].pos+Vector2(0,-10))<31.0:
    city_police[j].hp-=1
    hit=true
    city_message="POLISI TERKENA TEMBAKAN!"
    if city_police[j].hp<=0:
     city_police.remove_at(j)
     score+=150
     coins_wallet+=10
     points_wallet+=15
    break
  if hit or bullet.life<=0.0: city_bullets.remove_at(i)
 if city_mission==1 and city_police.is_empty():
  city_mission=2
  city_wanted=0
  city_target=Vector2(1320,350)
  city_message="POLISI LENGAH! ANTARKAN MOBIL KE GARASI HIJAU"
 var nearest_cop_distance=99999.0
 for cop in city_police:
  nearest_cop_distance=minf(nearest_cop_distance,cop.pos.distance_to(city_player))
  var delta=(city_player-cop.pos)
  if delta.length()>1.0 and (city_disguise_timer<=0.0 or delta.length()<120.0):
   var chase_speed=35.0 if city_disguise_timer>0.0 else 95.0
   cop.pos+=delta.normalized()*chase_speed*dt
  if cop.pos.distance_to(city_player)<28.0 and not city_in_car:
   city_health=maxf(0.0,city_health-18.0*dt)
  if cop.pos.distance_to(city_player)<34.0 and city_in_car:
   city_health=maxf(0.0,city_health-5.0*dt)
 if city_wanted>0 and not city_police.is_empty():
  if nearest_cop_distance>320.0 or (city_disguise_timer>0.0 and nearest_cop_distance>120.0):
   city_escape_timer+=dt
  else:
   city_escape_timer=0.0
  if city_escape_timer>=90.0:
   city_police.clear()
   city_wanted=0
   city_escape_timer=0.0
   city_mission=2
   city_target=Vector2(1320,350)
   city_message="BERHASIL KABUR! POLISI BERHENTI MENGEJAR • KE GARASI HIJAU"
 elif city_wanted==0:
  city_escape_timer=0.0
 if city_health<=0:
  city_health=100
  city_police.clear()
  city_wanted=0
  city_player=Vector2(470,270)
  city_car=Vector2(590,285)
  city_in_car=false
  city_mission=0
  city_target=Vector2(760,115)
  city_message="TERTANGKAP! MISI DIULANG DARI AWAL"

func _city_draw_boat(pos:Vector2, heading:Vector2, is_player:bool):
 var angle=heading.angle() if heading.length()>0.1 else 0.0
 draw_set_transform(pos,angle,Vector2.ONE)
 # Soft, offset contact shadow makes the hull sit above the water surface.
 draw_colored_polygon(PackedVector2Array([
  Vector2(-29,-7),Vector2(20,-7),Vector2(39,2),Vector2(21,13),
  Vector2(-30,12),Vector2(-39,3)
 ]),Color(0.01,0.04,0.06,0.30))
 # Layered wake trails remain visible behind the boat as it moves.
 if is_player:
  draw_colored_polygon(PackedVector2Array([
   Vector2(-29,-7),Vector2(-51,-15),Vector2(-67,-12),Vector2(-53,-3),
   Vector2(-67,8),Vector2(-49,14),Vector2(-28,7)
  ]),Color("#b7edf0",0.26))
  draw_line(Vector2(-38,-8),Vector2(-61,-12),Color("#d6f5ed",0.58),2.0)
  draw_line(Vector2(-38,8),Vector2(-61,12),Color("#d6f5ed",0.58),2.0)
 draw_colored_polygon(PackedVector2Array([Vector2(-31,-11),Vector2(22,-11),Vector2(34,0),Vector2(22,11),Vector2(-31,11),Vector2(-24,0)]),Color("#6b4934"))
 draw_colored_polygon(PackedVector2Array([Vector2(-23,-8),Vector2(19,-8),Vector2(27,0),Vector2(19,8),Vector2(-23,8)]),Color("#c18b52"))
 draw_colored_polygon(PackedVector2Array([Vector2(-20,-7),Vector2(14,-7),Vector2(20,-2),Vector2(-20,-2)]),Color("#e0b777",0.72))
 draw_rect(Rect2(-8,-6,17,12),Color("#31566a"),true,3)
 draw_line(Vector2(-27,0),Vector2(30,0),Color("#e5c18a"),1.5)
 draw_circle(Vector2(0,0),3,Color("#f1d6a4"))
 if is_player:
  draw_arc(Vector2.ZERO,42,0,TAU,32,Color("#ffe28a"),2.0)
 draw_set_transform(Vector2.ZERO,0.0,Vector2.ONE)

func _city_draw_bike(pos:Vector2, body:Color, heading:Vector2, is_player:bool, motor:bool):
 var angle=heading.angle() if heading.length()>0.1 else 0.0
 draw_set_transform(pos,angle,Vector2.ONE)
 draw_line(Vector2(-20,0),Vector2(20,0),Color(0,0,0,0.28),11.0)
 draw_circle(Vector2(-17,0),9,Color("#101820"))
 draw_circle(Vector2(17,0),9,Color("#101820"))
 draw_circle(Vector2(-17,0),5,Color("#9caeb8"))
 draw_circle(Vector2(17,0),5,Color("#9caeb8"))
 if motor:
  draw_line(Vector2(-17,0),Vector2(-5,-5),Color("#65717c"),4.0)
  draw_line(Vector2(-5,-5),Vector2(12,-3),Color("#65717c"),4.0)
  draw_rect(Rect2(-8,-10,19,14),body,true,5)
  draw_rect(Rect2(7,-7,9,8),Color("#e9d8a5"),true,3)
  draw_line(Vector2(10,-5),Vector2(20,-12),Color("#b9c6cd"),3.0)
  draw_circle(Vector2(20,-12),3.5,Color("#fff0b0"))
  draw_circle(Vector2(-18,0),3,Color("#e65d60"))
 else:
  draw_line(Vector2(-17,0),Vector2(-4,-10),body,3.0)
  draw_line(Vector2(-4,-10),Vector2(17,0),body,3.0)
  draw_line(Vector2(-17,0),Vector2(3,0),body,3.0)
  draw_line(Vector2(3,0),Vector2(-4,-10),body,3.0)
  draw_line(Vector2(-4,-10),Vector2(0,-15),Color("#283743"),3.0)
  draw_line(Vector2(0,-15),Vector2(10,-15),Color("#283743"),3.0)
  draw_line(Vector2(-7,-12),Vector2(-14,-15),Color("#283743"),3.0)
  draw_rect(Rect2(-3,-18,13,5),Color("#25313b"),true,2)
 if is_player:
  draw_arc(Vector2.ZERO,28,0,TAU,28,Color("#ffe28a"),2.0)
 draw_set_transform(Vector2.ZERO,0.0,Vector2.ONE)

func _city_draw_car(pos:Vector2, body:Color, heading:Vector2, is_player:bool):
 var angle=0.0
 if heading.length()>0.1: angle=heading.angle()
 draw_set_transform(pos,angle,Vector2.ONE)
 # Contact shadow and four rubber wheels ground the vehicle in the scene.
 var car_shadow=PackedVector2Array()
 for shadow_point in range(24):
  var shadow_angle=float(shadow_point)*TAU/24.0
  car_shadow.append(Vector2(cos(shadow_angle)*35.0,sin(shadow_angle)*18.0)+Vector2(3,6))
 draw_colored_polygon(car_shadow,Color(0.01,0.015,0.02,0.40))
 for wheel in [Vector2(-17,-17),Vector2(17,-17),Vector2(-17,17),Vector2(17,17)]:
  draw_colored_polygon(PackedVector2Array([
   wheel+Vector2(-7,-5),wheel+Vector2(7,-5),wheel+Vector2(8,5),wheel+Vector2(-7,5)
  ]),Color("#10151a"))
  draw_line(wheel+Vector2(-3,-3),wheel+Vector2(4,3),Color("#59616a",0.7),1.2)
 # Lower sill and sculpted body shell.
 draw_colored_polygon(PackedVector2Array([
  Vector2(-29,-13),Vector2(-24,-20),Vector2(17,-21),Vector2(29,-13),
  Vector2(30,12),Vector2(22,19),Vector2(-22,19),Vector2(-30,11)
 ]),Color("#101820"))
 draw_colored_polygon(PackedVector2Array([
  Vector2(-27,-12),Vector2(-21,-18),Vector2(16,-18),Vector2(26,-11),
  Vector2(27,10),Vector2(20,16),Vector2(-20,16),Vector2(-27,9)
 ]),body.darkened(0.22))
 draw_colored_polygon(PackedVector2Array([
  Vector2(-24,-13),Vector2(-19,-17),Vector2(15,-17),Vector2(23,-10),
  Vector2(23,7),Vector2(17,13),Vector2(-19,13),Vector2(-24,7)
 ]),body)
 # Roof and windshield glass, with a visible dashboard and reflections.
 draw_colored_polygon(PackedVector2Array([
  Vector2(-14,-13),Vector2(-10,-15),Vector2(12,-15),Vector2(19,-9),
  Vector2(19,8),Vector2(13,12),Vector2(-13,12),Vector2(-19,7),
  Vector2(-19,-7)
 ]),Color("#1d3443"))
 draw_colored_polygon(PackedVector2Array([
  Vector2(-12,-12),Vector2(-8,-14),Vector2(10,-14),Vector2(16,-8),
  Vector2(16,-1),Vector2(-15,-1)
 ]),Color("#a8cbd5"))
 draw_colored_polygon(PackedVector2Array([
  Vector2(-15,1),Vector2(16,1),Vector2(16,7),Vector2(11,10),
  Vector2(-11,10),Vector2(-15,6)
 ]),Color("#587d8c"))
 draw_line(Vector2(-8,-13),Vector2(-11,-2),Color("#d9edf0",0.68),1.5)
 draw_line(Vector2(12,-12),Vector2(14,-3),Color("#e7f5f4",0.42),1.2)
 draw_line(Vector2(0,-13),Vector2(0,10),Color("#172630"),1.5)
 # Hood contour, door seam, mirrors and realistic lamp clusters.
 draw_colored_polygon(PackedVector2Array([
  Vector2(17,-11),Vector2(25,-8),Vector2(26,8),Vector2(17,11),
  Vector2(14,7),Vector2(14,-7)
 ]),body.lightened(0.16))
 draw_line(Vector2(18,-8),Vector2(24,-7),body.lightened(0.38),1.3)
 draw_line(Vector2(18,8),Vector2(24,7),body.lightened(0.30),1.3)
 draw_line(Vector2(-17,-14),Vector2(15,-14),body.lightened(0.28),1.2)
 draw_line(Vector2(-16,14),Vector2(15,14),body.darkened(0.32),1.0)
 draw_circle(Vector2(24,-10),3.0,Color("#fff2bd"))
 draw_circle(Vector2(24,10),3.0,Color("#fff2bd"))
 draw_circle(Vector2(-24,-10),2.6,Color("#e95b62"))
 draw_circle(Vector2(-24,10),2.6,Color("#e95b62"))
 draw_rect(Rect2(-17,-21,8,4),Color("#20242b"),true,2)
 draw_rect(Rect2(9,-21,8,4),Color("#20242b"),true,2)
 draw_rect(Rect2(-17,17,8,4),Color("#20242b"),true,2)
 draw_rect(Rect2(9,17,8,4),Color("#20242b"),true,2)
 draw_line(Vector2(-20,0),Vector2(-24,0),Color("#83939c",0.8),1.2)
 if is_player:
  draw_arc(Vector2.ZERO,34,0,TAU,36,Color("#ffe28a"),2.0)
  draw_colored_polygon(PackedVector2Array([Vector2(25,-12),Vector2(105,-42),Vector2(105,42),Vector2(25,12)]),Color(1.0,0.91,0.53,0.09))
 draw_set_transform(Vector2.ZERO,0.0,Vector2.ONE)

func _city_draw_person(pos:Vector2, uniform:Color, is_police:bool, facing:float, anim_phase:float=0.0, moving:bool=false, armed:bool=false):
 # Detailed 2.5D pedestrian: grounded shadow, articulated limbs and layered clothing.
 var stride=sin(anim_phase)*5.2 if moving else 0.0
 var arm_swing=sin(anim_phase+PI)*3.8 if moving else 0.0
 var shadow=PackedVector2Array()
 for i in range(24):
  var angle=float(i)*TAU/24.0
  shadow.append(pos+Vector2(cos(angle)*12.0,sin(angle)*4.8)+Vector2(2,18))
 draw_colored_polygon(shadow,Color(0.01,0.02,0.025,0.38))
 # Shoes and legs are drawn separately to avoid the old stick-figure look.
 var left_hip=pos+Vector2(-4,4)
 var right_hip=pos+Vector2(4,4)
 var left_knee=pos+Vector2(-6-stride,12)
 var right_knee=pos+Vector2(6+stride,12)
 var left_foot=pos+Vector2(-10-stride,19)
 var right_foot=pos+Vector2(10+stride,19)
 draw_line(left_hip,left_knee,Color("#26313a"),5.8)
 draw_line(left_knee,left_foot,Color("#17212a"),5.0)
 draw_line(right_hip,right_knee,Color("#18232d"),5.8)
 draw_line(right_knee,right_foot,Color("#101922"),5.0)
 draw_circle(left_knee,2.7,Color("#46515a"))
 draw_circle(right_knee,2.7,Color("#36434c"))
 draw_colored_polygon(PackedVector2Array([left_foot+Vector2(-3,-2),left_foot+Vector2(5,-2),left_foot+Vector2(7,2),left_foot+Vector2(-4,3)]),Color("#111820"))
 draw_colored_polygon(PackedVector2Array([right_foot+Vector2(-3,-2),right_foot+Vector2(5,-2),right_foot+Vector2(7,2),right_foot+Vector2(-4,3)]),Color("#0c141b"))
 # Neck and torso use multiple shaded planes and a soft clothing highlight.
 draw_line(pos+Vector2(0,-10),pos+Vector2(0,-14),Color("#a87960"),3.6)
 draw_colored_polygon(PackedVector2Array([
  pos+Vector2(-8,-10),pos+Vector2(-3,-13),pos+Vector2(4,-12),
  pos+Vector2(9,-7),pos+Vector2(8,5),pos+Vector2(3,9),
  pos+Vector2(-7,7),pos+Vector2(-10,1)
 ]),uniform.darkened(0.34))
 draw_colored_polygon(PackedVector2Array([
  pos+Vector2(-8,-10),pos+Vector2(-3,-13),pos+Vector2(1,-10),
  pos+Vector2(1,6),pos+Vector2(-7,7),pos+Vector2(-10,1)
 ]),uniform
 )
 draw_colored_polygon(PackedVector2Array([
  pos+Vector2(1,-10),pos+Vector2(5,-10),pos+Vector2(9,-7),
  pos+Vector2(8,5),pos+Vector2(3,8),pos+Vector2(1,6)
 ]),uniform.darkened(0.48))
 draw_line(pos+Vector2(-5,-8),pos+Vector2(-1,4),uniform.lightened(0.28),1.4)
 draw_line(pos+Vector2(4,-7),pos+Vector2(5,2),uniform.darkened(0.12),1.2)
 # Arms bend at the elbows; the hand position follows the walk cycle.
 var left_shoulder=pos+Vector2(-7,-7)
 var right_shoulder=pos+Vector2(7,-7)
 var left_elbow=pos+Vector2(-11-arm_swing*0.55,0)
 var right_elbow=pos+Vector2(11+arm_swing*0.55,0)
 var left_hand=pos+Vector2(-10-arm_swing,7)
 var right_hand=pos+Vector2(11+arm_swing,7)
 draw_line(left_shoulder,left_elbow,uniform.darkened(0.18),4.8)
 draw_line(left_elbow,left_hand,uniform.lightened(0.08),4.0)
 if armed:
  right_elbow=pos+Vector2(10.0*facing,-5.0)
  right_hand=pos+Vector2(16.0*facing,-7.0)
  draw_line(right_shoulder,right_elbow,uniform.darkened(0.12),5.0)
  draw_line(right_elbow,right_hand,uniform.lightened(0.10),4.2)
  draw_line(right_hand,right_hand+Vector2(10.0*facing,-1.0),Color("#252d36"),3.2)
  draw_rect(Rect2(right_hand.x+3.0*facing-1.5,right_hand.y-3,5,4),Color("#485563"),true,1)
  if city_shot_flash>0.0:
   draw_circle(right_hand+Vector2(13.0*facing,-1),4.0,Color("#ffd36a",0.9))
 else:
  draw_line(right_shoulder,right_elbow,uniform.lightened(0.12),4.8)
  draw_line(right_elbow,right_hand,uniform.darkened(0.08),4.0)
 draw_circle(left_hand,2.2,Color("#d9a782"))
 if not armed: draw_circle(right_hand,2.2,Color("#d9a782"))
 # Head has a jaw shadow, hair cap, ear and small face highlight.
 draw_circle(pos+Vector2(0,-18),7.8,Color("#8e604f"))
 draw_circle(pos+Vector2(-0.8,-19),7.2,Color("#d9a782"))
 draw_circle(pos+Vector2(-7.3,-17),2.0,Color("#b77f66"))
 draw_arc(pos+Vector2(0,-20),7.8,PI+0.08,TAU-0.08,16,Color("#302a2b"),3.6)
 draw_colored_polygon(PackedVector2Array([
  pos+Vector2(-7,-22),pos+Vector2(-4,-27),pos+Vector2(2,-28),
  pos+Vector2(7,-24),pos+Vector2(5,-21),pos+Vector2(-2,-23)
 ]),Color("#25252a"))
 draw_circle(pos+Vector2(3.0*facing,-18),1.15,Color("#25212a"))
 draw_line(pos+Vector2(2.0*facing,-14),pos+Vector2(5.0*facing,-13),Color("#70443b"),1.2)
 draw_circle(pos+Vector2(-2,-22),1.8,Color("#f1c5a4",0.52))
 if is_police:
  draw_colored_polygon(PackedVector2Array([
   pos+Vector2(-9,-26),pos+Vector2(-5,-30),pos+Vector2(4,-30),
   pos+Vector2(9,-26),pos+Vector2(8,-23),pos+Vector2(-8,-23)
  ]),Color("#202a42"))
  draw_line(pos+Vector2(-7,-25),pos+Vector2(7,-25),Color("#7187a5"),1.2)
  var flash=Color("#ff5267") if int(city_time*8.0)%2==0 else Color("#55aaff")
  draw_rect(Rect2(pos.x-8,pos.y-31,7,4),flash,true,1)
  draw_rect(Rect2(pos.x+1,pos.y-31,7,4),Color("#55aaff") if flash.r>0.8 else Color("#ff5267"),true,1)

func _city_draw_business(x:float, y:float, shop_name:String, accent:Color, kind:int):
 # Storefront sign, lit display windows and striped awning.
 draw_rect(Rect2(x-2,y+55,108,45),Color(0,0,0,0.24),true,5)
 draw_rect(Rect2(x+3,y+55,98,23),Color("#172432"),true,4)
 draw_rect(Rect2(x+5,y+57,94,19),accent,true,3)
 draw_rect(Rect2(x+5,y+57,94,3),accent.lightened(0.35),true,2)
 # Small pictogram unique to each business.
 if kind==0 or kind==2:
  draw_circle(Vector2(x+13,y+67),4,Color.WHITE,false,1.4)
  draw_circle(Vector2(x+22,y+67),4,Color.WHITE,false,1.4)
  draw_line(Vector2(x+13,y+67),Vector2(x+17,y+61),Color.WHITE,1.5)
  draw_line(Vector2(x+17,y+61),Vector2(x+22,y+67),Color.WHITE,1.5)
 elif kind==1 or kind==3:
  draw_line(Vector2(x+10,y+62),Vector2(x+21,y+72),Color.WHITE,3.0)
  draw_circle(Vector2(x+10,y+62),3,Color.WHITE,false,1.4)
 elif kind==4:
  draw_rect(Rect2(x+9,y+61,14,10),Color("#fff0c2"),true,2)
  draw_line(Vector2(x+12,y+60),Vector2(x+12,y+72),Color.WHITE,1.5)
  draw_line(Vector2(x+20,y+60),Vector2(x+20,y+72),Color.WHITE,1.5)
 elif kind==5:
  draw_rect(Rect2(x+10,y+62,12,10),Color.WHITE,false,1.5)
  draw_line(Vector2(x+12,y+62),Vector2(x+14,y+58),Color.WHITE,1.5)
  draw_line(Vector2(x+20,y+62),Vector2(x+18,y+58),Color.WHITE,1.5)
 else:
  draw_rect(Rect2(x+9,y+62,14,9),Color.WHITE,false,1.5)
  draw_line(Vector2(x+9,y+62),Vector2(x+12,y+58),Color.WHITE,1.5)
  draw_line(Vector2(x+12,y+58),Vector2(x+22,y+58),Color.WHITE,1.5)
 _txt(shop_name,x+27,y+72,8,Color.WHITE)
 for stripe in range(8):
  var stripe_color=accent.lightened(0.28) if stripe%2==0 else accent.darkened(0.18)
  draw_rect(Rect2(x+5+float(stripe)*12,y+80,12,7),stripe_color,true,1)
 draw_rect(Rect2(x+8,y+88,24,11),Color("#273b49"),true,2)
 draw_rect(Rect2(x+39,y+86,27,14),Color("#8fc6d4"),true,2)
 draw_line(Vector2(x+52,y+87),Vector2(x+52,y+99),Color("#344c5b"),1.0)
 draw_rect(Rect2(x+72,y+88,24,11),Color("#273b49"),true,2)

func _city_draw_shop_interior():
 var shop_names=["TOKO SEPEDA","BENGKEL SEPEDA","TOKO MOTOR","BENGKEL MOTOR","RESTORAN","MINIMARKET","SUPERMARKET"]
 var offers=[]
 if city_shop_index==0: offers=["BELI SEPEDA BARU  •  180 KOIN","LIHAT SEPEDA DISPLAY","KELUAR TOKO"]
 elif city_shop_index==1 or city_shop_index==3: offers=["SERVIS RINGAN +35 HP  •  45 KOIN","SERVIS LENGKAP +35 HP  •  70 KOIN","KELUAR BENGKEL"]
 elif city_shop_index==2: offers=["BELI MOTOR BARU  •  320 KOIN","LIHAT MOTOR DISPLAY","KELUAR TOKO"]
 elif city_shop_index==4: offers=["BELI MAKANAN +12 HP  •  20 KOIN","TAMBAH 2 PORSI MAKANAN","KELUAR RESTORAN"]
 elif city_shop_index==5: offers=["BELI KEBUTUHAN +3  •  25 KOIN","PAKET KEBUTUHAN HARIAN","KELUAR MINIMARKET"]
 else: offers=["BELI STOK +8  •  60 KOIN","TAMBAH PERSEDIAAN RUMAH","KELUAR SUPERMARKET"]
 # Interior replaces the outdoor view while the shop is open.
 draw_rect(Rect2(0,0,960,540),Color("#182b35"))
 draw_rect(Rect2(0,0,700,540),Color("#b7a58a"))
 draw_rect(Rect2(0,0,700,185),Color("#536c73"))
 draw_rect(Rect2(0,178,700,12),Color("#e1c99e"))
 # Front windows and daylight from the street.
 for window in range(4):
  var wx=28.0+float(window)*157.0
  draw_rect(Rect2(wx,30,132,125),Color("#8db8bd"),true,5)
  draw_rect(Rect2(wx+7,37,118,111),Color("#c4e0d9"),true,3)
  draw_line(Vector2(wx+66,38),Vector2(wx+66,147),Color("#718d8b"),4.0)
  draw_line(Vector2(wx+8,92),Vector2(wx+124,92),Color("#718d8b"),3.0)
 # Warm tiled floor with perspective joints.
 draw_rect(Rect2(0,190,700,350),Color("#c7b69a"))
 for tile_y in range(7):
  var yy=205.0+float(tile_y)*52.0
  draw_line(Vector2(0,yy),Vector2(700,yy),Color("#a9977d",0.55),1.5)
 for tile_x in range(10):
  var xx=float(tile_x)*78.0
  draw_line(Vector2(xx,190),Vector2(xx-35,540),Color("#a9977d",0.45),1.2)
 # Wall shelves with visible merchandise.
 var product_colors=[Color("#d96c52"),Color("#e0bb57"),Color("#5e9b83"),Color("#6e8fc0")]
 for shelf in range(3):
  var sx=24.0+float(shelf)*210.0
  draw_rect(Rect2(sx,205,178,76),Color("#76543b"),true,5)
  draw_rect(Rect2(sx+4,211,170,8),Color("#d0a46c"),true,2)
  draw_rect(Rect2(sx+4,248,170,7),Color("#d0a46c"),true,2)
  for item in range(6):
   var ix=sx+12.0+float(item)*26.0
   var item_col=product_colors[posmod(item+shelf,4)]
   draw_rect(Rect2(ix,220,16,24),item_col,true,3)
   draw_rect(Rect2(ix+3,224,10,4),Color("#f5e9c9"),true,1)
   draw_rect(Rect2(ix,258,16,15),item_col.darkened(0.12),true,2)
 # Checkout counter and register.
 draw_rect(Rect2(500,330,164,72),Color("#76513b"),true,8)
 draw_rect(Rect2(507,325,150,18),Color("#d7b17c"),true,5)
 draw_rect(Rect2(585,303,42,25),Color("#344b55"),true,4)
 draw_rect(Rect2(590,308,32,14),Color("#8bd4c5"),true,2)
 # Storekeeper behind the counter and visitors browsing the aisles.
 _city_draw_person(Vector2(575,294),Color("#bd7650"),false,1.0,city_time*1.8,false,false)
 _city_draw_person(Vector2(130+sin(city_time*0.55)*13.0,355+sin(city_time*1.2)*3.0),Color("#4d789b"),false,1.0,city_time*2.2,true,false)
 _city_draw_person(Vector2(315+sin(city_time*0.42+1.0)*18.0,390+sin(city_time*1.5)*2.0),Color("#9b654e"),false,-1.0,city_time*2.0,true,false)
 _city_draw_person(Vector2(425+sin(city_time*0.48+2.0)*12.0,315+sin(city_time*1.1)*2.0),Color("#718b55"),false,1.0,city_time*2.4,true,false)
 # A shopping basket and a small waiting customer near the counter.
 draw_rect(Rect2(450,425,34,22),Color("#8b5b36"),true,4)
 draw_arc(Vector2(467,426),13.0,PI,TAU,16,Color("#60452f"),2.0)
 _city_draw_person(Vector2(520,430),Color("#b17b9b"),false,-1.0,city_time*1.6,false,false)
 # Right-side shopping panel.
 draw_rect(Rect2(700,0,260,540),Color("#172b3a"))
 draw_rect(Rect2(700,0,260,7),Color("#e6bd58"))
 _txt(shop_names[city_shop_index],720,48,17,Color("#ffe28a"))
 _txt("SELAMAT DATANG!",720,78,12,Color("#a9d8e8"))
 _txt("PENGUNJUNG: 4 + KAMU",720,111,11,Color("#8fffc0"))
 _txt("KOIN: %d"%coins_wallet,720,145,14,Color.WHITE)
 _txt("PILIH LAYANAN / BARANG",720,190,11,Color("#c1d6e4"))
 for oi in range(3):
  var row_y=225.0+float(oi)*70.0
  draw_rect(Rect2(714,row_y,232,58),Color("#29465a"),true,8)
  draw_rect(Rect2(714,row_y,5,58),Color("#54c8a0") if oi==0 else Color("#648db2"),true,2)
  _txt("%d."%(oi+1),728,row_y+23,12,Color("#ffe28a"))
  _txt(offers[oi],750,row_y+23,10,Color.WHITE)
  _txt("KETUK UNTUK PILIH",750,row_y+43,8,Color("#a9c7d8"))
 _txt("TOKO AKTIF • PELAYAN SIAP",720,466,10,Color("#8fffc0"))
 draw_rect(Rect2(865,18,75,42),Color("#8c4249"),true,8)
 _txt("KELUAR  X",875,44,11,Color.WHITE)

func _draw_city():
 # Grass park blocks under a layered, readable top-down city.
 draw_rect(Rect2(0,0,W,H),Color("#38584b"))
 # Natural landscape backdrop: distant mountain ridges and rolling green foothills.
 # These scenic layers sit behind streets and buildings and move with a subtle parallax.
 var ridge_shift=city_camera.x*0.22
 var far_ridge=PackedVector2Array([
  Vector2(-180-ridge_shift,150),Vector2(-70-ridge_shift,48),Vector2(35-ridge_shift,112),
  Vector2(150-ridge_shift,24),Vector2(270-ridge_shift,118),Vector2(390-ridge_shift,42),
  Vector2(520-ridge_shift,132),Vector2(650-ridge_shift,34),Vector2(790-ridge_shift,115),
  Vector2(930-ridge_shift,40),Vector2(1080-ridge_shift,128),Vector2(1220-ridge_shift,30),
  Vector2(1390-ridge_shift,122),Vector2(1550-ridge_shift,38),Vector2(1740-ridge_shift,145),
  Vector2(1740-ridge_shift,210),Vector2(-180-ridge_shift,210)
 ])
 draw_colored_polygon(far_ridge,Color("#526f68"))
 var near_ridge=PackedVector2Array([
  Vector2(-160-ridge_shift*0.55,174),Vector2(-45-ridge_shift*0.55,105),
  Vector2(75-ridge_shift*0.55,158),Vector2(210-ridge_shift*0.55,82),
  Vector2(345-ridge_shift*0.55,166),Vector2(480-ridge_shift*0.55,96),
  Vector2(620-ridge_shift*0.55,170),Vector2(770-ridge_shift*0.55,88),
  Vector2(920-ridge_shift*0.55,162),Vector2(1080-ridge_shift*0.55,91),
  Vector2(1240-ridge_shift*0.55,170),Vector2(1410-ridge_shift*0.55,92),
  Vector2(1580-ridge_shift*0.55,165),Vector2(1780-ridge_shift*0.55,105),
  Vector2(1780-ridge_shift*0.55,222),Vector2(-160-ridge_shift*0.55,222)
 ])
 draw_colored_polygon(near_ridge,Color("#66866c"))
 # Organic park mounds and scattered shrubs fill open spaces between city blocks.
 for mound in range(11):
  var mx=float(mound)*218.0+42.0-city_camera.x*0.72
  var my=278.0+float(mound%3)*48.0-city_camera.y*0.72
  if mx>-100.0 and mx<W+100.0:
   draw_colored_polygon(PackedVector2Array([
    Vector2(mx-76,my+20),Vector2(mx-62,my-2),Vector2(mx-31,my-18),
    Vector2(mx+4,my-23),Vector2(mx+42,my-8),Vector2(mx+72,my+20)
   ]),Color("#456f4c"))
   draw_arc(Vector2(mx,my+18),54.0,PI,TAU,20,Color("#7eaa70",0.55),2.0)
 for gx in range(-2,11):
  var wx=float(gx)*220.0-city_camera.x
  # Sidewalk and road vertical strip.
  draw_rect(Rect2(wx-8,0,110,H),Color("#b7b3a0"))
  draw_rect(Rect2(wx,0,94,H),Color("#343b43"))
  draw_line(Vector2(wx+47,0),Vector2(wx+47,H),Color("#d6c77b"),2.0)
  for dash in range(8):
   var dy=float(dash)*82.0-fmod(city_camera.y,82.0)
   draw_line(Vector2(wx+8,dy),Vector2(wx+8,dy+32),Color("#f0eee0"),2.0)
   draw_line(Vector2(wx+86,dy),Vector2(wx+86,dy+32),Color("#f0eee0"),2.0)
 # Horizontal streets, sidewalks and lane markings.
 for gy in range(3):
  var y=float(gy)*190.0-city_camera.y
  draw_rect(Rect2(0,y-7,W,86),Color("#b7b3a0"))
  draw_rect(Rect2(0,y,W,72),Color("#343b43"))
  draw_line(Vector2(0,y+36),Vector2(W,y+36),Color("#d6c77b"),2.0)
  for dash in range(12):
   var dx=float(dash)*90.0-fmod(city_camera.x,90.0)
   draw_line(Vector2(dx,y+8),Vector2(dx+38,y+8),Color("#e8e7dd"),2.0)
   draw_line(Vector2(dx,y+64),Vector2(dx+38,y+64),Color("#e8e7dd"),2.0)
  # Crosswalk strips at each intersection.
  for stripe in range(6):
   var sx=365.0+float(stripe)*12.0-city_camera.x
   draw_rect(Rect2(sx,y+15,7,18),Color("#d9ddd9",0.78))
   draw_rect(Rect2(sx,y+43,7,18),Color("#d9ddd9",0.78))
 # Isometric paving cues: diagonal tile seams and beveled curb shadows.
 # This keeps current collision/world coordinates intact while shifting the visual language toward an angled 2.5D city.
 for tile_row in range(-2,12):
  var tile_y=float(tile_row)*42.0-fmod(city_camera.y,42.0)
  for tile_col in range(-2,18):
   var tile_x=float(tile_col)*58.0-fmod(city_camera.x,58.0)
   if tile_x>-70.0 and tile_x<W+70.0 and tile_y>-50.0 and tile_y<H+50.0:
    draw_line(Vector2(tile_x,tile_y),Vector2(tile_x+29.0,tile_y+21.0),Color("#d4d0bd",0.12),1.0)
    draw_line(Vector2(tile_x+29.0,tile_y+21.0),Vector2(tile_x+58.0,tile_y),Color("#171f24",0.12),1.0)
    draw_line(Vector2(tile_x+29.0,tile_y+21.0),Vector2(tile_x+58.0,tile_y+42.0),Color("#d4d0bd",0.10),1.0)
    draw_line(Vector2(tile_x+29.0,tile_y+21.0),Vector2(tile_x,tile_y+42.0),Color("#171f24",0.10),1.0)
 # Raised curb edges with a narrow dark side plane to suggest height.
 for curb in range(-2,11):
  var curb_x=float(curb)*220.0-city_camera.x
  draw_line(Vector2(curb_x-8,0),Vector2(curb_x-8,H),Color("#e3dfcb",0.60),2.0)
  draw_line(Vector2(curb_x-5,0),Vector2(curb_x-5,H),Color("#565b54",0.38),1.0)
 # Subtle road wear and sidewalk joints give the streets a less synthetic finish.
 for texture in range(44):
  var tx=float((texture*173)%1800)-city_camera.x
  var ty=float((texture*97)%520)-city_camera.y
  if tx>-12.0 and tx<W+12.0 and ty>-8.0 and ty<H+8.0:
   draw_line(Vector2(tx,ty),Vector2(tx+7.0,ty-1.5),Color("#687078",0.20),1.0)
 for street_joint in range(-2,11):
  var sidewalk_x=float(street_joint)*220.0-city_camera.x-4.0
  for joint in range(24):
   var jy=float(joint)*24.0-fmod(city_camera.y,24.0)
   draw_line(Vector2(sidewalk_x,jy),Vector2(sidewalk_x,jy+12.0),Color("#eee9d9",0.35),1.0)
 # Seven named commercial landmarks along the main shopping street.
 var shop_names=["TOKO SEPEDA","BENGKEL SEPEDA","TOKO MOTOR","BENGKEL MOTOR","RESTORAN","MINIMARKET","SUPERMARKET"]
 var shop_colors=[Color("#278c79"),Color("#3d78a8"),Color("#bd6c36"),Color("#596d9e"),Color("#c85e48"),Color("#4c9b59"),Color("#277d9b")]
 # Buildings with drop shadows, roof panels, windows and rooftop details.
 for bx in range(-1,9):
  for by in range(3):
   var x=float(bx)*220.0+105-city_camera.x
   var y=float(by)*190.0+80-city_camera.y
   var is_park_lot=by>0 and posmod(bx*2+by,4)==0
   if is_park_lot:
    # Open green lots with curved footpaths and clustered trees.
    if x>-180 and x<W+30 and y>-130 and y<H+20:
     draw_colored_polygon(PackedVector2Array([Vector2(x-3,y+14),Vector2(x+18,y+5),Vector2(x+58,y+8),Vector2(x+91,y+23),Vector2(x+83,y+78),Vector2(x+24,y+88),Vector2(x-5,y+61)]),Color("#66865b"))
     draw_arc(Vector2(x+43,y+51),34.0,PI*1.08,PI*1.92,18,Color("#c5b98a",0.75),3.0)
     for tree_index in range(4):
      var tree_pos=Vector2(x+18.0+float(tree_index%2)*55.0,y+24.0+float(tree_index/2)*43.0)
      _city_draw_3d_tree(tree_pos,0.72)
     # Low shrubs, flower specks and irregular grass patches soften the park edges.
     for shrub in range(5):
      var shrub_pos=Vector2(x+8.0+float((shrub*29)%88),y+18.0+float((shrub*37)%66))
      draw_circle(shrub_pos,5.5,Color("#315b3d"))
      draw_circle(shrub_pos+Vector2(-2,-2),3.0,Color("#63945b"))
     for flower in range(7):
      var flower_pos=Vector2(x+12.0+float((flower*17)%82),y+18.0+float((flower*23)%66))
      draw_circle(flower_pos,1.5,Color("#e4d69a",0.8))
   elif x>-180 and x<W+30 and y>-130 and y<H+20:
    var palette=[Color("#9a8870"),Color("#778b91"),Color("#a28d7d"),Color("#7c8977")]
    var wall=palette[posmod(bx*3+by,4)]
    # 2.5D block: cast shadow, visible right wall and front plinth create height.
    draw_colored_polygon(PackedVector2Array([Vector2(x+7,y+13),Vector2(x+112,y+13),Vector2(x+126,y+27),Vector2(x+126,y+119),Vector2(x+112,y+105),Vector2(x+7,y+105)]),Color(0,0,0,0.25))
    draw_colored_polygon(PackedVector2Array([Vector2(x+104,y+5),Vector2(x+119,y+18),Vector2(x+119,y+108),Vector2(x+104,y+100)]),wall.darkened(0.43))
    draw_colored_polygon(PackedVector2Array([Vector2(x,y+91),Vector2(x+104,y+91),Vector2(x+119,y+108),Vector2(x+14,y+108)]),wall.darkened(0.32))
    # Isometric roof plane: a diamond top with two shaded bevels.
    draw_colored_polygon(PackedVector2Array([
     Vector2(x-9,y+8),Vector2(x+51,y-19),Vector2(x+116,y+8),Vector2(x+52,y+35)
    ]),wall.lightened(0.34))
    draw_colored_polygon(PackedVector2Array([
     Vector2(x+51,y-19),Vector2(x+116,y+8),Vector2(x+52,y+35),Vector2(x+52,y+18)
    ]),wall.darkened(0.08))
    draw_line(Vector2(x-5,y+8),Vector2(x+51,y-15),Color("#fff0cf",0.42),2.0)
    # Main facade with bevel highlights and a raised roof cap.
    draw_rect(Rect2(x,y+13,104,81),wall,true,5)
    draw_rect(Rect2(x+5,y+5,94,84),wall.lightened(0.12),true,4)
    draw_colored_polygon(PackedVector2Array([Vector2(x-3,y+7),Vector2(x+10,y-5),Vector2(x+96,y-5),Vector2(x+107,y+7)]),wall.lightened(0.30))
    draw_rect(Rect2(x+13,y+13,78,66),Color("#596d75"),true,4)
    for wx in range(3):
     for wy in range(2):
      var win=Rect2(x+19+wx*24,y+19+wy*30,13,17)
      draw_rect(win,Color("#344c57"),true,3)
      draw_rect(Rect2(win.position+Vector2(1,1),win.size-Vector2(2,2)),Color("#b9d9d9"),true,2)
      draw_line(win.position+Vector2(2,3),win.position+Vector2(10,3),Color("#fff3c6"),2.0)
      draw_line(win.position+Vector2(6,2),win.position+Vector2(6,15),Color("#718d8b"),1.0)
    draw_rect(Rect2(x+17,y+72,70,14),wall.darkened(0.25),true,3)
    draw_rect(Rect2(x+43,y+78,18,22),Color("#3c4c51"),true,2)
    draw_rect(Rect2(x+10,y+3,84,5),wall.darkened(0.25),true,2)
    # Rooftop HVAC unit, vent slats and sunlight highlights.
    draw_rect(Rect2(x+67,y+48,22,13),Color("#53636a"),true,3)
    draw_rect(Rect2(x+69,y+45,18,4),Color("#9baeb0"),true,2)
    for vent in range(3):
     draw_line(Vector2(x+71+float(vent)*5,y+51),Vector2(x+71+float(vent)*5,y+59),Color("#aab7b4"),1.0)
    draw_line(Vector2(x+7,y+8),Vector2(x+95,y+8),Color("#f1e2c3",0.42),2.0)
    if by==0 and bx>=0 and bx<7:
     _city_draw_business(x,y,shop_names[bx],shop_colors[bx],bx)
 # Coastal district: pale sand, blue river, foam, beach umbrellas and a wooden pier.
 var coast_x=1850.0-city_camera.x
 draw_rect(Rect2(coast_x,0,275,H),Color("#d8c18b"))
 draw_rect(Rect2(coast_x+118,0,157,H),Color("#247e9e"))
 draw_rect(Rect2(coast_x+124,0,151,H),Color("#3198b5"))
 draw_rect(Rect2(coast_x+112,0,12,H),Color("#8bd1cf",0.75))
 for wave in range(18):
  var wy=float(wave)*31.0-fmod(city_time*22.0,31.0)
  draw_line(Vector2(coast_x+137+float(wave%3)*19.0,wy),Vector2(coast_x+157+float(wave%3)*19.0,wy-5),Color("#b7edf0",0.65),2.0)
  draw_line(Vector2(coast_x+178+float(wave%2)*17.0,wy+13),Vector2(coast_x+194+float(wave%2)*17.0,wy+9),Color("#a6e1e8",0.5),1.5)
 # Natural riverbank details: reeds, rounded stones and soft foam at the edge.
 for reed in range(13):
  var ry=float(reed)*39.0+12.0
  var rx=coast_x+105.0+sin(float(reed)*1.7)*7.0
  draw_circle(Vector2(rx,ry),3.5,Color("#c8b887"))
  for blade in range(3):
   var bx=rx+float(blade-1)*3.0
   draw_line(Vector2(bx,ry),Vector2(bx+sin(float(reed+blade))*4.0,ry-12.0-float(blade%2)*4.0),Color("#477e55"),2.2)
 for stone in range(10):
  var sy=float((stone*53)%500)+8.0
  var sx=coast_x+118.0+float(stone%3)*3.0
  draw_circle(Vector2(sx,sy),3.0,Color("#b5c9b5",0.72))
  draw_arc(Vector2(sx,sy),4.0,PI,TAU,10,Color("#e2f3e7",0.7),1.0)
 # Reflections break up the water surface into natural flowing highlights.
 for reflection in range(9):
  var ry=float(reflection)*61.0+18.0-fmod(city_time*13.0,22.0)
  var rx=coast_x+139.0+float((reflection*17)%65)
  draw_arc(Vector2(rx,ry),8.0+float(reflection%3)*3.0,0.15,PI-0.15,14,Color("#b8e9e9",0.34),1.4)
 for grain in range(34):
  var gx=coast_x+12.0+float((grain*37)%96)
  var gy=float((grain*67)%520)
  draw_circle(Vector2(gx,gy),1.8,Color("#b89b68",0.55))
 for umbrella in range(4):
  var ux=coast_x+30.0+float(umbrella%2)*58.0
  var uy=65.0+float(umbrella)*112.0
  draw_line(Vector2(ux,uy),Vector2(ux,uy+18),Color("#755b43"),2.0)
  draw_circle(Vector2(ux,uy),12,Color("#e5f0dc"))
  draw_arc(Vector2(ux,uy),12,PI,TAU,16,Color("#df765c"),5.0)
  draw_arc(Vector2(ux,uy),12,0,PI,16,Color("#4f9fa5"),5.0)
 for palm in range(5):
  var palm_pos=Vector2(coast_x+18.0+float(palm%2)*78.0,38.0+float(palm)*105.0)
  _city_draw_3d_palm(palm_pos,1.0)
 draw_rect(Rect2(coast_x+94,245,74,18),Color("#76563c"),true,3)
 for plank in range(6):
  draw_line(Vector2(coast_x+98+float(plank)*12,246),Vector2(coast_x+98+float(plank)*12,261),Color("#c49a67"),1.5)
 # Small fish market kiosk beside the beach promenade.
 var market=Vector2(1885.0,350.0)-city_camera
 draw_rect(Rect2(market.x-28,market.y-15,58,35),Color("#704b35"),true,5)
 draw_rect(Rect2(market.x-34,market.y-27,70,15),Color("#d58b45"),true,4)
 draw_rect(Rect2(market.x-27,market.y-23,56,7),Color("#f3d28b"),true,2)
 draw_rect(Rect2(market.x-19,market.y+2,39,17),Color("#b8d5d5"),true,3)
 draw_line(market+Vector2(-14,7),market+Vector2(12,7),Color("#416b76"),2.0)
 draw_circle(market+Vector2(-5,10),4.5,Color("#6ba8b8"))
 draw_circle(market+Vector2(1,9),1.2,Color("#f4f1d9"))
 _txt("PASAR IKAN",market.x-32,market.y-34,10,Color("#fff3d5"))
 _txt("JUAL HASIL",market.x-27,market.y+31,9,Color("#fff3d5"))
 _txt("PANTAI TATA",coast_x+18,25,13,Color("#fff5d8"))
 _txt("SUNGAI",coast_x+166,25,13,Color("#e0f8ff"))
 # Street trees and small planted islands.
 for n in range(12):
  var tx=float(n)*116.0-city_camera.x*0.72
  var ty=145.0+float(n%2)*185.0-city_camera.y
  if tx>-30 and tx<W+30:
   _city_draw_3d_tree(Vector2(tx,ty),0.9)
 # Mission destination beacon.
 var marker=city_target-city_camera
 var marker_color=Color("#53df91") if city_mission==2 else Color("#f1c94c")
 if city_mission<3:
  draw_circle(marker,34,Color(marker_color,0.12))
  draw_arc(marker,26,0,TAU,40,marker_color,3.0)
  draw_line(marker+Vector2(0,-35),marker+Vector2(0,-8),marker_color,3.0)
  draw_circle(marker,6,marker_color)
  _txt("GARASI" if city_mission==2 else "TUJUAN",marker.x-29,marker.y+48,12,Color.WHITE)
 else:
  _txt("KOTA BEBAS",marker.x-35,marker.y+5,12,Color("#8fffc0"))
 # Satu antrean render untuk objek bergerak: urutkan dari Y belakang ke depan.
 # Koordinat dunia dan tabrakan tidak diubah; hanya urutan gambar yang berubah.
 var depth_items:Array = []
 for pedestrian in city_pedestrians:
  depth_items.append({"kind":"pedestrian","y":pedestrian.pos.y,"data":pedestrian})
 for traffic in city_traffic:
  depth_items.append({"kind":"traffic","y":traffic.pos.y,"data":traffic})
 depth_items.append({"kind":"player_vehicle","y":city_car.y,"data":null})
 if not city_in_car:
  depth_items.append({"kind":"boat","y":city_boat_pos.y,"data":null})
  if city_bike_owned:
   depth_items.append({"kind":"bike","y":city_bike_pos.y,"data":null})
  if city_motor_owned:
   depth_items.append({"kind":"motorcycle","y":city_motor_pos.y,"data":null})
  depth_items.append({"kind":"player","y":city_player.y,"data":null})
 for cop in city_police:
  depth_items.append({"kind":"police","y":cop.pos.y,"data":cop})
 # Dinding depan bangunan ikut antrean kedalaman, supaya objek di belakangnya tertutup.
 for bx in range(-1,9):
  for by in range(3):
   if by>0 and posmod(bx*2+by,4)==0:
    continue
   var world_x=float(bx)*220.0+105.0
   var world_y=float(by)*190.0+80.0
   var screen_x=world_x-city_camera.x
   var screen_y=world_y-city_camera.y
   if screen_x>-180.0 and screen_x<W+30.0 and screen_y>-130.0 and screen_y<H+20.0:
    var palette=[Color("#9a8870"),Color("#778b91"),Color("#a28d7d"),Color("#7c8977")]
    var wall:Color=palette[posmod(bx*3+by,4)]
    depth_items.append({"kind":"building_front","y":world_y+108.0,"data":{"x":world_x,"y":world_y,"wall":wall}})
 depth_items.sort_custom(func(a:Dictionary,b:Dictionary)->bool:
  return float(a["y"]) < float(b["y"])
 )
 for item in depth_items:
  match item["kind"]:
   "building_front":
    var building:Dictionary=item["data"]
    var bx:float=float(building["x"])-city_camera.x
    var by:float=float(building["y"])-city_camera.y
    var wall:Color=building["wall"]
    # Plint depan digambar pada kedalaman bangunan; karakter/kendaraan di belakang tertutup.
    draw_colored_polygon(PackedVector2Array([
     Vector2(bx,by+91.0),Vector2(bx+104.0,by+91.0),
     Vector2(bx+119.0,by+108.0),Vector2(bx+14.0,by+108.0)
    ]),wall.darkened(0.32))
   "pedestrian":
    var pedestrian:Dictionary=item["data"]
    var citizen_pos:Vector2=pedestrian.pos-city_camera+Vector2(0,sin(pedestrian.phase)*2.0)
    _city_draw_person(citizen_pos,Color("#4f8b79") if int(pedestrian.phase)%2==0 else Color("#bd8658"),false,pedestrian.dir,pedestrian.phase,true,false)
   "traffic":
    var traffic:Dictionary=item["data"]
    _city_draw_car(traffic.pos-city_camera,traffic.color,Vector2(traffic.dir,0),false)
   "player_vehicle":
    if city_in_car and city_vehicle_type=="boat":
     _city_draw_boat(city_car-city_camera,city_car_heading,true)
    elif city_in_car and city_vehicle_type=="bike":
     _city_draw_bike(city_car-city_camera,Color("#35b8a0"),city_car_heading,true,false)
    elif city_in_car and city_vehicle_type=="motorcycle":
     _city_draw_bike(city_car-city_camera,Color("#d95a38"),city_car_heading,true,true)
    else:
     _city_draw_car(city_car-city_camera,Color("#d84b42"),city_car_heading,true)
   "boat":
    _city_draw_boat(city_boat_pos-city_camera,Vector2.RIGHT,false)
   "bike":
    _city_draw_bike(city_bike_pos-city_camera,Color("#35b8a0"),Vector2.RIGHT,false,false)
   "motorcycle":
    _city_draw_bike(city_motor_pos-city_camera,Color("#d95a38"),Vector2.RIGHT,false,true)
   "player":
    _city_draw_person(city_player-city_camera,Color("#8a8a9c") if city_disguise_timer>0.0 else Color("#287fbd"),false,city_player_facing,city_walk_phase,city_player_moving,true)
   "police":
    var cop:Dictionary=item["data"]
    _city_draw_person(cop.pos-city_camera,Color("#344b87"),true,1.0,city_time*4.0,true,false)
 for bullet in city_bullets:
  var bp=bullet.pos-city_camera
  draw_circle(bp,7,Color(1.0,0.78,0.28,0.25))
  draw_circle(bp,3,Color("#ffe27a"))
 # HUD bergaya game aksi top-down tropis: tombol jeda, bar nyawa, dan minimap.
 draw_circle(Vector2(58,58),39,Color(0.05,0.10,0.10,0.72))
 draw_circle(Vector2(58,58),32,Color("#3f9e38"))
 draw_circle(Vector2(58,58),26,Color("#235b2b"))
 draw_rect(Rect2(49,43,7,30),Color("#f4f0d7"),true,2)
 draw_rect(Rect2(62,43,7,30),Color("#f4f0d7"),true,2)
 draw_rect(Rect2(112,27,340,45),Color(0.06,0.07,0.07,0.76),true,7)
 draw_rect(Rect2(119,34,32,31),Color("#e9e9df"),true,3)
 draw_rect(Rect2(132,39,6,21),Color("#c93c32"),true,1)
 draw_rect(Rect2(124,46,22,6),Color("#c93c32"),true,1)
 draw_rect(Rect2(158,37,286,25),Color("#301e1c"),true,4)
 draw_rect(Rect2(162,41,278.0*city_health/100.0,17),Color("#c52f27"),true,3)
 draw_rect(Rect2(158,37,286,25),Color("#f0c7a1",0.65),false,3)
 _txt("TATA CITY",470,43,15,Color("#fff0cf"))
 _txt("KOIN %d  •  %d KM/J"%[coins_wallet,int(city_car_speed)],470,65,12,Color("#fff0cf"))
 _txt("★".repeat(city_wanted),770,43,16,Color("#ffd45b"))
 if city_wanted>0: _txt("KABUR %02d"%int(maxf(0.0,90.0-city_escape_timer)),770,65,11,Color("#fff0cf"))
 if city_disguise_timer>0.0:
  _txt("MENYAMAR %02d"%int(ceil(city_disguise_timer)),650,88,11,Color("#a8ffc4"))
 elif city_disguise_cooldown>0.0:
  _txt("SAMAR SIAP %02d"%int(ceil(city_disguise_cooldown)),650,88,11,Color("#fff0cf"))
 _txt(city_message,470,88,11,Color("#fff0cf"))
 _city_draw_minimap()
 # Joystick analog besar transparan, dengan arah penunjuk seperti game konsol.
 var stick_center=Vector2(132,414)
 draw_circle(stick_center+Vector2(3,5),103,Color(0.01,0.04,0.02,0.36))
 draw_circle(stick_center,98,Color(0.10,0.24,0.06,0.50))
 draw_arc(stick_center,98.0,0.0,TAU,64,Color("#b8e878",0.62),5.0)
 draw_arc(stick_center,65.0,0.0,TAU,48,Color("#203d12",0.48),3.0)
 for direction in range(4):
  var a=float(direction)*PI*0.5
  var tip=stick_center+Vector2(cos(a),sin(a))*83.0
  var side=Vector2(-sin(a),cos(a))*13.0
  draw_colored_polygon(PackedVector2Array([tip+Vector2(cos(a),sin(a))*12.0,tip-side,tip+side]),Color("#c4e75b",0.88))
 draw_circle(stick_center+analog_axis*48.0,37,Color("#8ad82c",0.78))
 draw_arc(stick_center+analog_axis*48.0,28.0,0.0,TAU,32,Color("#c4f34b",0.75),3.0)
 # Tombol aksi bundar berukuran besar, terpisah agar mudah disentuh.
 draw_circle(Vector2(608,425),43,Color("#153e32",0.78))
 draw_circle(Vector2(608,420),36,Color("#3a9a69"))
 _txt("TOKO" if _city_near_shop()>=0 else "AKSI",578,425,13,Color.WHITE)
 draw_circle(Vector2(710,425),40,Color("#392d58",0.82))
 draw_circle(Vector2(710,420),33,Color("#9570c4"))
 _txt("SAMAR",682,425,12,Color.WHITE)
 draw_circle(Vector2(835,425),42,Color("#4c2022",0.86))
 draw_circle(Vector2(835,420),35,Color("#c94b43"))
 _txt("TEMBAK",803,425,12,Color.WHITE)
 if city_shop_open:
  _city_draw_shop_interior()


func _city_draw_3d_tree(pos:Vector2, scale_factor:float=1.0):
 # Elliptical contact shadow and layered canopy imitate a small 3D tree.
 var shadow=PackedVector2Array()
 for i in range(20):
  var a=float(i)*TAU/20.0
  shadow.append(pos+Vector2(cos(a)*15.0,sin(a)*6.0)*scale_factor+Vector2(5,8)*scale_factor)
 draw_colored_polygon(shadow,Color(0.01,0.04,0.02,0.30))
 draw_colored_polygon(PackedVector2Array([
  pos+Vector2(-3,2)*scale_factor,pos+Vector2(-2,-13)*scale_factor,
  pos+Vector2(2,-13)*scale_factor,pos+Vector2(4,3)*scale_factor
 ]),Color("#69472f"))
 draw_line(pos+Vector2(-1,-3)*scale_factor,pos+Vector2(0,-12)*scale_factor,Color("#b18a58"),1.8*scale_factor)
 draw_circle(pos+Vector2(0,-17)*scale_factor,15.0*scale_factor,Color("#173f30"))
 draw_circle(pos+Vector2(-8,-20)*scale_factor,10.0*scale_factor,Color("#2c6941"))
 draw_circle(pos+Vector2(7,-23)*scale_factor,11.0*scale_factor,Color("#3c8050"))
 draw_circle(pos+Vector2(1,-29)*scale_factor,8.0*scale_factor,Color("#62a45b"))
 draw_circle(pos+Vector2(-7,-25)*scale_factor,3.0*scale_factor,Color("#8bbd68",0.72))

func _city_draw_3d_palm(pos:Vector2, scale_factor:float=1.0):
 # Tapered, slightly curved trunk, crown hub and broad overlapping fronds.
 var base=pos+Vector2(0,22)*scale_factor
 var crown=pos+Vector2(3,-18)*scale_factor
 var shadow=PackedVector2Array()
 for i in range(20):
  var a=float(i)*TAU/20.0
  shadow.append(base+Vector2(cos(a)*18.0,sin(a)*6.0)*scale_factor)
 draw_colored_polygon(shadow,Color(0.01,0.04,0.02,0.30))
 draw_colored_polygon(PackedVector2Array([
  base+Vector2(-5,0)*scale_factor,base+Vector2(-2,-24)*scale_factor,
  crown+Vector2(3,0)*scale_factor,base+Vector2(5,0)*scale_factor
 ]),Color("#755039"))
 for ring in range(4):
  var yy=float(ring)*6.0
  draw_line(base+Vector2(-3,-5-yy)*scale_factor,base+Vector2(3,-7-yy)*scale_factor,Color("#b58a58",0.75),1.2*scale_factor)
 for frond in range(7):
  var a=float(frond)*TAU/7.0
  var tip=crown+Vector2(cos(a)*34.0,sin(a)*19.0-5.0)*scale_factor
  var mid=crown+Vector2(cos(a)*18.0,sin(a)*10.0-3.0)*scale_factor
  draw_line(crown,mid,Color("#286b43"),3.5*scale_factor)
  draw_line(mid,tip,Color("#4d9a51"),2.7*scale_factor)
  for leaf in range(1,5):
   var t=float(leaf)/5.0
   var center=crown.lerp(tip,t)
   var spread=Vector2(-sin(a),cos(a))*((1.0-t)*5.0+1.0)*scale_factor
   draw_line(center,center+spread,Color("#70b85a"),1.5*scale_factor)
 draw_circle(crown,4.5*scale_factor,Color("#a8c85d"))

func _city_draw_minimap():
 # Mini-map memperlihatkan jalan, garis pantai, posisi pemain, dan target misi.
 var r=Rect2(12,126,142,106)
 draw_rect(r,Color(0.02,0.05,0.06,0.84),true,8)
 draw_rect(Rect2(17,131,132,96),Color("#4b7551"),true,5)
 for road in range(3):
  var rx=34.0+float(road)*42.0
  draw_rect(Rect2(rx,132,8,94),Color("#687078"),true,2)
 for road_y in [158.0,190.0]:
  draw_rect(Rect2(18,road_y,130,7),Color("#687078"),true,2)
 draw_rect(Rect2(125,132,22,94),Color("#d9c18b"))
 draw_rect(Rect2(139,132,8,94),Color("#3198b5"))
 var player_dot=Vector2(20.0+clampf((city_player.x/2125.0)*124.0,0.0,124.0),136.0+clampf((city_player.y/540.0)*86.0,0.0,86.0))
 draw_circle(player_dot,4.5,Color("#f4e75b"))
 var target_dot=Vector2(20.0+clampf((city_target.x/2125.0)*124.0,0.0,124.0),136.0+clampf((city_target.y/540.0)*86.0,0.0,86.0))
 draw_circle(target_dot,3.5,Color("#ff655c"))
 draw_rect(r,Color("#d4e0d2",0.8),false,2.0)
 _txt("MAP",20,124,10,Color("#fff2c9"))

func _commando_jump():
 if commando_grounded:
  commando_vy=-510.0
  commando_grounded=false

func _commando_update(dt):
 commando_fire_timer=maxf(0.0,commando_fire_timer-dt)
 commando_grenade_timer=maxf(0.0,commando_grenade_timer-dt)
 commando_spawn_timer-=dt
 var axis=analog_axis.x if joystick_touch!=-1 else Input.get_axis("ui_left","ui_right")
 if left: axis=-1.0
 if right: axis=1.0
 if absf(axis)>0.12:
  commando_facing=signf(axis)
  commando_world_x=clampf(commando_world_x+axis*245.0*dt,80.0,5200.0)
 commando_camera=maxf(0.0,commando_world_x-330.0)
 if not commando_grounded:
  commando_vy+=1120.0*dt
  commando_player_y+=commando_vy*dt
  if commando_player_y>=390.0:
   commando_player_y=390.0
   commando_vy=0.0
   commando_grounded=true
 if commando_fire_touch!=-1 and commando_fire_timer<=0.0: _commando_fire()
 if commando_spawn_timer<=0.0 and commando_world_x<4400.0:
  commando_enemies.append({"pos":Vector2(commando_world_x+float(randi_range(430,760)),390.0),"hp":2,"shot":1.4})
  commando_spawn_timer=2.0
 for i in range(commando_enemies.size()-1,-1,-1):
  var enemy=commando_enemies[i]
  enemy.shot-=dt
  if absf(enemy.pos.x-commando_world_x)<650.0:
   enemy.pos.x+=signf(commando_world_x-enemy.pos.x)*38.0*dt
   if enemy.shot<=0.0 and absf(enemy.pos.x-commando_world_x)>100.0:
    commando_enemy_bullets.append({"pos":enemy.pos+Vector2(0,-35),"vel":Vector2(signf(commando_world_x-enemy.pos.x)*250.0,0),"life":2.0})
    enemy.shot=2.0
  if absf(enemy.pos.x-commando_world_x)>1150.0: commando_enemies.remove_at(i)
 for i in range(commando_bullets.size()-1,-1,-1):
  var bullet=commando_bullets[i]
  bullet.pos+=bullet.vel*dt
  bullet.life-=dt
  var hit=false
  for k in range(commando_enemies.size()-1,-1,-1):
   if bullet.pos.distance_to(commando_enemies[k].pos+Vector2(0,-40))<34.0:
    commando_enemies[k].hp-=1
    hit=true
    if commando_enemies[k].hp<=0:
     var defeated_pos=commando_enemies[k].pos
     commando_enemies.remove_at(k)
     score+=100
     coins_wallet+=5
     points_wallet+=10
     if randf()<0.42: commando_pickups.append({"pos":defeated_pos+Vector2(0,-18),"kind":"ammo" if randf()<0.72 else "health","life":12.0})
    break
  if hit or bullet.life<=0.0: commando_bullets.remove_at(i)
 for i in range(commando_enemy_bullets.size()-1,-1,-1):
  var bullet=commando_enemy_bullets[i]
  bullet.pos+=bullet.vel*dt
  bullet.life-=dt
  if bullet.pos.distance_to(Vector2(commando_world_x,commando_player_y-35))<28.0:
   commando_health=maxf(0.0,commando_health-12.0)
   commando_enemy_bullets.remove_at(i)
  elif bullet.life<=0.0: commando_enemy_bullets.remove_at(i)
 for i in range(commando_grenade_list.size()-1,-1,-1):
  var grenade=commando_grenade_list[i]
  grenade.pos+=grenade.vel*dt
  grenade.vel.y+=720.0*dt
  grenade.life-=dt
  if grenade.life<=0.0:
   for k in range(commando_enemies.size()-1,-1,-1):
    if grenade.pos.distance_to(commando_enemies[k].pos)<150.0:
     commando_enemies.remove_at(k)
     score+=100
     coins_wallet+=5
   commando_explosions.append({"pos":grenade.pos,"life":0.35})
   commando_pickups.append({"pos":grenade.pos+Vector2(0,-12),"kind":"ammo","life":10.0})
   commando_grenade_list.remove_at(i)
 for i in range(commando_pickups.size()-1,-1,-1):
  var pickup=commando_pickups[i]
  pickup.life-=dt
  if Vector2(commando_world_x,commando_player_y-35).distance_to(pickup.pos)<42.0:
   if pickup.kind=="ammo":
    commando_ammo=mini(180,commando_ammo+35)
    commando_message="AMUNISI +35"
   else:
    commando_health=minf(100.0,commando_health+25.0)
    commando_message="MEDKIT +25 HP"
   commando_pickups.remove_at(i)
   _save_game()
  elif pickup.life<=0.0: commando_pickups.remove_at(i)
 for i in range(commando_explosions.size()-1,-1,-1):
  commando_explosions[i].life-=dt
  if commando_explosions[i].life<=0.0: commando_explosions.remove_at(i)
 if commando_world_x>=4650.0 and not commando_boss_active and not commando_boss_defeated:
  commando_boss_active=true
  commando_boss_hp=30.0
  commando_message="BOSS MUNCUL • HANCURKAN KENDARAAN LAPIS BAJA"
 if commando_boss_active:
  if commando_boss_hp<=0.0:
   commando_boss_active=false
   commando_boss_defeated=true
   coins_wallet+=250
   diamonds_wallet+=3
   points_wallet+=500
   score+=1000
   mode="win"
   last_played_mode="metal_slug"
   _save_game()

 if commando_health<=0.0:
  mode="over"
  last_played_mode="metal_slug"
  _save_game()

func _draw_commando():
 draw_rect(Rect2(0,0,W,H),Color("#182a32"))
 draw_rect(Rect2(0,0,W,315),Color("#7e9a9c"))
 for i in range(9):
  var bx=fposmod(i*180.0-commando_camera*0.22,1100.0)-80.0
  draw_rect(Rect2(bx,165,80,150),Color("#536b64"))
  draw_rect(Rect2(bx+15,190,18,32),Color("#d2b98d"))
  draw_rect(Rect2(bx+48,190,18,32),Color("#d2b98d"))
 draw_rect(Rect2(0,315,W,225),Color("#514536"))
 for i in range(28):
  var x=fposmod(i*80.0-commando_camera,2240.0)
  draw_rect(Rect2(x,315,3,225),Color("#62533e"))
  draw_line(Vector2(x,320),Vector2(x+30,315),Color("#827052"),2)
 for i in range(5):
  var x=200.0+i*180.0-commando_camera*0.4
  if x>-80 and x<W+80:
   draw_rect(Rect2(x,255,72,60),Color("#3d5142"),true,5)
   draw_rect(Rect2(x+10,265,52,20),Color("#65775b"),true,3)
 if commando_boss_active:
  draw_rect(Rect2(690,275,190,82),Color("#343d3b"),true,12)
  draw_rect(Rect2(720,245,105,45),Color("#59685a"),true,8)
  draw_circle(Vector2(735,358),22,Color("#20282b"))
  draw_circle(Vector2(840,358),22,Color("#20282b"))
  draw_rect(Rect2(815,285,85,13),Color("#303b40"),true,5)
  draw_line(Vector2(810,291),Vector2(930,291),Color("#252e34"),9)
  draw_rect(Rect2(282,77,396*commando_boss_hp/30.0,14),Color("#d94b45"),true,5)
 for enemy in commando_enemies:
  var ex=enemy.pos.x-commando_camera
  if ex>-50 and ex<W+50:
   draw_rect(Rect2(ex-12,enemy.pos.y-58,24,38),Color("#8d493c"),true,5)
   draw_circle(Vector2(ex,enemy.pos.y-68),13,Color("#c99b70"))
   draw_rect(Rect2(ex-18,enemy.pos.y-27,36,8),Color("#24384a"),true,3)
   draw_line(Vector2(ex+commando_facing*8,enemy.pos.y-43),Vector2(ex+commando_facing*34,enemy.pos.y-40),Color("#202b35"),5)
 for bullet in commando_bullets:
  var bx=bullet.pos.x-commando_camera
  draw_line(Vector2(bx,bullet.pos.y),Vector2(bx-commando_facing*18,bullet.pos.y),Color("#ffe28a"),4)
 for bullet in commando_enemy_bullets:
  draw_circle(Vector2(bullet.pos.x-commando_camera,bullet.pos.y),5,Color("#ff765e"))
 for grenade in commando_grenade_list:
  draw_circle(Vector2(grenade.pos.x-commando_camera,grenade.pos.y),8,Color("#d7d5a0"))
 for pickup in commando_pickups:
  var item_pos=Vector2(pickup.pos.x-commando_camera,pickup.pos.y)
  if item_pos.x>-30 and item_pos.x<W+30:
   var item_color=Color("#f2c94c") if pickup.kind=="ammo" else Color("#42d68b")
   draw_rect(Rect2(item_pos.x-13,item_pos.y-13,26,26),item_color,true,6)
   _txt("A" if pickup.kind=="ammo" else "+",item_pos.x-6,item_pos.y+6,16,Color("#182a32"))
 for explosion in commando_explosions:
  draw_circle(Vector2(explosion.pos.x-commando_camera,explosion.pos.y),42.0*(1.0-explosion.life/0.35),Color(1.0,0.55,0.16,0.45))
 var px=commando_world_x-commando_camera
 draw_circle(Vector2(px,commando_player_y-68),14,Color("#d6a47c"))
 draw_rect(Rect2(px-15,commando_player_y-56,30,42),Color("#315b84"),true,5)
 draw_rect(Rect2(px-17,commando_player_y-19,13,19),Color("#242b37"),true,3)
 draw_rect(Rect2(px+4,commando_player_y-19,13,19),Color("#242b37"),true,3)
 draw_rect(Rect2(px-18,commando_player_y-84,36,9),Color("#303b40"),true,3)
 draw_line(Vector2(px+commando_facing*6,commando_player_y-42),Vector2(px+commando_facing*52,commando_player_y-42),Color("#283541"),7)
 draw_rect(Rect2(18,14,420,44),Color(0.02,0.04,0.06,0.78),true,8)
 _txt("TATA COMMANDO • MISI 01",30,42,17,Color("#ffe28a"))
 _txt("HP %d  AMMO %d  GRANAT %d"%[int(commando_health),commando_ammo,commando_grenades],500,42,16,Color.WHITE)
 _draw_game_exit_button()
 _draw_commando_controls()
 if commando_boss_active:
  draw_rect(Rect2(280,75,400,18),Color("#291e1c"),true,6)
  draw_rect(Rect2(282,77,396*commando_boss_hp/30.0,14),Color("#d94b45"),true,5)
  _txt("ARMORED BOSS",420,70,14,Color.WHITE)
 _txt(commando_message,275,100,13,Color("#ffe28a"))

func _draw_commando_controls():
 draw_circle(Vector2(125,430),78,Color(0.18,0.25,0.38,0.28))
 draw_circle(Vector2(125,430),58,Color(0.30,0.39,0.55,0.20))
 draw_arc(Vector2(125,430),78,0,TAU,64,Color(0.65,0.85,1.0,0.38),2.0)
 draw_circle(Vector2(125,430)+analog_axis*43.0,30,Color(0.55,0.85,1.0,0.42))
 for item in [{"p":Vector2(500,430),"t":"JUMP","c":Color("#3985a9")},{"p":Vector2(690,430),"t":"FIRE","c":Color("#bd573f")},{"p":Vector2(855,430),"t":"GRENADE","c":Color("#98743c")}]:
  draw_circle(item.p,49,item.c.darkened(0.25))
  draw_circle(item.p,41,item.c)
  _txt(item.t,item.p.x-35,item.p.y+6,15,Color.WHITE)

func _start(which):
 if which=="smackdown":
  mode="smack_character_select"
  smack_character_message="PILIH PEGULAT ANDALANMU"
  queue_redraw()
  return
 resume_snapshot={}
 last_played_mode=which
 mode="smackdown" if which=="smackdown_battle" else which
 game_paused=false
 analog_axis=Vector2.ZERO
 debris.clear()
 attack_timer=0.0
 attack_cooldown=0.0
 facing=1.0
 joystick_touch=-1
 jump_touch=-1
 race_gas=false
 race_brake=false
 race_gas_touch=-1
 race_brake_touch=-1
 if which=="metal_slug": _commando_start()
 if which=="smackdown_battle":
  smack_player=Vector2(310,300)
  smack_enemy=Vector2(650,300)
  smack_player_hp=100.0
  smack_enemy_hp=100.0
  smack_timer=180.0
  smack_finish_pose_time=0.0
  smack_cd=0.0
  smack_special_cd=0.0
  smack_combo_count=0
  smack_combo_timer=0.0
  smack_enemy_guard_timer=0.0
  smack_enemy_guard_cd=3.2
  smack_message="DEKATI LAWAN!"
  smack_anim="idle"
  smack_anim_timer=0.0
  smack_enemy_anim="idle"
  smack_enemy_anim_timer=0.0
  smack_enemy_attack_cd=1.0
  smack_throw_phase=0
  smack_throw_timer=0.0
  smack_throw_enemy_y=300.0
  smack_pin_meter=0.0
  smack_pin_active=false
  smack_reward_paid=false
  smack_winner=false
  if smack_tournament:
   var opponents=["THE ROOKIE","IRON GIANT","THE CHAMPION"]
   smack_opponent_name=opponents[clampi(smack_tournament_match-1,0,2)]
   smack_enemy_power=1.0+float(maxi(0,smack_tournament_match-1))*0.22
   smack_enemy_hp=100.0+float(maxi(0,smack_tournament_match-1))*22.0
  else:
   smack_opponent_name="RIVAL"
   smack_enemy_power=1.0
 if which=="moto":
  race_x=480.0
  race_speed=145.0
  race_distance=0.0
  race_elapsed=0.0
  race_lap_elapsed=0.0
  race_last_lap_time=0.0
  race_lap=1
  race_rivals.clear()
  race_spawn=0.4
  race_position=21
  race_overtakes=0
  race_reward_paid=false
  race_reward_coins=0
  race_reward_diamonds=0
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
 if which=="wild":
  wild_player=Vector2(475,270)
  wild_message="Selamat datang! Kumpulkan bahan untuk bertahan hidup."
 adventure_level=adventure_unlocked_level if which=="adventure" else 1
 adventure_lives=5 if not owned_items["heart"] else 6
 _load_adventure_level()
 snake=[Vector2i(10,10),Vector2i(9,10),Vector2i(8,10)]
 dir=Vector2i.RIGHT
 food=Vector2i(18,10)
 tick=0
 ball=Vector2(480,390)
 ballv=Vector2(220,-250)
 paddle=480
 _reset_bricks()

func _smack_update(dt):
 smack_timer=maxf(0.0,smack_timer-dt)
 smack_cd=maxf(0.0,smack_cd-dt)
 smack_special_cd=maxf(0.0,smack_special_cd-dt)
 smack_guard_timer=maxf(0.0,smack_guard_timer-dt)
 smack_dodge_timer=maxf(0.0,smack_dodge_timer-dt)
 smack_dodge_cd=maxf(0.0,smack_dodge_cd-dt)
 smack_combo_timer=maxf(0.0,smack_combo_timer-dt)
 smack_enemy_guard_timer=maxf(0.0,smack_enemy_guard_timer-dt)
 smack_enemy_guard_cd=maxf(0.0,smack_enemy_guard_cd-dt)
 if smack_combo_timer<=0.0: smack_combo_count=0
 smack_anim_timer=maxf(0.0,smack_anim_timer-dt)
 smack_enemy_anim_timer=maxf(0.0,smack_enemy_anim_timer-dt)
 # End short opponent reactions explicitly; otherwise strike/stagger can remain
 # active forever and prevent the CPU wrestler from returning to locomotion.
 if smack_enemy_anim_timer<=0.0 and smack_enemy_anim in ["guard","strike","stagger"]:
  smack_enemy_anim="idle"
 if smack_enemy_anim=="pinned" and smack_enemy_anim_timer<=0.0 and smack_enemy_hp>0.0:
  smack_enemy_anim="fall"
  smack_enemy_anim_timer=0.38
 elif smack_enemy_anim=="fall" and smack_enemy_anim_timer<=0.0 and smack_enemy_hp>0.0:
  smack_enemy_anim="getup"
  smack_enemy_anim_timer=0.72
 elif smack_enemy_anim=="getup" and smack_enemy_anim_timer<=0.0:
  smack_enemy_anim="idle"
 smack_enemy_attack_cd=maxf(0.0,smack_enemy_attack_cd-dt)
 var axis=analog_axis.x if joystick_touch!=-1 else Input.get_axis("ui_left","ui_right")
 if smack_throw_phase>0:
  smack_throw_timer=maxf(0.0,smack_throw_timer-dt)
  if smack_throw_phase==1:
   var lift_t=1.0-smack_throw_timer/0.30
   smack_enemy.y=lerpf(smack_throw_enemy_y,smack_throw_enemy_y-58.0,smoothstep(0.0,1.0,lift_t))
   if smack_throw_timer<=0.0:
    smack_throw_phase=2
    smack_throw_timer=0.28
    smack_enemy_anim="slam"
    smack_enemy_anim_timer=0.28
  elif smack_throw_phase==2:
   var slam_t=1.0-smack_throw_timer/0.28
   smack_enemy.y=lerpf(smack_throw_enemy_y-58.0,smack_throw_enemy_y+8.0,smoothstep(0.0,1.0,slam_t))
   if smack_throw_timer<=0.0:
    smack_throw_phase=3
    smack_throw_timer=0.72
    smack_enemy.y=smack_throw_enemy_y
    smack_enemy_anim="fall"
    smack_enemy_anim_timer=1.25
  else:
   smack_enemy.y=smack_throw_enemy_y
   if smack_throw_timer<=0.0:
    smack_throw_phase=0
    smack_throw_enemy_y=300.0
 else:
  var player_speed=(287.5 if owned_items.get("smack_speed",false) else 250.0)*float(smack_character_roster[smack_selected_character].speed)
  var move_axis=axis
  if smack_dodge_timer>0.0 and absf(move_axis)<0.12:
   move_axis=-signf(smack_enemy.x-smack_player.x)
  var move_speed=player_speed*(2.45 if smack_dodge_timer>0.0 else 1.0)
  smack_player.x=clampf(smack_player.x+move_axis*move_speed*dt,110.0,850.0)
  if smack_anim_timer<=0.0 and smack_throw_phase==0:
   # Return completed one-shot actions to a stable locomotion state instead of
   # leaving the player frozen in the final punch/guard/dodge pose.
   smack_anim="walk" if absf(axis)>0.08 else "idle"
  var dx=smack_player.x-smack_enemy.x
  if smack_throw_phase==0 and absf(dx)<145.0 and smack_combo_count>=2 and smack_enemy_guard_cd<=0.0 and smack_enemy_anim=="idle":
   smack_enemy_guard_timer=0.62
   smack_enemy_guard_cd=3.2
   smack_enemy_anim="guard"
   smack_enemy_anim_timer=0.62
  if smack_throw_phase==0 and smack_enemy_hp>0.0 and smack_player_hp>0.0 and (smack_enemy_anim=="idle" or smack_enemy_anim=="stagger"):
   if absf(dx)>86.0:
    smack_enemy.x+=signf(dx)*105.0*dt
   elif smack_enemy_attack_cd<=0.0:
    _smack_action("enemy")
    smack_enemy_attack_cd=1.5
  if smack_pin_active and smack_pin_meter<100.0:
   smack_pin_meter=maxf(0.0,smack_pin_meter-dt*7.0)
  if smack_enemy_hp<=0.0 or smack_player_hp<=0.0 or smack_pin_meter>=100.0:
   smack_winner=smack_enemy_hp<=0.0 or smack_pin_meter>=100.0
   smack_message="KEMENANGAN! PINFALL!" if smack_winner else "KAMU KALAH!"
   if smack_winner and smack_tournament and smack_tournament_match>=3:
    smack_champion_title=true
   if smack_winner and not smack_reward_paid:
    coins_wallet+=100
    diamonds_wallet+=3
    points_wallet+=150
    smack_reward_paid=true
    _save_game()
   mode="smack_finish"
  elif smack_timer<=0.0:
   smack_winner=smack_player_hp>smack_enemy_hp
   smack_message="MENANG ANGKA!" if smack_winner else "KALAH ANGKA!"
   if smack_winner and smack_tournament and smack_tournament_match>=3:
    smack_champion_title=true
   if smack_winner and not smack_reward_paid:
    coins_wallet+=100
    diamonds_wallet+=3
    points_wallet+=150
    smack_reward_paid=true
    _save_game()
   mode="smack_finish"
 
func _start_smack_tournament():
 smack_tournament=true
 smack_tournament_match=1
 _start("smackdown")

func _advance_smack_tournament():
 smack_tournament_match+=1
 _start("smackdown")

func _smack_combo_damage(base_damage:float)->float:
 smack_combo_count=mini(smack_combo_count+1,5)
 smack_combo_timer=1.65
 var multiplier=1.0+float(smack_combo_count-1)*0.12
 if smack_combo_count>=5:
  smack_message="KOMBO MAKSIMUM! x%.2f"%multiplier
 if smack_enemy_guard_timer>0.0:
  smack_message="LAWAN MENAHAN KOMBO!"
  return base_damage*multiplier*0.42
 return base_damage*multiplier


func _smack_character_select_click(p:Vector2):
 if p.x<150 and p.y<100:
  mode="menu"
  return
 if p.y>=150 and p.y<=390:
  var col=clampi(int((p.x-270.0)/220.0),0,2)
  var row=clampi(int((p.y-150.0)/120.0),0,1)
  var idx=row*3+col
  if idx<smack_character_roster.size():
   var fighter=smack_character_roster[idx]
   if bool(smack_unlocked_characters.get(str(idx),false)):
    smack_selected_character=idx
    smack_character_message=fighter.name+" DIPILIH"
   else:
    var cost=int(fighter.price)
    var currency=str(fighter.currency)
    if currency=="KOIN" and coins_wallet>=cost:
     coins_wallet-=cost
     smack_unlocked_characters[str(idx)]=true
     smack_selected_character=idx
     smack_character_message=fighter.name+" TERBUKA!"
     _save_game()
    elif currency=="DIAMOND" and diamonds_wallet>=cost:
     diamonds_wallet-=cost
     smack_unlocked_characters[str(idx)]=true
     smack_selected_character=idx
     smack_character_message=fighter.name+" TERBUKA!"
     _save_game()
    else:
     smack_character_message="SALDO BELUM CUKUP"
 if p.x>=690 and p.y>=420:
  _start("smackdown_battle")
 elif p.x<240 and p.y>=420:
  mode="menu"
 queue_redraw()

func _draw_smack_character_select():
 draw_rect(Rect2(0,0,W,H),Color("#070e1c"))
 for i in range(26):
  var x=float((i*137)%960)
  draw_circle(Vector2(x,30.0+float(i%4)*17.0),2.5,Color(0.25,0.65,1.0,0.35))
 draw_rect(Rect2(18,16,924,508),Color("#101e35"),true,18)
 draw_rect(Rect2(25,23,910,494),Color("#2479b7"),false,3,true)
 _txt("TATA SMACKDOWN / CHARACTER LOCK",48,58,26,Color("#8fe6ff"))
 _txt("KOIN: %d     DIAMOND: %d"%[coins_wallet,diamonds_wallet],650,58,17,Color("#ffe28a"))
 var selected=smack_character_roster[smack_selected_character]
 draw_rect(Rect2(45,92,205,310),Color("#172b46"),true,12)
 # Reuse the actual in-match anime fighter renderer for the large roster preview.
 # This keeps the selected face, hairstyle, proportions and costume consistent in battle.
 _smack_draw_fighter(Vector2(147,270+sin(smack_timer*2.4)*2.0),selected.shirt,selected.skin,true)
 _txt(selected.name,61,365,17,Color("#ffffff"))
 _txt(selected.role,76,390,12,Color("#8fe6ff"))
 _txt("POWER %.0f  SPEED %.0f  DEF %.0f"%[selected.power*100.0,selected.speed*100.0,selected.defense*100.0],285,425,15,Color("#d8e8fa"))
 _txt("PILIH PEGULAT",330,90,22,Color("#ffe28a"))
 for idx in range(smack_character_roster.size()):
  var fighter=smack_character_roster[idx]
  var x=275.0+float(idx%3)*220.0
  var y=110.0+float(int(idx/3))*142.0
  var unlocked=bool(smack_unlocked_characters.get(str(idx),false))
  var chosen=idx==smack_selected_character
  draw_rect(Rect2(x,y,205,128),Color("#164a70") if chosen else Color("#1a2b42"),true,10)
  draw_rect(Rect2(x,y,205,128),Color("#5bd8ff") if chosen else Color("#52677e"),false,2,true)
  # Compact anime portrait: swept hair, sharp eyes and a shaped shoulder silhouette.
  draw_colored_polygon(PackedVector2Array([
   Vector2(x+16,y+67),Vector2(x+21,y+47),Vector2(x+34,y+39),
   Vector2(x+61,y+39),Vector2(x+76,y+51),Vector2(x+80,y+69),
   Vector2(x+70,y+86),Vector2(x+25,y+86)
  ]),fighter.shirt.darkened(0.18))
  draw_circle(Vector2(x+48,y+42),18,fighter.skin)
  draw_colored_polygon(PackedVector2Array([
   Vector2(x+29,y+38),Vector2(x+30,y+23),Vector2(x+41,y+29),
   Vector2(x+45,y+15),Vector2(x+53,y+28),Vector2(x+65,y+20),
   Vector2(x+64,y+36),Vector2(x+55,y+31),Vector2(x+42,y+34)
  ]),Color("#151b29"))
  draw_line(Vector2(x+43,y+41),Vector2(x+48,y+40),Color("#202638"),2.0)
  draw_line(Vector2(x+54,y+40),Vector2(x+59,y+41),Color("#202638"),2.0)
  draw_line(Vector2(x+47,y+52),Vector2(x+55,y+52),Color("#70413d"),1.5)
  draw_line(Vector2(x+31,y+72),Vector2(x+65,y+72),fighter.shirt.lightened(0.4),2.0)
  _txt(fighter.name,x+86,y+34,14,Color.WHITE)
  _txt(fighter.role,x+86,y+55,10,Color("#8fe6ff"))
  if unlocked:
   _txt("DIPILIH" if chosen else "TERBUKA",x+86,y+91,13,Color("#9cffb0"))
  else:
   _txt("%d %s"%[fighter.price,fighter.currency],x+86,y+91,12,Color("#ffd36e"))
   draw_circle(Vector2(x+184,y+101),12,Color("#101827"))
   _txt("L",x+180,y+106,13,Color("#ffd36e"))
 _txt(smack_character_message,310,468,17,Color("#ffe28a"))
 draw_rect(Rect2(45,438,180,55),Color("#294b70"),true,9)
 _txt("KEMBALI",91,473,18,Color.WHITE)
 draw_rect(Rect2(700,438,215,55),Color("#087fb8"),true,9)
 _txt("MULAI BERTARUNG",719,473,17,Color.WHITE)

func _smack_action(action:String):
 if mode!="smackdown": return
 var close=absf(smack_player.x-smack_enemy.x)<145.0
 if action=="guard":
  smack_guard_timer=1.25 if owned_items.get("smack_guard",false) else 0.9
  smack_anim="guard"
  smack_anim_timer=0.9
  smack_message="SIAP BERTAHAN!"
 elif action=="dodge":
  if smack_dodge_cd>0.0:
   smack_message="HINDAR SIAP %.1f DETIK"%smack_dodge_cd
   return
  smack_dodge_cd=2.4
  smack_dodge_timer=0.42
  smack_anim="dodge"
  smack_anim_timer=0.42
  smack_message="MENGELAK! SERANG BALIK!"
 elif action=="enemy":
  if smack_dodge_timer>0.0:
   smack_message="SERANGAN LAWAN MELENCENG!"
   smack_enemy_anim="stagger"
   smack_enemy_anim_timer=0.24
   return
  var incoming=7.0*smack_enemy_power
  if smack_guard_timer>0.0:
   incoming*=0.10 if owned_items.get("smack_guard",false) else 0.18
   smack_anim="guard"
   smack_anim_timer=0.32
   smack_message="BLOKIR BERHASIL!"
  else:
   smack_anim="hit"
   smack_anim_timer=0.35
   smack_message="LAWAN MENYERANG!"
  smack_player_hp=maxf(0.0,smack_player_hp-incoming)
  smack_enemy_anim="strike"
  smack_enemy_anim_timer=0.28
  _smack3d_spawn_effect("impact",smack_player.x,Color("#ffbd65"))
 elif action=="pin":
  if smack_enemy_hp>0.0 and smack_enemy_hp<=42.0 and close:
   smack_pin_active=true
   smack_pin_meter=minf(100.0,smack_pin_meter+34.0)
   smack_anim="pin"
   smack_anim_timer=1.25
   smack_enemy_anim="pinned"
   smack_enemy_anim_timer=1.25
   smack_message="PIN! TAHAN!"
  else:
   smack_message="LEMAHKAN LAWAN DULU!"
 elif action=="finisher":
  if smack_special_cd>0.0: return
  smack_special_cd=10.0
  if close:
   smack_enemy_hp=maxf(0.0,smack_enemy_hp-_smack_combo_damage(34.0*float(smack_character_roster[smack_selected_character].power)*(1.2 if owned_items.get("smack_power",false) else 1.0)))
   smack_anim="finisher"
   smack_anim_timer=0.8
   _smack3d_spawn_effect("finisher",(smack_player.x+smack_enemy.x)*0.5,Color("#70dcff"))
   smack_enemy_anim="fall"
   smack_enemy_anim_timer=1.25
   smack_message="SIGNATURE FINISHER!"
  else:
   smack_message="DEKATI LAWAN!"
 elif action=="grapple":
  if smack_cd>0.0: return
  smack_cd=0.9
  if close and smack_throw_phase==0 and smack_enemy_anim!="fall" and smack_enemy_anim!="getup":
   smack_enemy_hp=maxf(0.0,smack_enemy_hp-_smack_combo_damage(18.0*float(smack_character_roster[smack_selected_character].power)*(1.2 if owned_items.get("smack_power",false) else 1.0)))
   smack_enemy.x=clampf(smack_player.x+signf(smack_enemy.x-smack_player.x)*48.0,110.0,850.0)
   smack_throw_enemy_y=smack_enemy.y
   smack_throw_phase=1
   smack_throw_timer=0.30
   smack_anim="slam"
   smack_anim_timer=0.90
   _smack3d_spawn_effect("finisher",(smack_player.x+smack_enemy.x)*0.5,Color("#ffd36e"))
   smack_enemy_anim="lift"
   smack_enemy_anim_timer=0.58
   smack_message="ANGKATAN! BANTING!"
  elif close:
   smack_message="LAWAN BELUM SIAP!"
  else:
   smack_message="TERLALU JAUH!"
 else:
  if smack_cd>0.0: return
  smack_cd=0.48
  if close:
   smack_enemy_hp=maxf(0.0,smack_enemy_hp-_smack_combo_damage(10.0*float(smack_character_roster[smack_selected_character].power)*(1.2 if owned_items.get("smack_power",false) else 1.0)))
   smack_anim="strike"
   smack_anim_timer=0.32
   _smack3d_spawn_effect("impact",(smack_player.x+smack_enemy.x)*0.5,Color("#ff9d72"))
   smack_enemy_anim="stagger"
   smack_enemy_anim_timer=0.3
   smack_message="PUKULAN TELAK!"
  else:
   smack_message="DEKATI LAWAN!"
 queue_redraw()

func _start_tetris():
 mode="tetris"
 last_played_mode="tetris"
 resume_snapshot={}
 game_paused=false
 tetris_score=0
 tetris_lines=0
 tetris_level=1
 tetris_gravity=0.0
 tetris_reward_paid=false
 tetris_board=[]
 for y in range(20):
  var row=[]
  for x in range(10): row.append(0)
  tetris_board.append(row)
 tetris_piece=_tetris_random_shape()
 tetris_next_piece=_tetris_random_shape()
 tetris_pos=Vector2i(3,0)
 if not _tetris_fits(tetris_piece,tetris_pos): _tetris_finish()

func _tetris_random_shape():
 var shapes=[
  [Vector2i(0,1),Vector2i(1,1),Vector2i(2,1),Vector2i(3,1)],
  [Vector2i(1,0),Vector2i(2,0),Vector2i(1,1),Vector2i(2,1)],
  [Vector2i(1,0),Vector2i(0,1),Vector2i(1,1),Vector2i(2,1)],
  [Vector2i(1,0),Vector2i(2,0),Vector2i(0,1),Vector2i(1,1)],
  [Vector2i(0,0),Vector2i(1,0),Vector2i(1,1),Vector2i(2,1)],
  [Vector2i(0,0),Vector2i(0,1),Vector2i(1,1),Vector2i(2,1)],
  [Vector2i(2,0),Vector2i(0,1),Vector2i(1,1),Vector2i(2,1)]
 ]
 return shapes[randi_range(0,shapes.size()-1)].duplicate()

func _tetris_fits(shape:Array,origin:Vector2i)->bool:
 for cell in shape:
  var x=origin.x+cell.x
  var y=origin.y+cell.y
  if x<0 or x>=10 or y>=20: return false
  if y>=0 and tetris_board[y][x]!=0: return false
 return true

func _tetris_move(dx:int):
 var target=tetris_pos+Vector2i(dx,0)
 if _tetris_fits(tetris_piece,target): tetris_pos=target

func _tetris_rotate():
 var rotated=[]
 var min_x=99
 var min_y=99
 for cell in tetris_piece:
  var p=Vector2i(-cell.y,cell.x)
  rotated.append(p)
  min_x=mini(min_x,p.x)
  min_y=mini(min_y,p.y)
 for i in range(rotated.size()): rotated[i]-=Vector2i(min_x,min_y)
 for kick in [0,-1,1,-2,2]:
  if _tetris_fits(rotated,tetris_pos+Vector2i(kick,0)):
   tetris_piece=rotated
   tetris_pos.x+=kick
   return

func _tetris_soft_drop():
 if _tetris_fits(tetris_piece,tetris_pos+Vector2i(0,1)):
  tetris_pos.y+=1
  tetris_score+=1
 else:
  _tetris_lock_piece()

func _tetris_hard_drop():
 var distance=0
 while _tetris_fits(tetris_piece,tetris_pos+Vector2i(0,1)):
  tetris_pos.y+=1
  distance+=1
 tetris_score+=distance*2
 _tetris_lock_piece()

func _tetris_update(dt:float):
 if mode!="tetris" or game_paused: return
 tetris_gravity+=dt
 var speeds=[0.78,0.52,0.34]
 var interval=maxf(0.075,speeds[tetris_difficulty]/(1.0+float(tetris_level-1)*0.12))
 while tetris_gravity>=interval and mode=="tetris":
  tetris_gravity-=interval
  if _tetris_fits(tetris_piece,tetris_pos+Vector2i(0,1)):
   tetris_pos.y+=1
  else:
   _tetris_lock_piece()

func _tetris_lock_piece():
 for cell in tetris_piece:
  var x=tetris_pos.x+cell.x
  var y=tetris_pos.y+cell.y
  if y<0:
   _tetris_finish()
   return
  if x>=0 and x<10 and y<20: tetris_board[y][x]=1+((cell.x+cell.y+tetris_lines)%7)
 var cleared=0
 var y=19
 while y>=0:
  var full=true
  for x in range(10):
   if tetris_board[y][x]==0: full=false; break
  if full:
   tetris_board.remove_at(y)
   var empty=[]
   for x in range(10): empty.append(0)
   tetris_board.insert(0,empty)
   cleared+=1
  else:
   y-=1
 if cleared>0:
  var points=[0,100,300,500,800]
  tetris_score+=points[cleared]*tetris_level
  tetris_lines+=cleared
  tetris_level=1+int(tetris_lines/10)
 tetris_piece=tetris_next_piece
 tetris_next_piece=_tetris_random_shape()
 tetris_pos=Vector2i(3,0)
 tetris_gravity=0.0
 if not _tetris_fits(tetris_piece,tetris_pos): _tetris_finish()
 _save_game()

func _tetris_finish():
 if tetris_reward_paid: return
 tetris_reward_paid=true
 score=tetris_score
 best_scores["tetris"]=maxi(int(best_scores.get("tetris",0)),tetris_score)
 var reward_coins=mini(100,10+int(tetris_lines)*2)
 var reward_diamonds=int(tetris_lines/10)
 coins_wallet+=reward_coins
 diamonds_wallet+=reward_diamonds
 points_wallet+=tetris_score
 mode="over"
 _save_game()

func _tetris_cell_color(kind:int)->Color:
 var palettes=[
  [Color("#55d6a5"),Color("#f2d35e"),Color("#65b8f4"),Color("#e887bd"),Color("#f29a5e"),Color("#9a8cf2"),Color("#8cda68")],
  [Color("#20f6ff"),Color("#f5fb68"),Color("#4b8cff"),Color("#ff5edb"),Color("#ff9850"),Color("#a66bff"),Color("#6dff9b")],
  [Color("#8ec5a5"),Color("#e6d58c"),Color("#8eb9d8"),Color("#d6a5bd"),Color("#d5a27d"),Color("#b0a3d8"),Color("#b2d18a")],
  [Color("#f7f7f7"),Color("#a7b8c9"),Color("#748ba6"),Color("#e1e9f0"),Color("#c4d4e4"),Color("#8fa3ba"),Color("#d9e2ec")]
 ]
 return palettes[tetris_skin%palettes.size()][clampi(kind-1,0,6)]

func _draw_tetris_setup():
 draw_rect(Rect2(0,0,W,H),Color("#081321"))
 draw_rect(Rect2(18,18,924,504),Color("#17283e"),true,22)
 _txt("TETRIS • GAME BOY EDITION",275,78,29,Color("#d7f1a5"))
 _txt("PILIH TINGKAT KESULITAN",350,135,18,Color.WHITE)
 var names=["MUDAH","SEDANG","SULIT"]
 for i in range(3):
  var x=135+i*235
  var fill=Color("#3c805f") if tetris_difficulty==i else Color("#2b4561")
  draw_rect(Rect2(x,165,205,100),fill,true,12)
  draw_rect(Rect2(x+5,170,195,90),Color("#d9f2b0") if tetris_difficulty==i else Color("#6e8aa5"),false,2,true)
  _txt(names[i],x+55,220,22,Color.WHITE)
 _txt("MODEL BALOK",390,305,17,Color("#c9e6ad"))
 draw_rect(Rect2(350,320,260,52),Color("#355a72"),true,9)
 _txt(["KLASIK","NEON","PASTEL","MONOKROM"][tetris_skin],420,353,20,Color.WHITE)
 _txt("Ketuk untuk mengganti model balok",330,393,14,Color("#bfd0df"))
 draw_rect(Rect2(300,420,360,55),Color("#287b63"),true,10)
 _txt("MULAI BERMAIN",385,455,20,Color.WHITE)
 draw_rect(Rect2(35,42,140,42),Color("#35516e"),true,8)
 _txt("‹ KEMBALI",52,70,16,Color.WHITE)

func _draw_tetris():
 var bg=Color("#b7c99b") if tetris_skin==0 else (Color("#081522") if tetris_skin==1 else (Color("#dce8df") if tetris_skin==2 else Color("#263342")))
 var panel=Color("#d8e7b5") if tetris_skin==0 else (Color("#12283a") if tetris_skin==1 else (Color("#eef4ed") if tetris_skin==2 else Color("#35485d")))
 var ink=Color("#243b31") if tetris_skin==0 else (Color("#d7f7ff") if tetris_skin==1 else (Color("#31483e") if tetris_skin==2 else Color("#f2f5f7")))
 draw_rect(Rect2(0,0,W,H),bg)
 draw_rect(Rect2(18,18,924,504),panel,true,18)
 _txt("TETRIS",385,45,24,ink)
 _txt("LEVEL %02d"%tetris_level,55,115,22,ink)
 _txt("SKOR",55,165,15,ink)
 _txt(str(tetris_score),55,195,25,ink)
 _txt("GARIS",55,245,15,ink)
 _txt(str(tetris_lines),55,275,25,ink)
 _txt("REKOR",55,325,15,ink)
 _txt(str(best_scores.get("tetris",0)),55,355,22,ink)
 draw_rect(Rect2(330,54,238,432),Color("#253b35"),true,7)
 draw_rect(Rect2(339,63,220,420),Color("#9db58b") if tetris_skin==0 else Color("#07111d"),true,2)
 for y in range(20):
  for x in range(10):
   var cell=tetris_board[y][x]
   var rect=Rect2(340+x*22,64+y*21,21,20)
   if cell>0:
    draw_rect(rect,_tetris_cell_color(cell),true,3)
    draw_rect(Rect2(rect.position.x+3,rect.position.y+3,15,3),Color(1,1,1,0.35),true,1)
   else:
    draw_rect(rect,Color(0.08,0.15,0.13,0.12),false,1)
 for cell in tetris_piece:
  var x=tetris_pos.x+cell.x
  var y=tetris_pos.y+cell.y
  if y>=0 and y<20 and x>=0 and x<10:
   var rect=Rect2(340+x*22,64+y*21,21,20)
   draw_rect(rect,_tetris_cell_color(1+((cell.x+cell.y+tetris_lines)%7)),true,3)
   draw_rect(Rect2(rect.position.x+3,rect.position.y+3,15,3),Color(1,1,1,0.4),true,1)
 _txt("NEXT",620,95,17,ink)
 for cell in tetris_next_piece:
  var rect=Rect2(655+cell.x*25,125+cell.y*25,23,23)
  draw_rect(rect,_tetris_cell_color(1+((cell.x+cell.y)%7)),true,3)
 draw_rect(Rect2(780,52,145,42),Color("#42677a"),true,8)
 _txt("MODEL GANTI",795,79,14,Color.WHITE)
 _txt("PUTAR",800,210,20,ink)
 draw_circle(Vector2(850,250),55,Color("#3f7c63") if tetris_skin==0 else Color("#287b8e"))
 draw_arc(Vector2(850,250),47,0,TAU,40,Color("#e3f4d4"),3)
 _txt("↻",827,265,42,Color.WHITE)
 draw_rect(Rect2(710,355,100,62),Color("#55718a"),true,12)
 _txt("TURUN",725,392,16,Color.WHITE)
 draw_rect(Rect2(820,355,105,62),Color("#287b63"),true,12)
 _txt("JATUHKAN",826,392,14,Color.WHITE)
 draw_circle(Vector2(110,440),45,Color("#42677a"))
 draw_circle(Vector2(110,440),34,Color("#8ba98c"))
 _txt("‹",99,454,32,ink)
 draw_circle(Vector2(235,440),45,Color("#42677a"))
 draw_circle(Vector2(235,440),34,Color("#8ba98c"))
 _txt("›",224,454,32,ink)
 draw_rect(Rect2(20,52,104,34),Color("#263f5d"),true,7)
 _txt("JEDA",48,75,14,Color.WHITE)
 _txt("ROTASI: ↑ / X    JATUHKAN: SPASI    MODEL: C",330,510,12,ink)

func _smack_draw_tapered_limb(start:Vector2, finish:Vector2, width:float, base:Color, highlight:Color):
 var delta=finish-start
 if delta.length_squared()<0.01:
  return
 var normal=Vector2(-delta.y,delta.x).normalized()
 var start_w=width*0.56
 var end_w=width*0.38
 var points=PackedVector2Array([
  start+normal*start_w,
  start-normal*start_w,
  finish-normal*end_w,
  finish+normal*end_w
 ])
 draw_colored_polygon(points,base.darkened(0.16))
 var inner=PackedVector2Array([
  start+normal*(start_w*0.72),
  start-normal*(start_w*0.72),
  finish-normal*(end_w*0.72),
  finish+normal*(end_w*0.72)
 ])
 draw_colored_polygon(inner,base)
 draw_line(start+normal*(start_w*0.28),finish+normal*(end_w*0.22),highlight, maxf(1.2,width*0.09))
 draw_circle(start,start_w*0.78,base)
 draw_circle(finish,end_w*0.82,base.darkened(0.04))


func _smack_draw_fighter(pos:Vector2, shirt:Color, skin:Color, is_player:bool, variant:int=0):
 var facing=1.0 if is_player else -1.0
 var enemy_down=not is_player and (smack_enemy_anim=="fall" or smack_enemy_anim=="pinned")
 var active=smack_anim_timer>0.0
 var t=1.0-smack_anim_timer
 var pulse=sin(t*PI)
 var moving=(absf(analog_axis.x)>0.08 and is_player) or (not is_player and absf(smack_player.x-smack_enemy.x)>88.0)
 var gait=sin(t*18.0) if active else (sin(smack_timer*13.0) if moving else 0.0)
 var breathing=sin(smack_timer*3.4)*1.7
 var impact_recoil=sin(clampf(t,0.0,1.0)*PI*2.0)
 if enemy_down:
  var fall_t=1.0-clampf(smack_enemy_anim_timer/1.25,0.0,1.0)
  var settle=sin(fall_t*PI*0.5)
  var down=pos+Vector2(0,24+settle*8)
  draw_circle(pos+Vector2(0,77),38,Color(0,0,0,0.25))
  # Boots, bent knees and shorts remain distinct while lying on the mat.
  draw_line(down+Vector2(-32,4),down+Vector2(-61,15),Color("#202833"),13.0)
  draw_line(down+Vector2(-61,15),down+Vector2(-76,11),Color("#101923"),10.0)
  draw_line(down+Vector2(18,4),down+Vector2(48,15),Color("#202833"),13.0)
  draw_line(down+Vector2(48,15),down+Vector2(65,10),Color("#101923"),10.0)
  draw_colored_polygon(PackedVector2Array([down+Vector2(-30,-5),down+Vector2(18,-10),down+Vector2(39,9),down+Vector2(-12,16)]),shirt.darkened(0.18))
  draw_colored_polygon(PackedVector2Array([down+Vector2(-28,-4),down+Vector2(7,-11),down+Vector2(20,4),down+Vector2(-13,12)]),shirt)
  draw_line(down+Vector2(-8,-2),down+Vector2(-47,-16),shirt.lightened(0.12),13.0)
  draw_line(down+Vector2(14,0),down+Vector2(50,-15),shirt.darkened(0.12),13.0)
  draw_circle(down+Vector2(-47,-16),7,skin)
  draw_circle(down+Vector2(50,-15),7,skin)
  draw_circle(down+Vector2(-48,0),16,skin)
  draw_arc(down+Vector2(-48,0),16,PI,TAU,18,Color("#51352f"),3.0)
  # Distinct anime fringe, eye and cheek mark remain visible in the knockdown pose.
  draw_colored_polygon(PackedVector2Array([
   down+Vector2(-62,-7),down+Vector2(-61,-22),down+Vector2(-52,-17),
   down+Vector2(-48,-29),down+Vector2(-40,-17),down+Vector2(-32,-22),
   down+Vector2(-34,-8),down+Vector2(-45,-13)
  ]),Color("#211c2a"))
  draw_line(down+Vector2(-55,-3),down+Vector2(-49,-4),Color("#25202a"),2.0)
  draw_line(down+Vector2(-43,6),down+Vector2(-37,5),Color("#8d454c",0.8),2.0)
  # Brief impact glint follows the landing animation.
  if smack_enemy_anim_timer>0.72:
   draw_arc(pos+Vector2(0,42),24,PI*1.08,PI*1.92,18,Color("#ffe18a",0.65),2.5)
  return
 var body=Vector2(0.0,absf(gait)*-2.5-breathing)
 var left_arm=Vector2(-31,18)
 var right_arm=Vector2(31,18)
 var left_leg=Vector2(-12,38)
 var right_leg=Vector2(12,38)
 if moving:
  left_leg+=Vector2(gait*8.0,absf(gait)*-5.0)
  right_leg+=Vector2(-gait*8.0,absf(gait)*5.0)
 if is_player and active:
  if smack_anim=="dodge":
   body=Vector2(-facing*12.0,-10.0-8.0*pulse)
   left_arm=Vector2(-38.0,27.0)
   right_arm=Vector2(34.0,24.0)
   left_leg=Vector2(-24.0,38.0)
   right_leg=Vector2(25.0,34.0)
  elif smack_anim=="strike":
   right_arm=Vector2(31.0+facing*(24.0+25.0*pulse),-5.0-17.0*pulse)
   left_arm=Vector2(-34.0-5.0*pulse,12.0+4.0*pulse)
   body=Vector2(facing*(5.0*pulse+impact_recoil*2.0),-2.0*pulse+impact_recoil*2.5)
  elif smack_anim=="slam" or smack_anim=="grapple":
   left_arm=Vector2(-43,-22-13*pulse)
   right_arm=Vector2(45,-22-13*pulse)
   left_leg+=Vector2(-5.0*pulse,0.0)
   right_leg+=Vector2(5.0*pulse,0.0)
   body=Vector2(facing*8.0*pulse,-7.0*pulse)
  elif smack_anim=="finisher":
   left_arm=Vector2(-43,-27-13*pulse)
   right_arm=Vector2(43,-27-13*pulse)
   body=Vector2(0.0,-7.0*pulse)
  elif smack_anim=="pin":
   left_arm=Vector2(-42,30)
   right_arm=Vector2(42,30)
   left_leg=Vector2(-17,43)
   right_leg=Vector2(17,43)
   body=Vector2(facing*13.0*pulse,11.0+4.0*pulse)
 elif not is_player and smack_enemy_anim=="guard":
  body=Vector2(-facing*3.0,-2.0)
  left_arm=Vector2(-38.0,-8.0)
  right_arm=Vector2(38.0,-8.0)
  left_leg=Vector2(-15.0,39.0)
  right_leg=Vector2(15.0,39.0)
 elif not is_player and smack_enemy_anim=="getup":
  body=Vector2(0.0,-8.0*pulse)
  left_arm=Vector2(-38,30.0-12.0*pulse)
  right_arm=Vector2(38,30.0-12.0*pulse)
 elif not is_player and smack_enemy_anim=="lift":
  var airborne=sin((1.0-clampf(smack_enemy_anim_timer/0.58,0.0,1.0))*PI)
  body=Vector2(0.0,-17.0-8.0*airborne)
  left_arm=Vector2(-43.0-5.0*airborne,-24.0-8.0*airborne)
  right_arm=Vector2(43.0+5.0*airborne,-24.0-8.0*airborne)
  left_leg=Vector2(-20.0-5.0*airborne,38.0-5.0*airborne)
  right_leg=Vector2(20.0+5.0*airborne,38.0-5.0*airborne)
 elif not is_player and smack_enemy_anim=="slam":
  var impact=1.0-clampf(smack_enemy_anim_timer/0.28,0.0,1.0)
  body=Vector2(0.0,13.0-5.0*sin(impact*PI))
  left_arm=Vector2(-45.0-8.0*impact,27.0+7.0*impact)
  right_arm=Vector2(45.0+8.0*impact,27.0+7.0*impact)
  left_leg=Vector2(-24.0,40.0-6.0*impact)
  right_leg=Vector2(24.0,40.0-6.0*impact)
 elif not is_player and smack_enemy_anim=="stagger":
  var recoil=sin((1.0-clampf(smack_enemy_anim_timer/0.3,0.0,1.0))*PI)
  body=Vector2(-facing*(7.0+13.0*recoil),2.0-5.0*recoil)
  left_arm=Vector2(-39.0-7.0*recoil,8.0-8.0*recoil)
  right_arm=Vector2(39.0+7.0*recoil,8.0-8.0*recoil)
  left_leg+=Vector2(-4.0*recoil,0.0)
  right_leg+=Vector2(4.0*recoil,0.0)
 elif not is_player and active and smack_anim in ["strike","slam","grapple","finisher"]:
  body=Vector2(-facing*10.0*pulse,3.0*pulse)
  left_arm=Vector2(-39,8.0-13.0*pulse)
  right_arm=Vector2(39,8.0-13.0*pulse)
  left_leg+=Vector2(-5.0*pulse,0)
  right_leg+=Vector2(5.0*pulse,0)
 var p=pos+body
 var build_width=[1.0,1.12,1.28,0.9,1.05,1.18][posmod(variant,6)]
 var leg_scale=[0.98,1.04,1.12,1.08,1.0,1.1][posmod(variant,6)]
 var thigh_weight=[1.0,1.08,1.22,0.9,1.04,1.16][posmod(variant,6)]
 var arm_weight=[1.0,1.06,1.2,0.92,1.02,1.14][posmod(variant,6)]
 # Ground contact and cast shadow; airborne opponent shadow tightens under the body.
 var airborne_shadow=not is_player and (smack_enemy_anim=="lift" or smack_enemy_anim=="slam")
 draw_circle(pos+Vector2(0,77),25 if airborne_shadow else 34,Color(0,0,0,0.20 if airborne_shadow else 0.24))
 if not is_player and smack_enemy_anim=="slam" and smack_enemy_anim_timer>0.12:
  var impact_strength=clampf(smack_enemy_anim_timer/0.28,0.0,1.0)
  draw_arc(pos+Vector2(0,72),18.0+impact_strength*12.0,0.0,TAU,24,Color("#f6d477",0.5),2.0)

 # Full thigh masses with tapered contours, not isolated stick-like segments.
 var left_knee=p+left_leg+Vector2(-7,17*leg_scale)
 var right_knee=p+right_leg+Vector2(8,17*leg_scale)
 draw_colored_polygon(PackedVector2Array([
  p+left_leg+Vector2(-9,-3),p+left_leg+Vector2(2,-5),
  left_knee+Vector2(5,-3),left_knee+Vector2(1,6),
  left_knee+Vector2(-9,5),left_knee+Vector2(-13,-1)
 ]),skin.darkened(0.08))
 draw_colored_polygon(PackedVector2Array([
  p+right_leg+Vector2(-2,-5),p+right_leg+Vector2(10,-3),
  right_knee+Vector2(13,-1),right_knee+Vector2(8,5),
  right_knee+Vector2(-2,6),right_knee+Vector2(-5,-3)
 ]),skin)
 draw_line(p+left_leg+Vector2(-3,1),left_knee+Vector2(-3,-3),skin.lightened(0.18),2.0)
 draw_line(p+right_leg+Vector2(4,1),right_knee+Vector2(4,-3),skin.lightened(0.12),2.0)
 _smack_draw_tapered_limb(p+left_leg,left_knee,11.0*thigh_weight,skin,skin.lightened(0.18))
 _smack_draw_tapered_limb(p+right_leg,right_knee,11.0*thigh_weight,skin,skin.lightened(0.14))
 _smack_draw_tapered_limb(left_knee+Vector2(-2,3),left_knee+Vector2(-6,16),10.0,skin.darkened(0.08),skin.lightened(0.12))
 _smack_draw_tapered_limb(right_knee+Vector2(2,3),right_knee+Vector2(6,16),10.0,skin.darkened(0.12),skin.lightened(0.08))
 draw_circle(left_knee,5.5*thigh_weight,skin.lightened(0.04))
 draw_circle(right_knee,5.5*thigh_weight,skin.darkened(0.04))
 draw_line(p+left_leg+Vector2(-3,5),left_knee+Vector2(-2,-2),skin.lightened(0.2),2.0)
 draw_line(p+right_leg+Vector2(3,5),right_knee+Vector2(2,-2),skin.lightened(0.12),2.0)
 # Wrestling boots and articulated ankles.
 draw_colored_polygon(PackedVector2Array([
  p+left_leg+Vector2(-18,24),p+left_leg+Vector2(-5,23),
  p+left_leg+Vector2(-3,31),p+left_leg+Vector2(-19,33)
 ]),Color("#0c131c"))
 draw_colored_polygon(PackedVector2Array([
  p+right_leg+Vector2(3,23),p+right_leg+Vector2(17,24),
  p+right_leg+Vector2(19,33),p+right_leg+Vector2(2,31)
 ]),Color("#0c131c"))
 draw_line(p+left_leg+Vector2(-7,18),p+left_leg+Vector2(-12,27),Color("#8391a0"),2.0)
 draw_line(p+right_leg+Vector2(8,18),p+right_leg+Vector2(13,27),Color("#596879"),2.0)
 # Shorts, waist band and torso silhouette.
 # Hip shelf and shorts follow the pelvis curve; upper thighs tuck beneath the waist.
 draw_colored_polygon(PackedVector2Array([
  p+Vector2(-23*build_width,15),p+Vector2(-17*build_width,19),
  p+Vector2(-13,31),p+Vector2(-7,39),p+Vector2(0,42),
  p+Vector2(8,39),p+Vector2(14,31),p+Vector2(20*build_width,19),
  p+Vector2(24*build_width,15),p+Vector2(19*build_width,39),
  p+Vector2(9,46),p+Vector2(-9,46),p+Vector2(-19*build_width,39)
 ]),shirt.darkened(0.38))
 draw_colored_polygon(PackedVector2Array([
  p+Vector2(-17*build_width,19),p+Vector2(-8,25),p+Vector2(0,27),
  p+Vector2(9,25),p+Vector2(18*build_width,19),
  p+Vector2(14,35),p+Vector2(5,40),p+Vector2(-6,40),p+Vector2(-14,35)
 ]),shirt.darkened(0.22))
 draw_line(p+Vector2(-18,18),p+Vector2(18,18),Color("#151d2a"),5.0)
 draw_arc(p+Vector2(-13,24),9.0,0.25,1.5,12,shirt.lightened(0.12),1.6)
 draw_arc(p+Vector2(13,24),9.0,1.65,2.9,12,shirt.darkened(0.08),1.6)
 # Continuous athletic torso: broad rib cage, tapered waist and connected hips.
 draw_colored_polygon(PackedVector2Array([
  p+Vector2(-25*build_width,-7),p+Vector2(-19*build_width,-13),
  p+Vector2(-8*build_width,-15),p+Vector2(0,-12),
  p+Vector2(9*build_width,-15),p+Vector2(20*build_width,-12),
  p+Vector2(26*build_width,-5),p+Vector2(23*build_width,13),
  p+Vector2(16*build_width,27),p+Vector2(9,31),
  p+Vector2(-9,31),p+Vector2(-17*build_width,26),
  p+Vector2(-24*build_width,12)
 ]),shirt.darkened(0.32))
 # Lit center plane follows the chest into the abdomen, avoiding blocky halves.
 draw_colored_polygon(PackedVector2Array([
  p+Vector2(-18*build_width,-7),p+Vector2(-10,-12),
  p+Vector2(-2,-10),p+Vector2(0,-5),p+Vector2(0,27),
  p+Vector2(-10,27),p+Vector2(-19*build_width,12)
 ]),shirt.lightened(0.13))
 draw_colored_polygon(PackedVector2Array([
  p+Vector2(-2,-10),p+Vector2(9*build_width,-12),
  p+Vector2(20*build_width,-6),p+Vector2(23*build_width,11),
  p+Vector2(15*build_width,25),p+Vector2(2,28)
 ]),shirt.darkened(0.18))
 # Pectoral arcs and oblique lines create a continuous muscular chest shape.
 draw_arc(p+Vector2(-10,-3),11.0,0.15,2.75,18,shirt.lightened(0.34),2.0)
 draw_arc(p+Vector2(10,-3),11.0,0.38,2.98,18,shirt.darkened(0.12),2.0)
 draw_line(p+Vector2(-15,8),p+Vector2(-9,24),shirt.darkened(0.2),2.0)
 draw_line(p+Vector2(15,8),p+Vector2(9,24),shirt.darkened(0.28),2.0)
 # Connected shoulder-to-wrist anatomy: elbow position follows each attack pose.
 var left_shoulder=p+Vector2(-17*build_width,-5)
 var right_shoulder=p+Vector2(17*build_width,-5)
 var left_wrist=p+left_arm+Vector2(-2,7)
 var right_wrist=p+right_arm+Vector2(2,7)
 var left_elbow=left_shoulder.lerp(left_wrist,0.57)+Vector2(-2,1)
 var right_elbow=right_shoulder.lerp(right_wrist,0.57)+Vector2(2,1)
 # Deltoid caps overlap the upper-arm joints to avoid visible gaps.
 draw_circle(left_shoulder,9.0*arm_weight,shirt.lightened(0.12))
 draw_circle(right_shoulder,9.0*arm_weight,shirt.darkened(0.1))
 _smack_draw_tapered_limb(left_shoulder,left_elbow,14.0*arm_weight,shirt,shirt.lightened(0.2))
 _smack_draw_tapered_limb(right_shoulder,right_elbow,14.0*arm_weight,shirt,shirt.lightened(0.16))
 # Forearms now span the actual elbow-to-wrist distance in every animation pose.
 draw_circle(left_elbow,6.2*arm_weight,skin.darkened(0.04))
 draw_circle(right_elbow,6.2*arm_weight,skin.darkened(0.04))
 _smack_draw_tapered_limb(left_elbow,left_wrist,10.5*arm_weight,skin,skin.lightened(0.18))
 _smack_draw_tapered_limb(right_elbow,right_wrist,10.5*arm_weight,skin,skin.lightened(0.14))
 draw_line(left_elbow+Vector2(-2,-2),left_wrist+Vector2(-2,-3),skin.lightened(0.2),2.0)
 draw_line(right_elbow+Vector2(2,-2),right_wrist+Vector2(2,-3),skin.lightened(0.12),2.0)
 # Wrist tape and compact fists finish each arm silhouette.
 draw_line(left_wrist+Vector2(-3,-3),left_wrist+Vector2(3,2),Color("#e7e9ec"),4.0)
 draw_line(right_wrist+Vector2(-3,-3),right_wrist+Vector2(3,2),Color("#e7e9ec"),4.0)
 draw_circle(left_wrist,5.8,skin)
 draw_circle(right_wrist,5.8,skin)
 # Neck, jaw, ears and hair; face is angled toward the opponent.
 # Neck blends into the trapezius and jaw instead of looking like a separate block.
 draw_colored_polygon(PackedVector2Array([
  p+Vector2(-13,-12),p+Vector2(-10,-20),p+Vector2(-6,-25),
  p+Vector2(6,-25),p+Vector2(10,-20),p+Vector2(13,-12),
  p+Vector2(8,-5),p+Vector2(-8,-5)
 ]),skin.darkened(0.12))
 draw_colored_polygon(PackedVector2Array([
  p+Vector2(-9,-16),p+Vector2(-5,-23),p+Vector2(4,-23),
  p+Vector2(8,-15),p+Vector2(5,-8),p+Vector2(-6,-8)
 ]),skin.lightened(0.08))
 draw_line(p+Vector2(-18,-8),p+Vector2(-6,-13),skin.darkened(0.18),2.2)
 draw_line(p+Vector2(18,-8),p+Vector2(6,-13),skin.darkened(0.18),2.2)
 draw_circle(p+Vector2(0,-23),15,skin)
 draw_colored_polygon(PackedVector2Array([
  p+Vector2(-15,-27),p+Vector2(-11,-38),p+Vector2(-2,-41),
  p+Vector2(9,-37),p+Vector2(15,-28),p+Vector2(10,-25),
  p+Vector2(-3,-29)
 ]),Color("#171b25"))
 draw_circle(p+Vector2(14*facing,-22),3.0,skin.darkened(0.08))
 draw_line(p+Vector2(4*facing,-23),p+Vector2(10*facing,-22),Color("#24212a"),2.0)
 draw_line(p+Vector2(5*facing,-15),p+Vector2(11*facing,-15),Color("#70443b"),1.5)
 draw_line(p+Vector2(-8,-30),p+Vector2(-2,-33),Color("#25212a"),2.0)
 draw_circle(p+Vector2(-4,-27),2.0,Color("#f2c6a4",0.5))
 # Anime wrestler finish: angular anatomy, expressive eye and signature spiked hair.
 # Layered chest and abdominal planes give the body a sculpted 2.5D silhouette.
 draw_colored_polygon(PackedVector2Array([
  p+Vector2(-16,-4),p+Vector2(-4,-8),p+Vector2(0,-4),
  p+Vector2(0,7),p+Vector2(-13,8)
 ]),shirt.lightened(0.22))
 draw_colored_polygon(PackedVector2Array([
  p+Vector2(3,-7),p+Vector2(15,-4),p+Vector2(18,7),
  p+Vector2(4,9),p+Vector2(1,2)
 ]),shirt.darkened(0.12))
 # Subtle abdominal segmentation and centerline follow the torso taper.
 for ab in range(2):
  var ay=10.0+float(ab)*6.0
  var half_width=6.5-float(ab)*1.2
  draw_line(p+Vector2(-half_width,ay),p+Vector2(-1,ay+1.0),shirt.darkened(0.36),1.5)
  draw_line(p+Vector2(1,ay+1.0),p+Vector2(half_width,ay),shirt.darkened(0.3),1.5)
 draw_line(p+Vector2(0,-6),p+Vector2(0,25),shirt.darkened(0.22),1.2)
 # Angular deltoids and forearm highlights replace the rounded toy-like look.
 draw_colored_polygon(PackedVector2Array([
  p+Vector2(-27,-7),p+Vector2(-18,-14),p+Vector2(-10,-7),
  p+left_arm+Vector2(-2,1),p+left_arm+Vector2(-8,5)
 ]),shirt.lightened(0.16))
 draw_colored_polygon(PackedVector2Array([
  p+Vector2(27,-7),p+Vector2(18,-14),p+Vector2(10,-7),
  p+right_arm+Vector2(2,1),p+right_arm+Vector2(8,5)
 ]),shirt.darkened(0.18))
 draw_line(p+left_arm+Vector2(-5,2),p+left_arm+Vector2(-4,7),skin.lightened(0.18),2.0)
 draw_line(p+right_arm+Vector2(5,2),p+right_arm+Vector2(4,7),skin.darkened(0.12),2.0)
 # Anime face: sharp jaw, focused eye, eyebrow and a clear nose/mouth profile.
 draw_colored_polygon(PackedVector2Array([
  p+Vector2(-12,-29),p+Vector2(-9,-38),p+Vector2(2,-40),
  p+Vector2(13,-33),p+Vector2(14,-20),p+Vector2(7,-10),
  p+Vector2(-5,-11),p+Vector2(-13,-20)
 ]),skin.lightened(0.06))
 var eye_x=7.0*facing
 var strain=0.0
 var mouth_open=0.0
 if is_player and active and smack_anim in ["strike","slam","grapple","finisher"]:
  strain=0.75+0.25*pulse
  mouth_open=0.45+0.55*pulse
 elif not is_player and smack_enemy_anim in ["stagger","slam","lift"]:
  strain=0.9
  mouth_open=0.8
 elif is_player and active and smack_anim=="dodge":
  strain=0.55
 draw_colored_polygon(PackedVector2Array([
  p+Vector2(eye_x-5,-27+strain*2.0),p+Vector2(eye_x,-30+strain*3.0),
  p+Vector2(eye_x+5,-27+strain*2.0),p+Vector2(eye_x,-23)
 ]),Color("#f5f5f2"))
 draw_circle(p+Vector2(eye_x,-26+strain),2.0,Color("#182538"))
 draw_line(p+Vector2(eye_x-5,-31+strain*3.0),p+Vector2(eye_x+5,-32+strain*3.0),Color("#24202a"),2.4)
 draw_line(p+Vector2(11*facing,-21),p+Vector2(14*facing,-18),skin.darkened(0.28),1.5)
 if mouth_open>0.2:
  draw_circle(p+Vector2(9*facing,-14),2.0+mouth_open*1.5,Color("#48252b"))
  draw_arc(p+Vector2(9*facing,-14),2.0+mouth_open*1.5,0.0,TAU,12,Color("#d58b82"),1.0)
 else:
  draw_line(p+Vector2(6*facing,-14),p+Vector2(12*facing,-15),Color("#713f42"),1.8)
 # Six distinct anime hair silhouettes, tied to each wrestler's identity.
 var identity=posmod(variant,6)
 var hair_colors=[Color("#111a2a"),Color("#30202a"),Color("#171b25"),Color("#5a3020"),Color("#d1a23c"),Color("#17131f")]
 var hair=hair_colors[identity]
 if identity==0:
  draw_colored_polygon(PackedVector2Array([p+Vector2(-17,-27),p+Vector2(-20,-42),p+Vector2(-8,-37),p+Vector2(-5,-51),p+Vector2(3,-40),p+Vector2(12,-48),p+Vector2(12,-36),p+Vector2(20,-39),p+Vector2(15,-25),p+Vector2(7,-31),p+Vector2(-4,-29)]),hair)
 elif identity==1:
  draw_colored_polygon(PackedVector2Array([p+Vector2(-17,-27),p+Vector2(-19,-43),p+Vector2(-8,-38),p+Vector2(-3,-47),p+Vector2(2,-39),p+Vector2(14,-44),p+Vector2(17,-32),p+Vector2(13,-24),p+Vector2(2,-29),p+Vector2(-7,-27)]),hair)
 elif identity==2:
  draw_colored_polygon(PackedVector2Array([p+Vector2(-17,-27),p+Vector2(-22,-40),p+Vector2(-10,-38),p+Vector2(-13,-49),p+Vector2(-2,-40),p+Vector2(7,-52),p+Vector2(10,-39),p+Vector2(20,-42),p+Vector2(15,-25),p+Vector2(4,-29)]),hair)
 elif identity==3:
  draw_colored_polygon(PackedVector2Array([p+Vector2(-17,-27),p+Vector2(-18,-43),p+Vector2(-7,-40),p+Vector2(-1,-45),p+Vector2(8,-40),p+Vector2(18,-42),p+Vector2(17,-29),p+Vector2(9,-26),p+Vector2(-2,-30)]),hair)
 elif identity==4:
  draw_colored_polygon(PackedVector2Array([p+Vector2(-17,-27),p+Vector2(-20,-44),p+Vector2(-9,-39),p+Vector2(-4,-50),p+Vector2(4,-39),p+Vector2(15,-49),p+Vector2(13,-35),p+Vector2(21,-37),p+Vector2(15,-24),p+Vector2(3,-29)]),hair)
 else:
  draw_colored_polygon(PackedVector2Array([p+Vector2(-17,-27),p+Vector2(-20,-46),p+Vector2(-9,-39),p+Vector2(-4,-53),p+Vector2(3,-40),p+Vector2(12,-47),p+Vector2(11,-35),p+Vector2(20,-40),p+Vector2(15,-24),p+Vector2(5,-29)]),hair)
 draw_line(p+Vector2(-12,-37),p+Vector2(-5,-43),Color("#b9c9e0",0.72),2.0)
 draw_line(p+Vector2(1,-39),p+Vector2(8,-44),Color("#7185a5",0.65),1.6)
 # Face markings are identity-specific: scar, brow paint, or cheek stripe.
 if identity==1:
  draw_line(p+Vector2(-11,-21),p+Vector2(-4,-17),Color("#8f3c48"),2.0)
 elif identity==2:
  draw_line(p+Vector2(3,-19),p+Vector2(12,-17),Color("#25202a"),2.0)
 elif identity==4:
  draw_line(p+Vector2(-12,-23),p+Vector2(-5,-21),Color("#f2d27b"),2.5)
 elif identity==5:
  draw_line(p+Vector2(-12,-19),p+Vector2(-4,-16),Color("#d2a5a0"),2.0)
 # Costume piping, shoulder trim and roster-specific chest emblem.
 draw_line(p+Vector2(-14,18),p+Vector2(14,18),shirt.lightened(0.48),2.0)
 draw_line(p+Vector2(-18,-4),p+Vector2(-13,9),shirt.lightened(0.42),2.2)
 draw_line(p+Vector2(18,-4),p+Vector2(13,9),shirt.lightened(0.3),2.2)
 if identity==0:
  draw_colored_polygon(PackedVector2Array([p+Vector2(-3,-3),p+Vector2(0,-7),p+Vector2(4,-3),p+Vector2(0,2)]),Color("#e8f5ff",0.9))
 elif identity==1:
  draw_colored_polygon(PackedVector2Array([p+Vector2(-4,-4),p+Vector2(4,-4),p+Vector2(2,3),p+Vector2(-2,3)]),Color("#ffe2e6",0.95))
 elif identity==2:
  draw_line(p+Vector2(-5,-2),p+Vector2(5,-2),Color("#d8e0e8"),3.0)
  draw_line(p+Vector2(0,-6),p+Vector2(0,4),Color("#d8e0e8"),2.0)
 elif identity==3:
  draw_arc(p+Vector2(0,-2),5.0,0.0,TAU,16,Color("#b6d5ff"),2.0)
 elif identity==4:
  draw_colored_polygon(PackedVector2Array([p+Vector2(0,-7),p+Vector2(5,-2),p+Vector2(0,4),p+Vector2(-5,-2)]),Color("#fff0a8"))
 else:
  draw_line(p+Vector2(-5,-5),p+Vector2(5,3),Color("#b9c9e0"),2.5)
  draw_line(p+Vector2(5,-5),p+Vector2(-5,3),Color("#b9c9e0"),2.5)
 if active and is_player and smack_anim in ["strike","slam","grapple","finisher"]:
  draw_arc(pos+Vector2(facing*39,-3),25,-0.9,0.9,18,Color(1.0,0.86,0.42,0.72*(1.0-pulse*0.35)),3.0)
 if active and not is_player and smack_anim in ["strike","slam","grapple","finisher"]:
  draw_circle(pos+Vector2(-facing*25,-8),6.0,Color(1.0,0.45,0.32,0.35))
 # Short-lived sweat and impact flecks reinforce stagger and heavy contact.
 if not is_player and smack_enemy_anim in ["stagger","slam","lift"]:
  var hit_flash=clampf(1.0-smack_enemy_anim_timer/0.32,0.0,1.0)
  draw_line(p+Vector2(-facing*18,-39),p+Vector2(-facing*27,-47),Color(1.0,0.88,0.62,0.8-hit_flash*0.25),2.0)
  draw_line(p+Vector2(-facing*23,-34),p+Vector2(-facing*33,-37),Color(1.0,0.88,0.62,0.7),1.8)
 if active and is_player and smack_anim=="finisher":
  draw_arc(p+Vector2(facing*32,-4),31.0+10.0*pulse,-1.1,1.1,20,Color(0.55,0.82,1.0,0.55),2.5)

func _draw_smackdown():
  # Stadium bowl and roof trusses.
  draw_rect(Rect2(0,0,W,H),Color("#050914"))
  draw_colored_polygon(PackedVector2Array([Vector2(0,0),Vector2(960,0),Vector2(875,82),Vector2(85,82)]),Color("#080e1a"))
  draw_line(Vector2(28,22),Vector2(932,22),Color("#526781"),5.0)
  for tx in [90.0,300.0,510.0,720.0,900.0]:
   draw_line(Vector2(tx,22),Vector2(tx-32,112),Color("#34465f"),3.0)
  # Three audience tiers with individually lit spectators.
  for tier in range(3):
   var ty=73.0+float(tier)*29.0
   draw_rect(Rect2(0,ty,960,29),[Color("#18243a"),Color("#202b40"),Color("#111d30")][tier])
   for fan in range(76):
    var fx=7.0+float(fan)*12.6+float((fan+tier)%3)*2.0
    var fy=ty+7.0+float((fan*7+tier*11)%13)
    var fc=[Color("#d7dce8"),Color("#8ba2c4"),Color("#b84c64"),Color("#e2b76d"),Color("#3e91b7")][(fan*3+tier*2)%5]
    draw_rect(Rect2(fx-4.0,ty+22.0,8.0,3.0),Color("#080f1d",0.72),true,1)
    draw_circle(Vector2(fx,fy),2.4,fc)
    draw_line(Vector2(fx,fy+2),Vector2(fx,fy+8),fc.darkened(0.35),2.0)
    var cheer=sin(smack_timer*5.0+float(fan)*0.71+float(tier))
    if fan%5==0:
     draw_line(Vector2(fx-2,fy+4),Vector2(fx-5,fy-2.0-absf(cheer)*5.0),fc,1.7)
     draw_line(Vector2(fx+2,fy+4),Vector2(fx+5,fy-2.0-absf(cheer)*5.0),fc,1.7)
    if fan%9==0:
     draw_circle(Vector2(fx+2,fy-5),2.0,Color("#b9efff",0.85))
     draw_line(Vector2(fx+2,fy-8),Vector2(fx+2,fy-15-absf(cheer)*4.0),Color("#ffe28a",0.8),1.5)
  # Lighting beams and overhead spotlights.
  for light_i in range(4):
   var lx=[145.0,335.0,625.0,815.0][light_i]
   var sweep=sin(smack_timer*0.72+float(light_i)*1.7)*24.0
   var beam_alpha=0.035+0.025*(0.5+0.5*sin(smack_timer*2.0+float(light_i)))
   draw_colored_polygon(PackedVector2Array([Vector2(lx-12,32),Vector2(lx+12,32),Vector2(lx+125+sweep,208),Vector2(lx-125+sweep,208)]),Color(0.48,0.72,1.0,beam_alpha))
   draw_circle(Vector2(lx,34),10.0,Color("#fff0c2"))
   draw_circle(Vector2(lx,34),17.0,Color(0.45,0.72,1.0,0.12))
   for bulb in range(4):
    draw_circle(Vector2(lx-8.0+float(bulb)*5.0,34),2.0,Color("#fff6d9",0.75))
  # Main entrance LED screen and side displays.
  draw_rect(Rect2(350,60,260,68),Color("#080d18"),true,9)
  draw_rect(Rect2(357,66,246,56),Color("#102d50"),true,6)
  draw_rect(Rect2(364,72,232,44),Color("#07528a"),true,4)
  var screen_glow=0.5+0.5*sin(smack_timer*3.8)
  draw_rect(Rect2(350,60,260,68),Color("#080d18"),true,9)
  draw_rect(Rect2(357,66,246,56),Color("#102d50"),true,6)
  draw_rect(Rect2(364,72,232,44),Color("#07528a"),true,4)
  draw_rect(Rect2(369,77,222,34),Color(0.12,0.42,0.68,0.18+screen_glow*0.12),true,3)
  _txt("TATA  SMACKDOWN",385,101,21,Color("#e8f6ff"))
  _txt("LIVE  •  MAIN EVENT",405,117,9,Color("#ffe28a"))
  draw_line(Vector2(372,110),Vector2(588,110),Color(0.29,0.84,1.0,0.55+screen_glow*0.4),2.0)
  for sx in [42.0,875.0]:
   draw_rect(Rect2(sx,84,42,74),Color("#080e1b"),true,5)
   draw_rect(Rect2(sx+4,89,34,64),Color("#173d63"),true,3)
   draw_rect(Rect2(sx+7,93,28,54),Color(0.07,0.28,0.48,0.2+screen_glow*0.18),true,2)
   draw_line(Vector2(sx+8,98),Vector2(sx+34,98),Color("#4bdcff"),3.0)
   draw_line(Vector2(sx+8,108),Vector2(sx+34,108),Color("#e64d72"),3.0)
   _txt("LIVE",sx+8,135,9,Color("#f5d78d"))
  # Dark ringside floor, barricades and reflected light.
  draw_rect(Rect2(0,160,960,320),Color("#090f1b"))
  draw_rect(Rect2(0,178,960,30),Color("#18263a"))
  for bx in range(0,960,48):
   draw_line(Vector2(float(bx),180),Vector2(float(bx+12),207),Color("#50617a",0.48),2.0)
  for gi in range(7):
   var gx=90.0+float(gi)*130.0
   draw_colored_polygon(PackedVector2Array([Vector2(gx-34,210),Vector2(gx+34,210),Vector2(gx+82,420),Vector2(gx-82,420)]),Color(0.22,0.48,0.78,0.035))
  # Near-ring spectators behind the side barricades.
  for side in range(2):
   var side_x=12.0 if side==0 else 884.0
   for fan_near in range(6):
    var fx=side_x+float(fan_near)*12.0
    var fy=244.0+float((fan_near*13+side*7)%28)
    var fc=[Color("#d8dce8"),Color("#b94d66"),Color("#e2b76d"),Color("#5b9fca")][(fan_near+side*2)%4]
    draw_circle(Vector2(fx,fy),4.0,fc.darkened(0.12))
    draw_colored_polygon(PackedVector2Array([Vector2(fx-5,fy+4),Vector2(fx+5,fy+4),Vector2(fx+8,fy+25),Vector2(fx-8,fy+25)]),fc.darkened(0.35))
    var cheer_near=absf(sin(smack_timer*4.8+float(fan_near)*0.9))
    draw_line(Vector2(fx-3,fy+9),Vector2(fx-9,fy-2-cheer_near*7.0),fc,2.0)
    draw_line(Vector2(fx+3,fy+9),Vector2(fx+9,fy-2-cheer_near*7.0),fc,2.0)
   # Padded crowd barrier with metal uprights.
   var rail_y=292.0
   draw_line(Vector2(side_x-3,rail_y+3),Vector2(side_x+76,rail_y+3),Color("#050a12"),7.0)
   draw_line(Vector2(side_x-3,rail_y),Vector2(side_x+76,rail_y),Color("#d7e0ec"),3.0)
   draw_line(Vector2(side_x-3,rail_y+7),Vector2(side_x+76,rail_y+7),Color("#a83b55"),4.0)
   for post_i in range(4):
    var post_x=side_x+float(post_i)*25.0
    draw_rect(Rect2(post_x-2,rail_y-4,4,31),Color("#8293aa"))
    draw_circle(Vector2(post_x,rail_y-4),3.0,Color("#dce7f4"))
  # Broadcast camera operators and compact shoulder cameras at ringside.
  for cam_side in range(2):
   var cam_x=27.0 if cam_side==0 else 933.0
   var cam_y=326.0
   var cam_dir=1.0 if cam_side==0 else -1.0
   draw_colored_polygon(PackedVector2Array([Vector2(cam_x-16,cam_y+31),Vector2(cam_x-10,cam_y+27),Vector2(cam_x+10,cam_y+27),Vector2(cam_x+16,cam_y+31),Vector2(cam_x+10,cam_y+35),Vector2(cam_x-10,cam_y+35)]),Color(0,0,0,0.35))
   draw_colored_polygon(PackedVector2Array([Vector2(cam_x-8,cam_y+7),Vector2(cam_x+8,cam_y+7),Vector2(cam_x+12,cam_y+30),Vector2(cam_x-12,cam_y+30)]),Color("#202d43"))
   draw_circle(Vector2(cam_x,cam_y+2),7.0,Color("#c28e72"))
   draw_colored_polygon(PackedVector2Array([Vector2(cam_x-8,cam_y-1),Vector2(cam_x-5,cam_y-10),Vector2(cam_x+5,cam_y-10),Vector2(cam_x+8,cam_y-1)]),Color("#111a29"))
   draw_line(Vector2(cam_x-6,cam_y+28),Vector2(cam_x-12,cam_y+48),Color("#8c9bb0"),3.0)
   draw_line(Vector2(cam_x+6,cam_y+28),Vector2(cam_x+12,cam_y+48),Color("#8c9bb0"),3.0)
   draw_line(Vector2(cam_x,cam_y+28),Vector2(cam_x,cam_y+49),Color("#8c9bb0"),3.0)
   draw_rect(Rect2(cam_x-5+cam_dir*5,cam_y-5,22,13),Color("#263a55"),true,3)
   draw_rect(Rect2(cam_x+cam_dir*15,cam_y-3,8,9),Color("#0a1422"),true,2)
   draw_circle(Vector2(cam_x+cam_dir*22,cam_y+1),3.0,Color("#4bdcff",0.8))
   if int(smack_timer*3.0+float(cam_side))%2==0:
    draw_circle(Vector2(cam_x+cam_dir*5,cam_y-7),2.2,Color("#ff435f"))
   draw_line(Vector2(cam_x+cam_dir*2,cam_y+4),Vector2(cam_x+cam_dir*30,cam_y-8),Color("#b7c8dc",0.75),2.0)
  # Deep cast shadow, steel platform and illuminated ring apron.
  draw_colored_polygon(PackedVector2Array([Vector2(92,410),Vector2(868,410),Vector2(925,452),Vector2(35,452)]),Color(0,0,0,0.5))
  draw_colored_polygon(PackedVector2Array([Vector2(105,337),Vector2(855,337),Vector2(914,432),Vector2(46,432)]),Color("#182438"))
  draw_colored_polygon(PackedVector2Array([Vector2(105,337),Vector2(855,337),Vector2(914,420),Vector2(46,420)]),Color("#12385d"))
  for pi in range(8):
   var px=125.0+float(pi)*91.0
   draw_rect(Rect2(px,365,72,39),Color("#07101d"),true,4)
   draw_rect(Rect2(px+3,368,66,33),Color("#123f68"),true,3)
   draw_line(Vector2(px+8,374),Vector2(px+64,374),Color("#50cfff",0.8),2.0)
   draw_line(Vector2(px+8,395),Vector2(px+64,395),Color("#d84968",0.7),2.0)
  draw_rect(Rect2(350,376,260,28),Color("#07101d"),true,5)
  _txt("TATA WRESTLING",390,396,17,Color("#ffe28a"))
  # Raised ring canvas with visible beveled edge and fabric detail.
  draw_colored_polygon(PackedVector2Array([Vector2(105,154),Vector2(855,154),Vector2(914,337),Vector2(46,337)]),Color("#b7c4d8"))
  draw_colored_polygon(PackedVector2Array([Vector2(115,160),Vector2(845,160),Vector2(897,326),Vector2(63,326)]),Color("#26344b"))
  draw_colored_polygon(PackedVector2Array([Vector2(132,174),Vector2(828,174),Vector2(873,313),Vector2(87,313)]),Color("#d7dce6"))
  draw_colored_polygon(PackedVector2Array([Vector2(139,180),Vector2(821,180),Vector2(861,306),Vector2(99,306)]),Color("#78869b"))
  draw_colored_polygon(PackedVector2Array([Vector2(147,186),Vector2(813,186),Vector2(850,300),Vector2(110,300)]),Color("#59677e"))
  for mr in range(5):
   var my=194.0+float(mr)*24.0
   draw_line(Vector2(137,my),Vector2(823,my+float(mr)*1.2),Color("#dce5f3",0.16),1.0)
  for mm in range(46):
   var mx=155.0+float((mm*83)%650)
   var my2=192.0+float((mm*47)%108)
   draw_line(Vector2(mx,my2),Vector2(mx+7.0,my2-2.0),Color("#f4f6fa",0.17),1.0)
  draw_colored_polygon(PackedVector2Array([Vector2(147,186),Vector2(813,186),Vector2(850,300),Vector2(110,300)]),Color(0.58,0.78,1.0,0.08))
  # Branded canvas medallion and corner graphics add scale and broadcast polish.
  draw_colored_polygon(PackedVector2Array([Vector2(365,215),Vector2(595,215),Vector2(616,270),Vector2(344,270)]),Color("#172a43",0.82))
  draw_polyline(PackedVector2Array([Vector2(365,215),Vector2(595,215),Vector2(616,270),Vector2(344,270),Vector2(365,215)]),Color("#d6b66d",0.75),2.0,true)
  draw_circle(Vector2(480,242),25,Color("#0a1729",0.92))
  draw_arc(Vector2(480,242),29,0.0,TAU,40,Color("#48c9f3",0.85),2.5)
  _txt("TATA",458,247,13,Color("#f4d98d"))
  for corner_mark in [Vector2(190,205),Vector2(770,205),Vector2(160,285),Vector2(800,285)]:
   draw_circle(corner_mark,8,Color("#17263d",0.75))
   draw_arc(corner_mark,10,0.0,TAU,24,Color("#d74b68",0.75),2.0)
  # Fine canvas seams and padded edge highlights.
  for seam in range(1,7):
   var seam_x=150.0+float(seam)*92.0
   draw_line(Vector2(seam_x,188),Vector2(seam_x+float(seam-3)*4.0,299),Color("#e9f0fa",0.09),1.0)
  draw_line(Vector2(118,165),Vector2(842,165),Color("#ffffff",0.42),2.0)
  draw_line(Vector2(73,330),Vector2(887,330),Color("#0a1423",0.65),3.0)
  # Four metallic corner posts and padded turnbuckles.
  var posts=[Vector2(105,154),Vector2(855,154),Vector2(46,337),Vector2(914,337)]
  for idx in range(posts.size()):
   var pp=posts[idx]
   var ph=190.0 if idx<2 else 96.0
   draw_rect(Rect2(pp.x-9,pp.y-22,18,ph),Color("#27364d"),true,4)
   draw_rect(Rect2(pp.x-5,pp.y-20,5,ph-5),Color("#a9b8ca"),true,2)
   draw_rect(Rect2(pp.x-15,pp.y-22,30,16),Color("#d43f5c"),true,5)
   draw_rect(Rect2(pp.x-15,pp.y+5,30,15),Color("#101a2a"),true,4)
   draw_rect(Rect2(pp.x-15,pp.y+32,30,15),Color("#d43f5c"),true,4)
  # Three taut ropes with dark undersides and perspective side ropes.
  for ri in range(3):
   var ry=190.0+float(ri)*43.0
   draw_line(Vector2(105,ry+2),Vector2(855,ry+2),Color("#080d16"),7.0)
   draw_line(Vector2(105,ry),Vector2(855,ry),[Color("#f0f3f8"),Color("#e33d5a"),Color("#f0f3f8")][ri],4.0)
   draw_line(Vector2(46,337.0-float(ri)*42.0),Vector2(105,ry),Color("#dce6f4"),3.0)
   draw_line(Vector2(855,ry),Vector2(914,337.0-float(ri)*42.0),Color("#dce6f4"),3.0)
  for corner in posts:
   draw_circle(corner+Vector2(0,20),10,Color("#d9435d"))
   draw_circle(corner+Vector2(0,20),6,Color("#f47a8d"))
   draw_rect(Rect2(corner.x-13,corner.y+48,26,12),Color("#202d42"),true,4)
   draw_line(corner+Vector2(-10,corner.y*0.0+55),corner+Vector2(10,55),Color("#a9b8ca",0.65),2.0)
  # Steel access steps and ringside safety barrier at the near-left corner.
  draw_colored_polygon(PackedVector2Array([Vector2(48,344),Vector2(88,344),Vector2(112,371),Vector2(66,371)]),Color("#25364c"))
  for step in range(3):
   var step_y=348.0+float(step)*7.0
   draw_line(Vector2(54.0+float(step)*5.0,step_y),Vector2(88.0+float(step)*7.0,step_y),Color("#aebed0"),2.0)
  draw_line(Vector2(32,386),Vector2(102,386),Color("#dce5f2",0.6),3.0)
  draw_line(Vector2(32,386),Vector2(32,414),Color("#879bb5"),3.0)
  draw_line(Vector2(102,386),Vector2(102,414),Color("#879bb5"),3.0)
  draw_polyline(PackedVector2Array([Vector2(132,174),Vector2(828,174),Vector2(873,313),Vector2(87,313),Vector2(132,174)]),Color("#f4f6fb"),2.5,true)
  if smack_anim=="strike" and smack_anim_timer>0.0:
   var hit_t=1.0-smack_anim_timer/0.32
   var hit_pos=smack_enemy+Vector2(-signf(smack_enemy.x-smack_player.x)*30.0,-3.0)
   var hit_alpha=clampf(1.0-hit_t,0.0,1.0)
   draw_arc(hit_pos,18.0+hit_t*24.0,-0.9,1.8,28,Color(1.0,0.88,0.56,0.78*hit_alpha),3.5)
   for hit_i in range(6):
    var hit_angle=TAU*float(hit_i)/6.0+hit_t*0.8
    var hit_dir=Vector2(cos(hit_angle),sin(hit_angle))
    draw_line(hit_pos+hit_dir*12.0,hit_pos+hit_dir*(25.0+hit_t*12.0),Color(1.0,0.96,0.78,0.85*hit_alpha),2.2)
  if smack_throw_phase==2 or smack_throw_phase==3:
   var impact_pos=smack_enemy+Vector2(0,78)
   var impact_strength=1.0 if smack_throw_phase==2 else 0.55
   var impact_radius=28.0+(1.0-smack_throw_timer/0.72)*38.0
   draw_arc(impact_pos,impact_radius,0.0,TAU,48,Color(1.0,0.88,0.58,0.72*impact_strength),4.0)
   draw_arc(impact_pos,impact_radius*0.62,0.0,TAU,40,Color(0.88,0.94,1.0,0.5*impact_strength),2.0)
   for spark_i in range(8):
    var spark_angle=TAU*float(spark_i)/8.0
    var spark_start=impact_pos+Vector2(cos(spark_angle),sin(spark_angle))*impact_radius*0.72
    var spark_end=impact_pos+Vector2(cos(spark_angle),sin(spark_angle))*(impact_radius+13.0)
    draw_line(spark_start,spark_end,Color("#ffe5a1"),2.5)
  var player_style=smack_character_roster[smack_selected_character]
  var opponent_variant=posmod(abs(smack_opponent_name.hash()),smack_character_roster.size())
  if opponent_variant==smack_selected_character:
   opponent_variant=posmod(opponent_variant+1,smack_character_roster.size())
  var opponent_style=smack_character_roster[opponent_variant]
  if smack3d_viewport!=null:
   draw_texture_rect(smack3d_viewport.get_texture(),Rect2(120,126,720,218),false,Color.WHITE)
  else:
   _smack_draw_fighter(smack_player,player_style.shirt,player_style.skin,true,smack_selected_character)
   _smack_draw_fighter(smack_enemy,opponent_style.shirt.darkened(0.08),opponent_style.skin,false,opponent_variant)
  # Broadcast framing marks and synchronized camera flashes on big impacts.
  var broadcast_impact=(smack_anim=="strike" and smack_anim_timer>0.14) or smack_throw_phase==2
  var frame_alpha=0.42 if broadcast_impact else 0.16
  var frame_color=Color(0.55,0.86,1.0,frame_alpha)
  for frame_corner in [Vector2(122,158),Vector2(838,158),Vector2(122,316),Vector2(838,316)]:
   var frame_x=1.0 if frame_corner.x<480.0 else -1.0
   var frame_y=1.0 if frame_corner.y<240.0 else -1.0
   draw_line(frame_corner,frame_corner+Vector2(20.0*frame_x,0),frame_color,2.0)
   draw_line(frame_corner,frame_corner+Vector2(0,15.0*frame_y),frame_color,2.0)
  if broadcast_impact:
   var flash_alpha=0.12 if smack_anim=="strike" else 0.2
   for lens_x in [49.0,911.0]:
    var lens_direction=1.0 if lens_x<480.0 else -1.0
    draw_colored_polygon(PackedVector2Array([Vector2(lens_x,318),Vector2(lens_x+ lens_direction*10.0,318),Vector2(480,226),Vector2(480,252)]),Color(0.72,0.88,1.0,flash_alpha))
    draw_circle(Vector2(lens_x,318),8.0,Color(0.72,0.9,1.0,flash_alpha+0.18))
    draw_circle(Vector2(lens_x,318),3.0,Color("#f4fbff",0.9))
  draw_rect(Rect2(34,18,340,78),Color(0.04,0.07,0.13,0.92),true,12)
  draw_rect(Rect2(586,18,340,78),Color(0.04,0.07,0.13,0.92),true,12)
  _txt("TATA SMACKDOWN",48,45,20,Color("#ffe28a"))
  _txt("KAMU",48,70,12,Color("#a8e5ff"))
  _txt(smack_opponent_name,770,45,17,Color.WHITE)
  _txt("CPU",870,70,12,Color("#ffb0bd"))
  draw_rect(Rect2(48,76,300,11),Color("#293247"),true,5)
  draw_rect(Rect2(48,76,300*smack_player_hp/100.0,11),Color("#39d58a"),true,5)
  draw_rect(Rect2(602,76,300,11),Color("#293247"),true,5)
  draw_rect(Rect2(602,76,300*smack_enemy_hp/100.0,11),Color("#ef5368"),true,5)
  draw_rect(Rect2(414,20,132,62),Color("#111a2b"),true,12)
  _txt("%02d:%02d"%[int(smack_timer)/60,int(smack_timer)%60],440,60,24,Color.WHITE)
  if smack_tournament:
   _txt("TURNAMEN %d/3"%smack_tournament_match,410,104,13,Color("#8be9ff"))
  elif smack_champion_title:
   _txt("PEMEGANG SABUK JUARA",375,104,13,Color("#ffe28a"))
  if smack_combo_count>0 and smack_combo_timer>0.0:
   var combo_x=clampf(smack_combo_timer/1.65,0.0,1.0)
   draw_rect(Rect2(390,112,180,24),Color("#111a2b",0.9),true,7)
   draw_rect(Rect2(394,116,172*combo_x,16),Color("#ffb84d"),true,5)
   _txt("KOMBO x%.2f"% (1.0+float(smack_combo_count-1)*0.12),414,130,12,Color("#fff0bd"))
  draw_rect(Rect2(300,456,360,34),Color(0.04,0.07,0.13,0.82),true,9)
  _txt(smack_message,320,479,15,Color("#ffe28a"))
  draw_circle(Vector2(112,425),62,Color(0.12,0.19,0.31,0.82))
  draw_circle(Vector2(112,425)+analog_axis*34,23,Color("#a8dfff"))
  for item in [{"x":295.0,"name":"JAGA","color":Color("#318c75")},{"x":410.0,"name":"HINDAR","color":Color("#5c8fc7")},{"x":525.0,"name":"PUKUL","color":Color("#2477bd")},{"x":640.0,"name":"BANTING","color":Color("#b75a3f")},{"x":755.0,"name":"PIN","color":Color("#9b65bd")},{"x":870.0,"name":"FINISH","color":Color("#a52d59")}]:
   draw_circle(Vector2(item.x,425),31,item.color.darkened(0.3))
   draw_circle(Vector2(item.x,420),27,item.color)
   _txt(item.name,item.x-29,425,9,Color.WHITE)
  var dodge_label="SIAP" if smack_dodge_cd<=0.0 else "%.1fs"%smack_dodge_cd
  _txt(dodge_label,386,463,10,Color("#a8e5ff") if smack_dodge_cd<=0.0 else Color("#ffca8a"))
  draw_rect(Rect2(20,110,88,30),Color("#263f5d"),true,7)
  _txt("JEDA",43,131,13,Color.WHITE)

func _draw_smack_finish():
 _draw_smackdown()
 draw_rect(Rect2(230,170,500,220),Color("#101a2d"),true,18)
 _txt("PERTANDINGAN SELESAI",325,225,27,Color("#ffe28a"))
 _txt(smack_message,340,270,18,Color.WHITE)
 _txt("POSE KEMENANGAN" if smack_winner else "POSE KEKALAHAN",380,294,13,Color("#8be9ff") if smack_winner else Color("#ff9aa8"))
 var reward_text="SABUK JUARA DIRAIH!" if smack_tournament and smack_winner and smack_tournament_match>=3 else ("Hadiah: 100 koin + 3 diamond" if smack_winner else "Coba lagi dan rebut kemenangan")
 _txt(reward_text,300,310,17,Color("#8be9ff"))
 draw_rect(Rect2(285,330,170,48),Color("#287b63"),true,8)
 var next_label="LANJUT" if smack_tournament and smack_winner and smack_tournament_match<3 else ("ULANG TURNAMEN" if smack_tournament else "MULAI TURNAMEN")
 _txt(next_label,300,360,15,Color.WHITE)
 draw_rect(Rect2(505,330,170,48),Color("#416887"),true,8)
 _txt("KE LOBBY",550,360,17,Color.WHITE)


# 3D articulated wrestler prototype. The original 2D renderer remains as a safe fallback.
func _smack3d_setup():
 smack3d_viewport=SubViewport.new()
 smack3d_viewport.name="SmackDown3DViewport"
 smack3d_viewport.size=Vector2i(720,218)
 smack3d_viewport.transparent_bg=true
 smack3d_viewport.render_target_update_mode=SubViewport.UPDATE_WHEN_VISIBLE
 add_child(smack3d_viewport)
 var world=Node3D.new()
 world.name="SmackDown3DWorld"
 smack3d_world=world
 smack3d_viewport.add_child(world)
 var camera=Camera3D.new()
 camera.projection=Camera3D.PROJECTION_ORTHOGONAL
 camera.size=3.35
 camera.position=Vector3(0,1.52,8.5)
 world.add_child(camera)
 camera.look_at(Vector3(0,1.10,0),Vector3.UP)
 var key_light=DirectionalLight3D.new()
 key_light.rotation_degrees=Vector3(-35,-25,0)
 key_light.light_energy=1.25
 world.add_child(key_light)
 var fill_light=OmniLight3D.new()
 fill_light.position=Vector3(-3,3,4)
 fill_light.light_energy=0.7
 fill_light.omni_range=12.0
 world.add_child(fill_light)
 var rim_light=OmniLight3D.new()
 rim_light.position=Vector3(3,2,-2)
 rim_light.light_color=Color(0.25,0.62,1.0)
 rim_light.light_energy=1.4
 rim_light.omni_range=10.0
 world.add_child(rim_light)
 _smack3d_sync_roster()
 _smack3d_update(0.0)

func _smack3d_roster_variant(style:Dictionary)->int:
 var role=str(style.get("role",""))
 if role=="STRIKER":
  return 1
 if role=="POWERHOUSE" or role=="HEAVYWEIGHT":
  return 2
 return 0

func _smack3d_is_valid_wrestler_asset(asset_path:String)->bool:
 if asset_path.is_empty() or not ResourceLoader.exists(asset_path):
  return false
 var packed=load(asset_path) as PackedScene
 if packed==null:
  return false
 var candidate=packed.instantiate()
 if not candidate is Node3D:
  candidate.queue_free()
  return false
 var valid=_smack3d_find_skeleton(candidate)!=null and _smack3d_has_skinned_mesh(candidate)
 var animation_player=_smack3d_find_animation_player(candidate)
 valid=valid and animation_player!=null and not animation_player.get_animation_list().is_empty()
 candidate.free()
 return valid

func _smack3d_sync_roster():
 if smack3d_world==null or smack_character_roster.is_empty():
  return
 var player_index=clampi(smack_selected_character,0,smack_character_roster.size()-1)
 var enemy_index=posmod(abs(smack_opponent_name.hash()),smack_character_roster.size())
 if enemy_index==player_index:
  enemy_index=posmod(enemy_index+1,smack_character_roster.size())
 if player_index!=smack3d_player_style_index:
  if not smack3d_player.is_empty():
   var old_player:Node3D=smack3d_player["root"]
   old_player.queue_free()
  var player_style:Dictionary=smack_character_roster[player_index]
  var player_model_path="res://assets/wrestlers/player/wrestler_player.glb"
  var enemy_model_path="res://assets/wrestlers/opponents/wrestler_opponent_01.glb"
  # Switch to rigged characters as a pair. This prevents a mixed rigged/procedural
  # match from entering the animation path that expects both fighters to share a rig.
  if not _smack3d_is_valid_wrestler_asset(player_model_path) or not _smack3d_is_valid_wrestler_asset(enemy_model_path):
   player_model_path=""
  smack3d_player=_smack3d_build_fighter(smack3d_world,player_style.shirt,player_style.skin,_smack3d_roster_variant(player_style),player_model_path)
  smack3d_player_style_index=player_index
 if enemy_index!=smack3d_enemy_style_index:
  if not smack3d_enemy.is_empty():
   var old_enemy:Node3D=smack3d_enemy["root"]
   old_enemy.queue_free()
  var enemy_style:Dictionary=smack_character_roster[enemy_index]
  var enemy_model_path="res://assets/wrestlers/opponents/wrestler_opponent_01.glb"
  var player_model_path="res://assets/wrestlers/player/wrestler_player.glb"
  if not _smack3d_is_valid_wrestler_asset(player_model_path) or not _smack3d_is_valid_wrestler_asset(enemy_model_path):
   enemy_model_path=""
  smack3d_enemy=_smack3d_build_fighter(smack3d_world,enemy_style.shirt.darkened(0.08),enemy_style.skin,_smack3d_roster_variant(enemy_style),enemy_model_path)
  smack3d_enemy_style_index=enemy_index

func _smack3d_material(color:Color,metallic:float=0.0,roughness:float=0.72)->StandardMaterial3D:
 var material=StandardMaterial3D.new()
 material.albedo_color=color
 material.metallic=metallic
 material.roughness=roughness
 return material

func _smack3d_sphere(parent:Node3D,at:Vector3,scale:Vector3,material:Material)->MeshInstance3D:
 var mesh=SphereMesh.new()
 mesh.radius=0.5
 mesh.height=1.0
 mesh.radial_segments=32
 mesh.rings=20
 var part=MeshInstance3D.new()
 part.mesh=mesh
 part.material_override=material
 part.position=at
 part.scale=scale
 parent.add_child(part)
 return part

func _smack3d_capsule(parent:Node3D,at:Vector3,radius:float,height:float,material:Material)->MeshInstance3D:
 var mesh=CapsuleMesh.new()
 mesh.radius=radius
 mesh.height=maxf(height,radius*2.0)
 mesh.radial_segments=24
 mesh.rings=12
 var part=MeshInstance3D.new()
 part.mesh=mesh
 part.material_override=material
 part.position=at
 parent.add_child(part)
 return part

func _smack3d_spawn_effect(effect_kind:String,screen_x:float,effect_color:Color):
 if smack3d_world==null:
  return
 var effect_root=Node3D.new()
 effect_root.name="SmackImpactEffect"
 effect_root.position=Vector3(lerpf(-2.05,2.05,clampf((screen_x-110.0)/740.0,0.0,1.0)),1.05,0.42)
 smack3d_world.add_child(effect_root)
 var glow=StandardMaterial3D.new()
 glow.albedo_color=Color(effect_color.r,effect_color.g,effect_color.b,0.92)
 glow.emission_enabled=true
 glow.emission=effect_color
 glow.emission_energy_multiplier=2.2
 glow.shading_mode=BaseMaterial3D.SHADING_MODE_UNSHADED
 glow.transparency=BaseMaterial3D.TRANSPARENCY_ALPHA
 var ring_mesh=TorusMesh.new()
 ring_mesh.inner_radius=0.12 if effect_kind=="finisher" else 0.085
 ring_mesh.outer_radius=0.19 if effect_kind=="finisher" else 0.14
 ring_mesh.rings=12
 ring_mesh.ring_segments=28
 var ring=MeshInstance3D.new()
 ring.mesh=ring_mesh
 ring.material_override=glow
 ring.rotation.x=PI*0.5
 effect_root.add_child(ring)
 var sparks=[]
 for spark_i in range(8):
  var angle=TAU*float(spark_i)/8.0
  var spark=_smack3d_sphere(effect_root,Vector3(cos(angle)*0.18,sin(angle)*0.18,0.015),Vector3.ONE*(0.075 if effect_kind=="finisher" else 0.052),glow)
  sparks.append(spark)
 smack3d_effects.append({"root":effect_root,"ring":ring,"material":glow,"sparks":sparks,"life":0.42 if effect_kind=="impact" else 0.72,"duration":0.42 if effect_kind=="impact" else 0.72,"kind":effect_kind})

func _smack3d_update_effects(dt:float):
 for effect_i in range(smack3d_effects.size()-1,-1,-1):
  var effect:Dictionary=smack3d_effects[effect_i]
  effect.life=float(effect.life)-dt
  var duration=maxf(0.01,float(effect.duration))
  var progress=clampf(1.0-float(effect.life)/duration,0.0,1.0)
  var effect_root:Node3D=effect.root
  var ring:MeshInstance3D=effect.ring
  var glow:StandardMaterial3D=effect.material
  effect_root.scale=Vector3.ONE*lerpf(0.35,1.85,progress)
  ring.rotation.z+=dt*2.4
  var alpha=1.0-progress
  glow.albedo_color=Color(glow.emission.r,glow.emission.g,glow.emission.b,alpha)
  glow.emission_energy_multiplier=2.2*(1.0-progress)
  var sparks:Array=effect.sparks
  for spark_i in range(sparks.size()):
   var spark:MeshInstance3D=sparks[spark_i]
   var angle=TAU*float(spark_i)/float(sparks.size())
   var distance=0.18+progress*(0.42 if str(effect.kind)=="finisher" else 0.25)
   spark.position=Vector3(cos(angle)*distance,sin(angle)*distance,0.015)
  if float(effect.life)<=0.0:
   effect_root.queue_free()
   smack3d_effects.remove_at(effect_i)

func _smack3d_build_fighter(parent:Node3D,shirt_color:Color,skin_color:Color,variant:int,asset_path:String="")->Dictionary:
 # Prefer an imported, rigged GLB whenever the asset exists.
 if not asset_path.is_empty() and ResourceLoader.exists(asset_path):
  var packed=load(asset_path) as PackedScene
  if packed!=null:
   var model=packed.instantiate()
   if model is Node3D:
    var rig_root:Node3D=model
    var rig_skeleton=_smack3d_find_skeleton(rig_root)
    var rigged_mesh=_smack3d_has_skinned_mesh(rig_root)
    var rig_anim=_smack3d_find_animation_player(rig_root)
    var has_clips=rig_anim!=null and rig_anim.get_animation_list().size()>0
    if rig_skeleton!=null and rigged_mesh and has_clips:
     rig_root.name="RiggedWrestler_%d"%variant
     parent.add_child(rig_root)
     return {"root":rig_root,"rigged":true,"skeleton":rig_skeleton,"animation_player":rig_anim,"animation_cache":{},"animation_loop_cache":{}}
    push_warning("SmackDown: GLB must contain Skeleton3D, skinned mesh, and AnimationPlayer with clips: "+asset_path)
    model.queue_free()
 # Keep a compatibility fallback only when an imported GLB is missing or fails rig validation.
 var root=Node3D.new()
 root.name="Wrestler3D_%d"%variant
 parent.add_child(root)
 var shirt=_smack3d_material(shirt_color,0.04,0.58)
 var shirt_dark=_smack3d_material(shirt_color.darkened(0.32),0.02,0.68)
 var skin=_smack3d_material(skin_color,0.0,0.78)
 var skin_light=_smack3d_material(skin_color.lightened(0.12),0.0,0.72)
 var shorts=_smack3d_material(Color("#171f2d") if variant%2==0 else shirt_color.darkened(0.42),0.02,0.65)
 var boots=_smack3d_material(Color("#101722"),0.12,0.48)
 var hair=_smack3d_material(Color("#171923") if variant%2==0 else Color("#39252a"),0.0,0.88)
 var eye=_smack3d_material(Color("#15151b"),0.0,0.45)
 # Distinct silhouettes: compact striker, athletic default and broad heavyweight.
 var body_width=1.0
 var body_height=1.0
 var limb_width=1.0
 if variant==2:
  body_width=1.24
  body_height=1.04
  limb_width=1.22
 elif variant==1:
  body_width=0.88
  body_height=1.08
  limb_width=0.88
 _smack3d_sphere(root,Vector3(0,1.00,0),Vector3(0.67*body_width,0.42,0.48),shorts)
 var torso=Node3D.new()
 torso.position=Vector3(0,1.12,0)
 root.add_child(torso)
 _smack3d_sphere(torso,Vector3(0,0.39,0),Vector3(0.72*body_width,0.91*body_height,0.43),shirt)
 _smack3d_sphere(torso,Vector3(0,0.68,0.015),Vector3(0.91*body_width,0.43,0.47),shirt)
 _smack3d_sphere(torso,Vector3(0,0.29,0.025),Vector3(0.57*body_width,0.43,0.39),shirt_dark)
 _smack3d_sphere(torso,Vector3(0,0.78,-0.005),Vector3(0.68*body_width,0.28,0.40),shirt)
 _smack3d_sphere(torso,Vector3(0,0.88,-0.015),Vector3(0.35*body_width,0.22,0.30),shirt)
 _smack3d_capsule(torso,Vector3(0,0.96,0),0.105,0.24,skin)
 var head=Node3D.new()
 head.position=Vector3(0,2.16*body_height,0)
 root.add_child(head)
 _smack3d_sphere(head,Vector3(0,0,0),Vector3(0.43,0.54,0.39),skin)
 _smack3d_sphere(head,Vector3(0,0.20,-0.015),Vector3(0.45,0.30,0.40),hair)
 _smack3d_sphere(head,Vector3(0,0.30,0.08),Vector3(0.40,0.18,0.36),hair)
 for side in [-1.0,1.0]:
  _smack3d_sphere(head,Vector3(side*0.105,0.035,0.188),Vector3(0.045,0.025,0.025),eye)
  _smack3d_sphere(head,Vector3(side*0.105,0.083,0.185),Vector3(0.060,0.018,0.035),hair)
  _smack3d_sphere(head,Vector3(side*0.205,-0.04,0.02),Vector3(0.09,0.12,0.10),skin_light)
 # Facial structure: nose bridge, cheek line and mouth give the profile more definition.
 _smack3d_sphere(head,Vector3(0,-0.045,0.235),Vector3(0.075,0.105,0.095),skin_light)
 _smack3d_sphere(head,Vector3(0,-0.205,0.205),Vector3(0.125,0.025,0.045),shirt_dark)
 # Layered hair locks and a rear hair mass avoid a single smooth helmet silhouette.
 for lock in range(5):
  var lock_x=(float(lock)-2.0)*0.115
  _smack3d_sphere(head,Vector3(lock_x,0.285,0.015),Vector3(0.105,0.19,0.15),hair)
 _smack3d_sphere(head,Vector3(0,0.02,-0.285),Vector3(0.30,0.34,0.15),hair)
 var arms=[]
 var elbows=[]
 for side in [-1.0,1.0]:
  var shoulder=Node3D.new()
  shoulder.position=Vector3(side*0.43*body_width,1.82*body_height,0)
  root.add_child(shoulder)
  _smack3d_sphere(shoulder,Vector3.ZERO,Vector3(0.34*limb_width,0.31,0.34),shirt)
  _smack3d_sphere(shoulder,Vector3(0,-0.12,0.015),Vector3(0.235*limb_width,0.34,0.27),shirt)
  _smack3d_capsule(shoulder,Vector3(0,-0.22,0),0.145*limb_width,0.55,shirt)
  var elbow=Node3D.new()
  elbow.position=Vector3(0,-0.47,0)
  shoulder.add_child(elbow)
  _smack3d_sphere(elbow,Vector3.ZERO,Vector3(0.205,0.20,0.21),skin)
  _smack3d_sphere(elbow,Vector3(0,-0.12,0.015),Vector3(0.17*limb_width,0.25,0.19),skin)
  _smack3d_sphere(elbow,Vector3(0,-0.39,0.015),Vector3(0.145,0.20,0.15),skin)
  _smack3d_capsule(elbow,Vector3(0,-0.22,0),0.115*limb_width,0.52,skin_light)
  _smack3d_sphere(elbow,Vector3(0,-0.46,0.02),Vector3(0.18,0.19,0.17),skin)
  _smack3d_sphere(elbow,Vector3(0,-0.49,0.035),Vector3(0.17,0.11,0.16),boots)
  # Contrasting wrist tape adds a clear wrestling-kit detail.
  _smack3d_capsule(elbow,Vector3(0,-0.37,0.02),0.125,0.14,shirt_dark)
  arms.append(shoulder)
  elbows.append(elbow)
 var legs=[]
 var knees=[]
 for side in [-1.0,1.0]:
  var hip=Node3D.new()
  hip.position=Vector3(side*0.19,0.99,0)
  root.add_child(hip)
  _smack3d_sphere(hip,Vector3(0,-0.13,0),Vector3(0.31,0.34,0.35),shorts)
  _smack3d_sphere(hip,Vector3(0,-0.31,0.005),Vector3(0.235*limb_width,0.39,0.27),skin)
  _smack3d_capsule(hip,Vector3(0,-0.35,0),0.17*limb_width,0.72,skin)
  var knee=Node3D.new()
  knee.position=Vector3(0,-0.68,0)
  hip.add_child(knee)
  _smack3d_sphere(knee,Vector3.ZERO,Vector3(0.235,0.22,0.25),skin)
  _smack3d_sphere(knee,Vector3(0,-0.025,0.205),Vector3(0.17,0.15,0.065),shirt_dark)
  _smack3d_sphere(knee,Vector3(0,-0.25,-0.025),Vector3(0.19,0.30,0.21),skin_light)
  _smack3d_capsule(knee,Vector3(0,-0.25,0),0.13,0.60,skin)
  _smack3d_capsule(knee,Vector3(0,-0.53,0.055),0.16,0.32,boots)
  _smack3d_sphere(knee,Vector3(0,-0.67,0.12),Vector3(0.25,0.15,0.39),boots)
  legs.append(hip)
  knees.append(knee)
 return {"root":root,"torso":torso,"head":head,"arms":arms,"elbows":elbows,"legs":legs,"knees":knees,"body_width":body_width,"body_height":body_height}

func _smack3d_find_skeleton(node:Node)->Skeleton3D:
 if node is Skeleton3D:
  return node as Skeleton3D
 for child in node.get_children():
  var found=_smack3d_find_skeleton(child)
  if found!=null:
   return found
 return null

func _smack3d_has_skinned_mesh(node:Node)->bool:
 if node is MeshInstance3D:
  var mesh_instance=node as MeshInstance3D
  if mesh_instance.mesh!=null and mesh_instance.skin!=null:
   return true
 for child in node.get_children():
  if _smack3d_has_skinned_mesh(child):
   return true
 return false

func _smack3d_find_animation_player(node:Node)->AnimationPlayer:
 if node is AnimationPlayer:
  return node as AnimationPlayer
 for child in node.get_children():
  var found=_smack3d_find_animation_player(child)
  if found!=null:
   return found
 return null

func _smack3d_normalize_clip_name(value:String)->String:
 var normalized=value.to_lower()
 normalized=normalized.replace("armature|","")
 normalized=normalized.replace("mixamo.com|","")
 normalized=normalized.replace("_","")
 normalized=normalized.replace("-","")
 normalized=normalized.replace(" ","")
 return normalized

func _smack3d_resolve_animation(player:AnimationPlayer,requested:String,candidates:Array)->String:
 if player==null:
  return ""
 var available=player.get_animation_list()
 for candidate in candidates:
  if player.has_animation(str(candidate)):
   return str(candidate)
 var wanted:Array=[requested]
 for candidate in candidates:
  wanted.append(str(candidate))
 for candidate in wanted:
  var normalized=_smack3d_normalize_clip_name(str(candidate))
  if normalized.is_empty():
   continue
  for clip in available:
   if _smack3d_normalize_clip_name(str(clip))==normalized:
    return str(clip)
 return ""

func _smack3d_configure_animation_loop(player:AnimationPlayer,clip_name:String,requested_state:String)->void:
 if player==null or not player.has_animation(clip_name):
  return
 var clip=player.get_animation(clip_name)
 if clip==null:
  return
 var looping_states=["idle","walk","run","guard","pinned"]
 clip.loop_mode=Animation.LOOP_LINEAR if requested_state in looping_states else Animation.LOOP_NONE

func _smack3d_play_rigged_animation(fighter:Dictionary,animation_name:String)->void:
 if not bool(fighter.get("rigged",false)):
  return
 var player=fighter.get("animation_player") as AnimationPlayer
 if player==null:
  return
 var aliases:Dictionary={
  "idle":["idle","Idle","Armature|Idle","mixamo.com"],
  "walk":["walk","Walk","walking","Armature|Walk"],
  "run":["run","Run","running","Armature|Run"],
  "strike":["punch","Punch","jab","attack","Armature|Punch"],
  "hit":["hit","Hit","fall","Fall","hurt"],
  "guard":["guard","Guard","idle","Idle"],
  "dodge":["dodge","Dodge","roll","Roll"],
  "grapple":["grapple","Grapple","grab","Grab","attack"],
  "lift":["lift","Lift","grapple","Grapple","grab","Grab"],
  "stagger":["stagger","Stagger","hit","Hit","hurt"],
  "pin":["pin","Pin","pinned","Pinned"],
  "slam":["slam","Slam","throw","Throw","fall","Fall"],
  "finisher":["finisher","Finisher","grapple","Grapple","attack"],
  "fall":["fall","Fall","knockdown","Knockdown"],
  "getup":["get_up","getup","GetUp","stand_up","StandUp"],
  "pinned":["pinned","Pinned","fall","Fall"],
  "victory":["victory","Victory","win","Win"],
  "defeat":["defeat","Defeat","lose","Lose","fall","Fall"]
 }
 var candidates:Array=aliases.get(animation_name,[animation_name])
 # Cache clip-name resolution: searching every imported animation on every rendered
 # frame adds avoidable CPU work on Android devices.
 var animation_cache:Dictionary=fighter.get("animation_cache",{})
 var resolved=str(animation_cache.get(animation_name,""))
 if resolved.is_empty():
  resolved=_smack3d_resolve_animation(player,animation_name,candidates)
  if resolved.is_empty():
   resolved=_smack3d_resolve_animation(player,"idle",["idle","Idle"])
  if resolved.is_empty() and player.get_animation_list().size()>0:
   resolved=str(player.get_animation_list()[0])
  animation_cache[animation_name]=resolved
  fighter["animation_cache"]=animation_cache
 if not resolved.is_empty():
  var loop_cache:Dictionary=fighter.get("animation_loop_cache",{})
  if str(loop_cache.get(resolved,""))!=animation_name:
   _smack3d_configure_animation_loop(player,resolved,animation_name)
   loop_cache[resolved]=animation_name
   fighter["animation_loop_cache"]=loop_cache
  var looping_states=["idle","walk","run","guard","pinned"]
  if player.current_animation!=resolved:
   player.play(resolved,0.24)
  elif not player.is_playing() and animation_name in looping_states:
   # Restart a stopped locomotion/stance clip, but never restart a finished one-shot
   # every frame; doing so prevents authored punches, throws and victory poses completing.
   player.play(resolved,0.24)

func _smack3d_update(_dt:float):
 _smack3d_update_effects(_dt)
 if smack3d_viewport==null or smack3d_player.is_empty() or smack3d_enemy.is_empty():
  return
 var player_x=clampf((smack_player.x-310.0)/340.0,-0.2,1.2)
 var enemy_x=clampf((smack_enemy.x-310.0)/340.0,-0.2,1.2)
 var player_root:Node3D=smack3d_player["root"]
 var enemy_root:Node3D=smack3d_enemy["root"]
 var enemy_lift_height=clampf((300.0-smack_enemy.y)*0.012,0.0,0.82)
 player_root.position=Vector3(lerpf(-2.05,0.55,player_x),0,0)
 # Mirror the wrestling simulation's vertical lift into the 3D scene so throws
 # visibly raise the opponent instead of animating only in the 2D overlay.
 enemy_root.position=Vector3(lerpf(-0.55,2.05,enemy_x),enemy_lift_height,0)
 var player_facing=1.0 if smack_enemy.x>=smack_player.x else -1.0
 var enemy_facing=1.0 if smack_player.x>=smack_enemy.x else -1.0
 # Keep both wrestlers mostly facing the broadcast camera; a 90-degree yaw made
 # the imported humanoid meshes appear as thin edge-on silhouettes.
 player_root.rotation.y=0.32*player_facing
 enemy_root.rotation.y=-0.32*enemy_facing
 var moving=absf(analog_axis.x)>0.08
 var enemy_moving=absf(smack_enemy.x-smack_player.x)>95.0 and smack_enemy_anim=="idle"
 if bool(smack3d_player.get("rigged",false)) or bool(smack3d_enemy.get("rigged",false)):
  var player_clip="idle"
  var player_action_states=["strike","hit","guard","dodge","grapple","lift","stagger","pin","slam","fall","getup","pinned","victory","defeat"]
  # Combat actions take priority over locomotion so a moving input cannot cancel a punch,
  # grapple, lift, knockdown, pin, or match-result pose before its authored clip plays.
  if smack_anim in player_action_states:
   player_clip=smack_anim
  elif moving:
   player_clip="walk"
  var enemy_clip="walk" if enemy_moving else "idle"
  if smack_enemy_anim!="idle":
   enemy_clip=str(smack_enemy_anim)
  _smack3d_play_rigged_animation(smack3d_player,player_clip)
  _smack3d_play_rigged_animation(smack3d_enemy,enemy_clip)
  return
 var player_arms:Array=smack3d_player["arms"]
 var enemy_arms:Array=smack3d_enemy["arms"]
 var player_elbows:Array=smack3d_player["elbows"]
 var enemy_elbows:Array=smack3d_enemy["elbows"]
 var player_legs:Array=smack3d_player["legs"]
 var enemy_legs:Array=smack3d_enemy["legs"]
 var player_knees:Array=smack3d_player["knees"]
 var enemy_knees:Array=smack3d_enemy["knees"]
 var player_torso:Node3D=smack3d_player["torso"]
 var enemy_torso:Node3D=smack3d_enemy["torso"]
 var player_head:Node3D=smack3d_player["head"]
 var enemy_head:Node3D=smack3d_enemy["head"]
 var gait=sin(smack_timer*8.5)*0.42 if moving else sin(smack_timer*2.0)*0.025
 var enemy_gait=sin(smack_timer*7.8+1.2)*0.34 if enemy_moving else sin(smack_timer*2.2+0.7)*0.02
 player_root.scale=Vector3.ONE
 enemy_root.scale=Vector3.ONE
 # Subtle center-of-mass bounce and counter-sway make each step feel planted.
 player_root.position.y=absf(gait)*0.035
 enemy_root.position.y=enemy_lift_height+absf(enemy_gait)*0.028
 player_root.rotation.z=-gait*0.035
 enemy_root.rotation.z=-enemy_gait*0.03
 player_torso.position.y=1.12+absf(gait)*0.055+sin(smack_timer*2.7)*0.018
 enemy_torso.position.y=1.12+absf(enemy_gait)*0.045+sin(smack_timer*2.4+1.0)*0.018
 player_torso.rotation.z=-gait*0.12
 enemy_torso.rotation.z=-enemy_gait*0.10
 player_torso.rotation.y=sin(smack_timer*3.2)*0.025
 enemy_torso.rotation.y=sin(smack_timer*2.9+0.8)*0.022
 player_head.rotation.x=sin(smack_timer*1.7)*0.025
 enemy_head.rotation.x=sin(smack_timer*1.5+0.8)*0.025
 player_head.rotation.z=-gait*0.10
 enemy_head.rotation.z=-enemy_gait*0.08
 for i in range(2):
  var side_sign=1.0 if i==0 else -1.0
  player_arms[i].rotation=Vector3(gait*side_sign,0.0,-0.10*side_sign)
  enemy_arms[i].rotation=Vector3(-gait*side_sign,0.0,0.08*side_sign)
  player_elbows[i].rotation.x=-0.12 if moving else -0.28
  enemy_elbows[i].rotation.x=-0.18
  player_legs[i].rotation.x=-gait*side_sign
  enemy_legs[i].rotation.x=enemy_gait*side_sign
  player_legs[i].rotation.z=side_sign*(0.035+absf(gait)*0.025)
  enemy_legs[i].rotation.z=side_sign*(0.035+absf(enemy_gait)*0.02)
  player_knees[i].rotation.x=maxf(0.0,gait*side_sign)*0.72
  enemy_knees[i].rotation.x=maxf(0.0,-enemy_gait*side_sign)*0.58
  player_knees[i].rotation.z=side_sign*0.018
  enemy_knees[i].rotation.z=side_sign*0.016
 # Distinct neutral stances keep every roster identity readable during the face-off.
 if smack_anim_timer<=0.0:
  match posmod(smack3d_player_style_index,6):
   0:
    player_arms[0].rotation.x=-0.42
    player_arms[1].rotation.x=-0.42
    player_elbows[0].rotation.x=-0.62
    player_elbows[1].rotation.x=-0.62
   1:
    player_arms[0].rotation.x=-0.68
    player_arms[1].rotation.x=-0.34
    player_torso.rotation.z=0.035
   2:
    player_arms[0].rotation.z=-0.13
    player_arms[1].rotation.z=0.13
    player_torso.rotation.x=-0.035
   3:
    player_arms[0].rotation.x=-0.86
    player_arms[1].rotation.x=-0.86
    player_elbows[0].rotation.x=-0.78
    player_elbows[1].rotation.x=-0.78
   4:
    player_arms[0].rotation.x=-0.52
    player_arms[1].rotation.x=-0.72
    player_head.rotation.x=-0.045
   _:
    player_arms[0].rotation.x=-0.78
    player_arms[1].rotation.x=-0.58
 if smack_enemy_anim=="idle":
  match posmod(smack3d_enemy_style_index,6):
   0:
    enemy_arms[0].rotation.x=-0.42
    enemy_arms[1].rotation.x=-0.42
   1:
    enemy_arms[0].rotation.x=-0.34
    enemy_arms[1].rotation.x=-0.68
   2:
    enemy_arms[0].rotation.z=-0.13
    enemy_arms[1].rotation.z=0.13
   3:
    enemy_arms[0].rotation.x=-0.86
    enemy_arms[1].rotation.x=-0.86
   4:
    enemy_arms[0].rotation.x=-0.52
    enemy_arms[1].rotation.x=-0.72
   _:
    enemy_arms[0].rotation.x=-0.78
    enemy_arms[1].rotation.x=-0.58
 var pulse=sin(clampf(smack_anim_timer/0.42,0.0,1.0)*PI)
 player_root.rotation.z=0.0
 player_torso.rotation.x=0.0
 if smack_anim_timer>0.0:
  if smack_anim=="strike":
   player_arms[1].rotation.x=-1.48*pulse
   player_elbows[1].rotation.x=-0.52*pulse
   player_arms[0].rotation.x=0.52*pulse
   player_torso.rotation.x=-0.16*pulse
  elif smack_anim in ["grapple","slam","finisher"]:
   player_arms[0].rotation.x=-0.95*pulse
   player_arms[1].rotation.x=-1.08*pulse
   player_elbows[0].rotation.x=-0.55*pulse
   player_elbows[1].rotation.x=-0.55*pulse
   player_torso.rotation.x=-0.22*pulse
  elif smack_anim=="dodge":
   player_root.rotation.z=0.24*pulse
   player_torso.rotation.x=0.20*pulse
 var enemy_pulse=sin(clampf(smack_enemy_anim_timer/0.58,0.0,1.0)*PI)
 enemy_root.rotation.z=0.0
 enemy_root.scale=Vector3.ONE
 enemy_torso.rotation.x=0.0
 if smack_enemy_anim=="guard":
  enemy_arms[0].rotation.x=-0.95
  enemy_arms[1].rotation.x=-0.95
  enemy_elbows[0].rotation.x=-0.65
  enemy_elbows[1].rotation.x=-0.65
 elif smack_enemy_anim=="stagger":
  enemy_root.rotation.z=0.18*enemy_pulse
  enemy_torso.rotation.x=0.34*enemy_pulse
  enemy_head.rotation.x=-0.22*enemy_pulse
  enemy_arms[0].rotation.x=0.72*enemy_pulse
  enemy_arms[1].rotation.x=-0.58*enemy_pulse
  enemy_elbows[0].rotation.x=-0.48*enemy_pulse
  enemy_elbows[1].rotation.x=-0.32*enemy_pulse
  enemy_legs[0].rotation.x=-0.24*enemy_pulse
  enemy_legs[1].rotation.x=0.20*enemy_pulse
 elif smack_enemy_anim=="strike":
  enemy_arms[1].rotation.x=-1.35*enemy_pulse
  enemy_elbows[1].rotation.x=-0.58*enemy_pulse
  enemy_torso.rotation.x=-0.18*enemy_pulse
 elif smack_enemy_anim=="lift":
  # Height comes from the shared throw simulation above; this branch controls pose only.
  enemy_arms[0].rotation.x=-1.18
  enemy_arms[1].rotation.x=-1.18
  enemy_elbows[0].rotation.x=-0.7
  enemy_elbows[1].rotation.x=-0.7
 elif smack_enemy_anim=="slam":
  enemy_root.rotation.z=0.30*enemy_pulse
  enemy_torso.rotation.x=0.38*enemy_pulse
  enemy_arms[0].rotation.x=0.95
  enemy_arms[1].rotation.x=0.95
 elif smack_enemy_anim in ["fall","pinned"]:
  enemy_root.rotation.z=lerpf(0.12,1.20,1.0-enemy_pulse)
  enemy_root.scale=Vector3(1.0,lerpf(1.0,0.88,1.0-enemy_pulse),1.0)
  enemy_torso.rotation.x=0.18+0.12*enemy_pulse
  enemy_head.rotation.x=-0.16
  enemy_arms[0].rotation.x=0.72
  enemy_arms[1].rotation.x=0.72
  enemy_legs[0].rotation.x=-0.22
  enemy_legs[1].rotation.x=0.28
 elif smack_enemy_anim=="getup":
  enemy_root.rotation.z=0.28*(1.0-enemy_pulse)
  enemy_torso.rotation.x=-0.35*enemy_pulse
 else:
  enemy_root.position.y=0.0
 # Opening presentation: both wrestlers settle into a guarded ready stance.
 if mode=="smackdown" and smack_timer>177.5:
  var intro_blend=clampf((180.0-smack_timer)/2.5,0.0,1.0)
  var entrance_step=sin((1.0-intro_blend)*PI*2.0)
  var entrance_approach=(1.0-intro_blend)*0.34
  # Short ring entrance: step in from each side, swing arms, then square up.
  player_root.position.x-=entrance_approach
  enemy_root.position.x+=entrance_approach
  player_root.position.y=absf(entrance_step)*(1.0-intro_blend)*0.055
  enemy_root.position.y=absf(entrance_step+0.35)*(1.0-intro_blend)*0.045
  player_root.rotation.z=entrance_step*(1.0-intro_blend)*0.035
  enemy_root.rotation.z=-entrance_step*(1.0-intro_blend)*0.03
  for arm_i in range(2):
   var arm_side=1.0 if arm_i==0 else -1.0
   var walk_swing=entrance_step*arm_side*(1.0-intro_blend)
   player_arms[arm_i].rotation.x=lerpf(-0.22+walk_swing*0.48,-0.78,intro_blend)
   enemy_arms[arm_i].rotation.x=lerpf(-0.22-walk_swing*0.42,-0.78,intro_blend)
   player_elbows[arm_i].rotation.x=lerpf(-0.16,-0.58,intro_blend)
   enemy_elbows[arm_i].rotation.x=lerpf(-0.16,-0.58,intro_blend)
   player_legs[arm_i].rotation.x=entrance_step*arm_side*(1.0-intro_blend)*0.42
   enemy_legs[arm_i].rotation.x=-entrance_step*arm_side*(1.0-intro_blend)*0.38
  player_torso.rotation.x=lerpf(-0.12,-0.06,intro_blend)
  enemy_torso.rotation.x=lerpf(-0.12,-0.06,intro_blend)
  player_head.rotation.x=-0.035*(1.0-intro_blend)
  enemy_head.rotation.x=-0.035*(1.0-intro_blend)
 # Post-match victory / defeat presentation.
 if mode=="smack_finish":
  player_root.position.y=0.0
  enemy_root.position.y=0.0
  player_root.rotation.z=0.0
  enemy_root.rotation.z=0.0
  var celebration_breath=sin(smack_finish_pose_time*2.6)
  var celebration_pulse=maxf(0.0,sin(smack_finish_pose_time*1.8))
  if smack_winner:
   player_root.position.y=0.025+absf(celebration_breath)*0.025
   player_torso.rotation.x=-0.10-0.035*celebration_breath
   player_head.rotation.x=-0.08+0.025*celebration_breath
   player_torso.rotation.y=0.025*sin(smack_finish_pose_time*1.3)
   player_arms[0].rotation.x=-2.35-0.16*celebration_pulse
   player_arms[1].rotation.x=-2.35-0.16*celebration_pulse
   player_torso.rotation.z=0.0
   player_head.rotation.x=-0.08
   for pose_i in range(2):
    player_arms[pose_i].rotation.x=-2.45
    player_arms[pose_i].rotation.z=(-0.22 if pose_i==0 else 0.22)
    player_elbows[pose_i].rotation.x=-0.30
    player_legs[pose_i].rotation.x=0.0
    player_knees[pose_i].rotation.x=0.0
   # Signature celebration selected by each wrestler's roster identity.
   var celebration_style=posmod(smack3d_player_style_index,6)
   var celebration_wave=sin(smack_finish_pose_time*2.0)
   match celebration_style:
    0:
     player_arms[0].rotation.x=-2.55-0.22*maxf(0.0,celebration_wave)
     player_arms[1].rotation.x=-2.55-0.22*maxf(0.0,-celebration_wave)
    1:
     player_arms[0].rotation.x=-1.35
     player_arms[0].rotation.z=-0.72
     player_arms[1].rotation.x=-2.55
    2:
     player_arms[0].rotation.z=-0.48
     player_arms[1].rotation.z=0.48
     player_elbows[0].rotation.x=-0.72
     player_elbows[1].rotation.x=-0.72
    3:
     player_arms[0].rotation.x=-2.65
     player_arms[1].rotation.x=-1.65
     player_torso.rotation.y=0.10
    4:
     player_arms[0].rotation.z=-0.62
     player_arms[1].rotation.z=0.62
     player_arms[0].rotation.x=-2.0
     player_arms[1].rotation.x=-2.0
    _:
     player_arms[0].rotation.x=-2.3-0.18*maxf(0.0,celebration_wave)
     player_arms[1].rotation.x=-2.3-0.18*maxf(0.0,-celebration_wave)
   enemy_root.position.y=0.008+absf(celebration_breath)*0.012
   enemy_torso.rotation.x=0.24+0.025*celebration_breath
   enemy_head.rotation.x=0.20+0.018*celebration_breath
   enemy_root.rotation.z=0.08
   for pose_i in range(2):
    enemy_arms[pose_i].rotation.x=0.48
    enemy_arms[pose_i].rotation.z=(-0.12 if pose_i==0 else 0.12)
    enemy_elbows[pose_i].rotation.x=-0.18
    enemy_legs[pose_i].rotation.x=(-0.16 if pose_i==0 else 0.22)
    enemy_knees[pose_i].rotation.x=0.12
  else:
   enemy_root.position.y=0.025+absf(celebration_breath)*0.025
   enemy_torso.rotation.x=-0.10-0.035*celebration_breath
   enemy_head.rotation.x=-0.08+0.025*celebration_breath
   enemy_torso.rotation.y=0.025*sin(smack_finish_pose_time*1.3)
   enemy_arms[0].rotation.x=-2.35-0.16*celebration_pulse
   enemy_arms[1].rotation.x=-2.35-0.16*celebration_pulse
   for pose_i in range(2):
    enemy_arms[pose_i].rotation.x=-2.45
    enemy_arms[pose_i].rotation.z=(-0.22 if pose_i==0 else 0.22)
    enemy_elbows[pose_i].rotation.x=-0.30
    enemy_legs[pose_i].rotation.x=0.0
    enemy_knees[pose_i].rotation.x=0.0
   var enemy_celebration_style=posmod(smack3d_enemy_style_index,6)
   var enemy_celebration_wave=sin(smack_finish_pose_time*2.0)
   match enemy_celebration_style:
    0:
     enemy_arms[0].rotation.x=-2.55-0.22*maxf(0.0,enemy_celebration_wave)
     enemy_arms[1].rotation.x=-2.55-0.22*maxf(0.0,-enemy_celebration_wave)
    1:
     enemy_arms[0].rotation.x=-1.35
     enemy_arms[0].rotation.z=-0.72
     enemy_arms[1].rotation.x=-2.55
    2:
     enemy_arms[0].rotation.z=-0.48
     enemy_arms[1].rotation.z=0.48
     enemy_elbows[0].rotation.x=-0.72
     enemy_elbows[1].rotation.x=-0.72
    3:
     enemy_arms[0].rotation.x=-2.65
     enemy_arms[1].rotation.x=-1.65
     enemy_torso.rotation.y=0.10
    4:
     enemy_arms[0].rotation.z=-0.62
     enemy_arms[1].rotation.z=0.62
     enemy_arms[0].rotation.x=-2.0
     enemy_arms[1].rotation.x=-2.0
    _:
     enemy_arms[0].rotation.x=-2.3-0.18*maxf(0.0,enemy_celebration_wave)
     enemy_arms[1].rotation.x=-2.3-0.18*maxf(0.0,-enemy_celebration_wave)
   player_root.position.y=0.008+absf(celebration_breath)*0.012
   player_torso.rotation.x=0.24+0.025*celebration_breath
   player_head.rotation.x=0.20+0.018*celebration_breath
   player_root.rotation.z=-0.08
   for pose_i in range(2):
    player_arms[pose_i].rotation.x=0.48
    player_arms[pose_i].rotation.z=(-0.12 if pose_i==0 else 0.12)
    player_elbows[pose_i].rotation.x=-0.18
    player_legs[pose_i].rotation.x=(-0.16 if pose_i==0 else 0.22)
    player_knees[pose_i].rotation.x=0.12
