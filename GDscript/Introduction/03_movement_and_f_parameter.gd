extends Node2D

func move_forward(distance): # Declared function with a parameter allowing dynamic value when called (could have been named anything)
    move_local_x(distance) # Move on the X axis (left and right (Horizontal))

func turn_right(angle): # Declared function with a parameter allowing dynamic value when called (could have been named anything)
    rotate(deg_to_rad(angle)) # convert the parameter value (deg_to_rad) and rotate the target in consequence

func run(): # Function to run the previous one (could have been named anything)
    move_forward(200)
    turn_right(90)
    move_forward(120)
    turn_right(90)
    move_forward(200)
    turn_right(90)
    move_forward(120)
    turn_right(90)

# In the end this code draw a rectangle