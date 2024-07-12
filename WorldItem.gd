extends InteractableObject

@export var item_name : String

func _interact():
	var item = load("res://Item Data/" + item_name + ".tres")
	print(item)
	GlobalSignals.on_give_player_item.emit(item,1)
	queue_free()
