extends CharacterBody2D

var speed = 100
var player_state 

func _physics_process(delta):
	var direction = Input.get_vector("left","right","up","down") 

	if direction.x == 0 and direction.y == 0 : 
		player_state = "idle"
	elif direction.x != 0 or direction.y != 0 :
		player_state = "walking"
		
	velocity = direction * speed
	move_and_slide()
	player_animation(direction)

func player_animation(direction) :
	if player_state == "idle":
		$AnimatedSprite2D.play("idle")
	if player_state == "walking":
		#print(direction)
		if direction.y == -1 : 
			$AnimatedSprite2D.play("w-walk")
		if direction.y == 1 : 
			$AnimatedSprite2D.play("s-walk")
		if direction.x == -1 : 
			$AnimatedSprite2D.play("a-walk")
		if direction.x == 1 : 
			$AnimatedSprite2D.play("d-walk")	
			
#		đi lên phải 
		if direction.x > 0.5 and direction.y < -0.5 : 
			$AnimatedSprite2D.play("e-walk")	
#		đi xuống phải 
		if direction.x > 0.5 and direction.y > 0.5 : 
			$AnimatedSprite2D.play("sd-walk")	
#		đi xuống trái 
		if direction.x < -0.5 and direction.y > 0.5 : 
			$AnimatedSprite2D.play("as-walk")	
#		đi lên trái 
		if direction.x < -0.5 and direction.y < -0.5 : 
			$AnimatedSprite2D.play("q-walk")	
			
