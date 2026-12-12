extends interactarea

@onready var mybtn=get_node("MyButton") as Button
@onready var anim=get_node("AnimationPlayer") as AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		mybtn.show()
		anim.play("fade_solid")


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		anim.play_backwards("fade_solid")
		await get_tree().create_timer(0.5).timeout
		mybtn.hide()


func _on_button_pressed() -> void:
	Dialogic.start(load(tlstr))
