extends Node

func _ready() -> void:
	var simpleroute := HttpRouter.new('/', {
		'get': func(_request: HttpRequest, response: HttpResponse):
			response.send(200, 'hello world')
			return true
	})

	var paramroute := HttpRouter.new('/:test', {
		'get': func(request: HttpRequest, response: HttpResponse):
			response.send(200, 'hello world %s' % request.parameters['test'])
			return true
	})

	var server = HttpServer.new()
	server.register_router(simpleroute)
	server.register_router(paramroute)
	add_child(server)
	server.start()


func _process(_delta: float) -> void:
	pass
