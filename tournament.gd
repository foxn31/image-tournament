class_name Tournament extends Control

var round_counter:int = 0

var tournament_contestants = {}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	setup_tournament(kh_contestants)

func setup_tournament(contestants):
	round_counter = 1
	tournament_contestants = contestants
	generate_bracket(tournament_contestants.keys())
	update_round_label()
	display_matchup()
	

func update_round_label():
	$RoundLabel.text = "Round %s" % round_counter

var kh_contestants = {
	"Large Body": LARGE_BODY_KHIII,
	"Invisible": INVISIBLE_KH,
	"Defender": DEFENDER_KH,
	"High Soldier": HIGH_SOLDIER_KHIII,
	"Hot Rod": HOT_ROD_KHII,
	"Magnum Loader Red": MAGNUM_LOADER__RED__KHII,
	"Scar": SCAR_KHII,
	"White Mushroom": WHITE_MUSHROOM_KH,
	"Blue Rhapsody": BLUE_RHAPSODY_KH,
	"Angel Star": ANGEL_STAR_KH,
	"Bizarre Archer": BIZARRE_ARCHER_KHIII,
	"Bouncy Wild": BOUNCYWILD_KH,
	"Pirate": PIRATE_KH,
	"Trickmaster": TRICKMASTER_KH,
	"Volcanic Lord": VOLCANIC_LORD_KHII,
	"Guard Armor": GUARD_ARMOR_KH
	}


const LARGE_BODY_KHIII = preload("uid://b0nj5oha8kwow")
const INVISIBLE_KH = preload("uid://cgn5nx1w1afts")
const DEFENDER_KH = preload("uid://dnjpfa7tvwesy")
const HIGH_SOLDIER_KHIII = preload("uid://c4c2p4gpknn5j")
const HOT_ROD_KHII = preload("uid://dx7gcr66leb8j")
const MAGNUM_LOADER__RED__KHII = preload("uid://dq4kt2kaeoqf7")
const SCAR_KHII = preload("uid://3hxojr61ixwy")
const WHITE_MUSHROOM_KH = preload("uid://ci14syq0wuu0p")
const BLUE_RHAPSODY_KH = preload("uid://ciiaoeqjdpc6y")
const ANGEL_STAR_KH = preload("uid://b3mamjcqsm03q")
const BIZARRE_ARCHER_KHIII = preload("uid://dqhlsfntpeggp")
const BOUNCYWILD_KH = preload("uid://b0w7vle8ivwc4")
const PIRATE_KH = preload("uid://gcuf3nbtmk30")
const TRICKMASTER_KH = preload("uid://dhaxm4x30mqnv")
const VOLCANIC_LORD_KHII = preload("uid://y0udxjls2pkd")
const GUARD_ARMOR_KH = preload("uid://hpjqkww07toj")


func process_choice(event:InputEvent, choice:int):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.is_released():
				if not gameover:
					match choice:
						0:
							winners.append(contestant_0)
						1:
							winners.append(contestant_1)
					print("You chose %s" % winners[winners.size()-1])
					advance()

var bracket = []
var winners = []

func generate_bracket(contestant_list):
	bracket = []
	var contestants = contestant_list
	contestants.shuffle()
	for i in range(contestants.size()/2):
		bracket.append([contestants[i*2], contestants[i*2+1]])
	print(bracket)

var matchup_counter = 0
var contestant_0
var contestant_1
var gameover:bool = false
func advance():
	matchup_counter += 1
	if matchup_counter == bracket.size():
		if winners.size() == 1:
			print("The winner is %s" % winners[0])
			gameover = true
			if winners[0] == contestant_0:
				$HBoxContainer/TextureRect2.hide()
			else:
				$HBoxContainer/TextureRect.hide()
			$RoundLabel.text = "Winner!"
		else:
			next_round()
		return
	else:
		display_matchup()

func display_matchup():
	var matchup = bracket[matchup_counter]
	contestant_0 = matchup[0]
	contestant_1 = matchup[1]
	$HBoxContainer/TextureRect.texture = tournament_contestants[contestant_0]
	$HBoxContainer/TextureRect2.texture = tournament_contestants[contestant_1]

func next_round():
	round_counter += 1
	matchup_counter = 0
	generate_bracket(winners)
	winners = []
	display_matchup()
	update_round_label()

func _on_texture_rect_gui_input(event: InputEvent) -> void:
	process_choice(event, 0)
func _on_texture_rect_2_gui_input(event: InputEvent) -> void:
	process_choice(event, 1)
