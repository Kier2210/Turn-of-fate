extends Timer


func _on_timer_timeout() -> void:
	is_accepting_input = false
	info_label.text = "Time's up! +0$ — new order"
	order_failed.emit(money)
	
	await get_tree().create_timer(1.0).timeout
	start_next_order()

func _refresh_money_ui() -> void:
	money_label.text = "%d $" % money
