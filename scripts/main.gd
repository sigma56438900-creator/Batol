extends Node2D

const VIEW_SIZE := Vector2(960.0, 540.0)
const FLOOR_Y := 488.0
const BALL_START := Vector2(245.0, 414.0)
const HOOP := Vector2(724.0, 274.0)

var ball_position: Vector2 = BALL_START
var ball_velocity := Vector2.ZERO
var aiming := false
var aim_position := BALL_START
var shot_active := false
var score := 0


func _process(delta: float) -> void:
	if shot_active:
		var previous_position := ball_position
		ball_velocity.y += 920.0 * delta
		ball_position += ball_velocity * delta

		if previous_position.x < HOOP.x and ball_position.x >= HOOP.x:
			if ball_position.y > HOOP.y - 20.0 and ball_position.y < HOOP.y + 24.0:
				score += 1
				shot_active = false
				ball_velocity *= 0.25

		if ball_position.y > FLOOR_Y - 18.0 and ball_velocity.y > 0.0:
			ball_position.y = FLOOR_Y - 18.0
			ball_velocity.y *= -0.52
			ball_velocity.x *= 0.82
			if absf(ball_velocity.y) < 65.0:
				shot_active = false
				ball_velocity = Vector2.ZERO

		if ball_position.x > VIEW_SIZE.x + 80.0 or ball_position.y > VIEW_SIZE.y + 100.0:
			_reset_ball()

	queue_redraw()


func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed:
			_begin_aim(event.position)
		else:
			_release_shot(event.position)
	elif event is InputEventScreenDrag and aiming:
		aim_position = event.position
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			_begin_aim(event.position)
		else:
			_release_shot(event.position)
	elif event is InputEventMouseMotion and aiming:
		aim_position = event.position


func _begin_aim(position: Vector2) -> void:
	if shot_active:
		return
	aiming = true
	aim_position = position


func _release_shot(position: Vector2) -> void:
	if not aiming:
		return
	aiming = false
	var impulse := (ball_position - position).limit_length(270.0)
	if impulse.length() < 28.0:
		return
	ball_velocity = impulse * 3.0
	shot_active = true


func _reset_ball() -> void:
	ball_position = BALL_START
	ball_velocity = Vector2.ZERO
	shot_active = false
	aiming = false


func _draw() -> void:
	# Background and court
	draw_rect(Rect2(Vector2.ZERO, VIEW_SIZE), Color("#182b49"))
	draw_rect(Rect2(0.0, 350.0, VIEW_SIZE.x, 190.0), Color("#d8874b"))
	draw_rect(Rect2(0.0, FLOOR_Y, VIEW_SIZE.x, 52.0), Color("#b9683d"))
	draw_line(Vector2(0.0, FLOOR_Y), Vector2(VIEW_SIZE.x, FLOOR_Y), Color("#ffe1ad"), 5.0)
	draw_line(Vector2(0.0, 350.0), Vector2(VIEW_SIZE.x, 350.0), Color("#f4bd7d"), 2.0)
	draw_arc(Vector2(175.0, FLOOR_Y), 130.0, PI, TAU, 48, Color("#ffe1ad"), 3.0)
	draw_line(Vector2(480.0, 350.0), Vector2(480.0, FLOOR_Y), Color("#ffe1ad"), 2.0)

	# Hoop and backboard
	draw_rect(Rect2(HOOP.x + 26.0, HOOP.y - 78.0, 9.0, 104.0), Color("#e9f1f7"))
	draw_line(HOOP + Vector2(-4.0, 0.0), HOOP + Vector2(43.0, 0.0), Color("#f45b52"), 7.0)
	draw_line(HOOP + Vector2(0.0, 5.0), HOOP + Vector2(9.0, 40.0), Color("#f4f4f4"), 2.0)
	draw_line(HOOP + Vector2(43.0, 5.0), HOOP + Vector2(34.0, 40.0), Color("#f4f4f4"), 2.0)
	draw_line(HOOP + Vector2(9.0, 40.0), HOOP + Vector2(34.0, 40.0), Color("#f4f4f4"), 2.0)

	# Player
	draw_circle(Vector2(178.0, 414.0), 25.0, Color("#f3c6a0"))
	draw_circle(Vector2(169.0, 410.0), 3.0, Color("#26364d"))
	draw_circle(Vector2(187.0, 410.0), 3.0, Color("#26364d"))
	draw_line(Vector2(178.0, 440.0), Vector2(178.0, 482.0), Color("#48b8a5"), 23.0)
	draw_line(Vector2(178.0, 453.0), Vector2(205.0, 431.0), Color("#f3c6a0"), 11.0)
	draw_line(Vector2(178.0, 482.0), Vector2(162.0, 487.0), Color("#26364d"), 9.0)
	draw_line(Vector2(178.0, 482.0), Vector2(194.0, 487.0), Color("#26364d"), 9.0)

	# Basketball
	draw_circle(ball_position, 18.0, Color("#f28b32"))
	draw_arc(ball_position, 18.0, 0.0, TAU, 32, Color("#6b371e"), 2.0)
	draw_line(ball_position + Vector2(-15.0, -7.0), ball_position + Vector2(15.0, 7.0), Color("#6b371e"), 2.0)
	draw_line(ball_position + Vector2(-7.0, 15.0), ball_position + Vector2(7.0, -15.0), Color("#6b371e"), 2.0)

	# Aim guide
	if aiming:
		draw_line(ball_position, aim_position, Color("#fff1a8"), 3.0)
		draw_circle(aim_position, 6.0, Color("#fff1a8"))

	# HUD
	draw_string(ThemeDB.fallback_font, Vector2(34.0, 54.0), "BATOL", HORIZONTAL_ALIGNMENT_LEFT, -1, 34, Color("#ffffff"))
	draw_string(ThemeDB.fallback_font, Vector2(34.0, 86.0), "SCORE: %d" % score, HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color("#ffe1ad"))
	draw_string(ThemeDB.fallback_font, Vector2(34.0, 126.0), "DRAG BACK AND RELEASE TO SHOOT", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("#d7e5f4"))
	draw_string(ThemeDB.fallback_font, Vector2(34.0, 520.0), "PROTOTYPE  •  GODOT 4.8", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("#f4d0a8"))
