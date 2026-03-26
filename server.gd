extends Node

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

	var server = HttpServer.new()
	server.register_router(simpleroute)
	server.register_router(paramroute)
	add_child(server)
	server.start()


func _process(_delta: float) -> void:
	pass
