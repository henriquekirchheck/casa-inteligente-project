extends Node

func toggle(id: String) -> void:
	get_node("%" + id).toggle()
