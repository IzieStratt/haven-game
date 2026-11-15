extends Area2D

func _on_body_entered(body):
	if body is CharacterBody2D:
		Global.won = true
		Global.finish_time = Time.get_ticks_msec()
		get_tree().change_scene_to_file.call_deferred("res://win_screen.tscn")
