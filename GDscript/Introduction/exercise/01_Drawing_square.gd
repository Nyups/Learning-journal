# Here the exercise 01 code : drawing a square
func draw_square():
	move_forward(200)
	turn_right(90)
	move_forward(200)
	turn_right(90)
	move_forward(200)
	turn_right(90)
	move_forward(200)


# Here the exercise 02 code : Drawing 3 squares
func draw_square():
	move_forward(200)
	turn_right(90)
	move_forward(200)
	turn_right(90)
	move_forward(200)
	turn_right(90)
	move_forward(200)
	turn_right(90)
	
func draw_three_squares():
	draw_square()
	jump(300, 300)
	draw_square()
	jump(300, 300)
	draw_square()


