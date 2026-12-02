extends TileMap

var o_or_x = true
var column = 3
var row = 3
var oldest_o_pos = null
var nd_oldest_o_pos = null
var newest_o_pos : Vector2i
var oldest_x_pos = null
var nd_oldest_x_pos = null
var newest_x_pos : Vector2i
var x_pos = []
var o_pos = []

const tictactoe_layer = 1
const tictactoe_id = 1

const win_con = [
	[Vector2i(0,0),Vector2i(1,0),Vector2i(2,0)],
	[Vector2i(0,1),Vector2i(1,1),Vector2i(2,1)],
	[Vector2i(0,2),Vector2i(1,2),Vector2i(2,2)],
	[Vector2i(0,0),Vector2i(0,1),Vector2i(0,2)],
	[Vector2i(1,0),Vector2i(1,1),Vector2i(1,2)],
	[Vector2i(2,0),Vector2i(2,1),Vector2i(2,2)],
	[Vector2i(0,0),Vector2i(1,1),Vector2i(2,2)],
	[Vector2i(0,2),Vector2i(1,1),Vector2i(2,0)]
]

const cell_list ={
	"x1":Vector2i(0,0),
	"x2":Vector2i(1,0),
	"x3":Vector2i(2,0),
	"x4":Vector2i(3,0),
	"x5":Vector2i(4,0),
	"x6":Vector2i(5,0),
	"x7":Vector2i(6,0),
	"x8":Vector2i(0,1),
	"x9":Vector2i(1,1),
	"x10":Vector2i(2,1),
	"x11":Vector2i(3,1),
	"x12":Vector2i(4,1),
	"o1":Vector2i(0,2),
	"o2":Vector2i(1,2),
	"o3":Vector2i(2,2),
	"o4":Vector2i(3,2),
	"o5":Vector2i(4,2),
	"o6":Vector2i(5,2),
	"o7":Vector2i(6,2),
	"o8":Vector2i(0,3),
	"o9":Vector2i(1,3),
	"o10":Vector2i(2,3),
	"o11":Vector2i(3,3),
	"o12":Vector2i(4,3),
	"blank":Vector2i(6,3),
}

func _ready():
	generate()

func _process(delta):
	var mouse_pos = local_to_map(get_local_mouse_position())
	if Input.is_action_just_pressed("reset"):
		get_tree().reload_current_scene()
		print("reseted")
		generate()
	if Input.is_action_just_pressed("click"):
		if o_or_x and if_not_have(mouse_pos):
			check_if_3()
			set_cell(tictactoe_layer,mouse_pos,tictactoe_id,cell_list["o1"])
			oldest_o_pos = nd_oldest_o_pos
			nd_oldest_o_pos = newest_o_pos
			newest_o_pos = mouse_pos
			o_pos.append(mouse_pos)
			#print(oldest_o_pos)
			o_or_x = false
			if check_if_same(o_pos,win_con):
				print("owin")
		elif not o_or_x and if_not_have(mouse_pos):
			check_if_3()
			set_cell(tictactoe_layer,mouse_pos,tictactoe_id,cell_list["x1"])
			oldest_x_pos = nd_oldest_x_pos
			nd_oldest_x_pos = newest_x_pos
			newest_x_pos = mouse_pos
			x_pos.append(mouse_pos)
			#print(oldest_x_pos)
			o_or_x = true
			if check_if_same(x_pos,win_con):
				print("xwin")

func generate():
	for x in range(column):
		for y in range(row):
			set_cell(0,Vector2i(x,y),tictactoe_id,cell_list["blank"])

func if_not_have(mouse_pos):
	return get_cell_source_id(tictactoe_layer,mouse_pos) == -1


func check_if_same(pos_list,set_list):
	pass
	for E1 in set_list:
		var checker = 0
		for E2 in E1:
			for pos in pos_list:
				if pos == E2:
					checker += 1
				if checker == 3:
					return true
	return false
func check_if_3():
	if o_or_x:
		if len(o_pos) >= 3:
			erase_cell(tictactoe_layer,oldest_o_pos)
			o_pos.erase(oldest_o_pos)
	else:
		if len(x_pos) >= 3:
			erase_cell(tictactoe_layer,oldest_x_pos)
			x_pos.erase(oldest_x_pos)









func _on_timer_timeout():
	pass # Replace with function body.
