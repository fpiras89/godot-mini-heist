extends Node2D

var loot_collected: int = 0
var loot_total: int = 0

func _ready() -> void:
	for loot: Loot in get_tree().get_nodes_in_group("loot"):
		loot.collected.connect(_on_loot_collected)
		loot_total += loot.value
	print("Loot: 0 / %d" % loot_total)

func _on_loot_collected(value: int) -> void:
	loot_collected += value
	print("Loot: %d / %d" % [loot_collected, loot_total])
	if loot_collected >= loot_total:
		print("All loot collected!")
