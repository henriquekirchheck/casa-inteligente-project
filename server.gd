extends Node

const ESTADO_PATH = "user://casa_estado.json"

func _ready() -> void:
	var simpleroute := HttpRouter.new('/', {
		'get': func(_request: HttpRequest, response: HttpResponse):
			response.send(200, 'hello world')
			return true
	})

	var paramroute := HttpRouter.new('/obj/:id', {
		'get': func(request: HttpRequest, response: HttpResponse):
			owner.call_deferred("toggle", request.parameters['id'])
			response.send(200, "Done")
			return true
	})

	var casa_route := HttpRouter.new('/casa', {
		'get': func(_request: HttpRequest, response: HttpResponse):
			var estado = ler_estado()
			response.send_json(estado)
			return true,
		'post': func(request: HttpRequest, response: HttpResponse):
			var estado = request.body
			salvar_estado(estado)
			response.send_json(estado)
			return true
	})

	var server = HttpServer.new()
	server.port = 3000
	server.register_router(simpleroute)
	server.register_router(paramroute)
	server.register_router(casa_route)
	add_child(server)
	server.start()


func _process(_delta: float) -> void:
	pass


func ler_estado():
	if FileAccess.file_exists(ESTADO_PATH):
		var file = FileAccess.open(ESTADO_PATH, FileAccess.READ)
		var json = file.get_as_text()
		file.close()
		return JSON.parse_string(json)
	return {
		"sala_estar": {"luz": 0},
		"quarto1": {"lampada": 0, "luzBanheiro": 0},
		"quarto2": {"lampada": 0, "luzBanheiro": 0},
		"cozinha": {"luz": 0},
		"varanda": {"luz": 0},
		"area_externa": {"luzesExternas": 0}
	}

func salvar_estado(estado):
	var file = FileAccess.open(ESTADO_PATH, FileAccess.WRITE)
	file.store_string(JSON.stringify(estado, "\t"))
	file.close()
