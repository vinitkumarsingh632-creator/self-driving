extends Node3D
var population = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _weights():
	return{
		"w_h":[
			[randf_range(-1,1),randf_range(-1,1),randf_range(-1,1)],
			[randf_range(-1,1),randf_range(-1,1),randf_range(-1,1)],
			[randf_range(-1,1),randf_range(-1,1),randf_range(-1,1)],
			[randf_range(-1,1),randf_range(-1,1),randf_range(-1,1)]
		],
		"b_h":[randf_range(-1,1),randf_range(-1,1),randf_range(-1,1),randf_range(-1,1)],
		"w_o":[randf_range(-1,1),randf_range(-1,1),randf_range(-1,1),randf_range(-1,1)],
		"b_o":randf_range(-1,-1),
		"fitness":0,
		"alive":true
	}
	
func _forward(dic,input):
	var result = []
	for i in range(4):
		var w1 = dic["w_h"][i][0] * input[0]
		var w2 = dic["w_h"][i][1] * input[1]
		var w3 = dic["w_h"][i][2] * input[2]
		result.append(tanh(w1 +w2+w3 +dic["b_h"][i]))
	var o1 = dic["w_o"][0] * result[0]
	var o2 = dic["w_o"][1] * result[1]
	var o3 = dic["w_o"][2] * result[2]
	var o4 = dic["w_o"][3] * result[3]
	return tanh(o1+o2+o3+o4+dic["b_o"])

 
