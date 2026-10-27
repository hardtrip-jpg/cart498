extends Node

#var peer: NodeTunnelPeer

const tube_context : TubeContext = preload("uid://de0eb282sbdf3")

var tube_client := TubeClient.new()

var player_info := {
	"name" : "Name",
	"color" : Color.WHITE
}

var room_id :
	set(x):
		room_id = x
		room_id_updated.emit()
signal room_id_updated

signal player_connected(peer_id, player_info)
signal player_disconnected(peer_id)
signal server_disconnected

func _ready() -> void:
	#TURN
	new_http_client.request_completed.connect(_on_request_completed)
	get_tree().root.add_child.call_deferred(new_http_client)
	
	tube_client.context = tube_context
	get_tree().root.add_child.call_deferred(tube_client)

func tube_create() -> void:
	multiplayer.peer_connected.connect(add_player)
	multiplayer.peer_disconnected.connect(remove_player)
	tube_client.create_session()

func tube_join(session_id : String) -> void:
	multiplayer.connected_to_server.connect(on_connected_to_server)
	tube_client.join_session(session_id)

func add_player(id : int) -> void:
	if id == 1:
		return
	pass

func remove_player(id : int) -> void:
	if id == 1:
		return
	pass

func on_connected_to_server() -> void:
	pass

func on_disconnected_from_server() -> void:
	tube_client.leave_session()
	multiplayer.multiplayer_peer.close()
	multiplayer.multiplayer_peer = null
	
	clear_signals()

func clear_signals() -> void:
	multiplayer.peer_connected.disconnect(add_player)
	multiplayer.peer_disconnected.disconnect(remove_player)
	multiplayer.connected_to_server.disconnect(on_connected_to_server)

func _exit_tree() -> void:
	tube_client.leave_session()


#Host Setup


#Player Setup



#TURN
var new_http_client := HTTPRequest.new()
var temp_ice: Dictionary

func _on_request_completed(_result, _response_code, _headers, body):
	var response: Dictionary = JSON.parse_string(body.get_string_from_utf8())

	if response and response.has("iceServers"):
		temp_ice = response["iceServers"][1]
		tube_client.context.turn_servers.append(temp_ice)
		prints("DEBUG", tube_client.context.turn_servers)

func set_turn_enabled(is_enabled: bool):
	tube_client.context.turn_servers.clear()
	if is_enabled and temp_ice:
		tube_client.context.turn_servers.append(temp_ice)
	elif is_enabled:
		new_http_client.request("https://api.androodev.com/turn")
