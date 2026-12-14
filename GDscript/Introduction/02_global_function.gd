#-------------------------------------------------------------------------------------------------------------

# [Some GDScript Global Function]
print("Hello")                                  # Print information
prints("Hello", "World")                        # Print with spaces between arguments
print_rich("[b]Hello[/b]")                      # Print formatted text
str(123)                                        # Convert to a string
int("42")                                       # Convert to an integer
float("3.14")                                   # Convert to a Decimal
bool(1)                                         # Convert to a Boolean
len("Hello")                                    # Get length
range(5)                                        # Generate a range
min(5,2)                                        # Return the smallest value amongst provided numbers
max(5, 2)                                       # Return the largest value amongst provided numbers
abs(-10)                                        # Get absolute value
clamp(15, 0, 10)                                # Restrict a Value
Round(3.6)                                      # Round a number
randi()                                         # Random Integer
deg_to_rad(90)                                  # Convert degree value to radian
rad_to_deg(90)                                  # Convert radian value to degree 

#-------------------------------------------------------------------------------------------------------------

# [Some Lifecycle Callbacks]
_init()                                         # When an object is initialized
_enter_tree()                                   # When a node enter the scene tree
_ready()                                        # When the node and it's children are ready
_process(delta)                                 # Every rendered frame
_physics_process(delta)                         # Every physics frame
_input(event)                                   # When an input occurs
_unhandled_input(event)                         # When an input event hasn't been handled elsewhere***
_exit_tree()                                    # When a node exit the scene tree
_notification(what)                             # When godot sends a notification

#-------------------------------------------------------------------------------------------------------------

# [Some Node Methods]
show()                                          # Make a node visible
hide()                                          # Make a node invisible
queue_free()                                    # Schedule a node for deletion
free()                                          # Immediately delete an object
get_parent()                                    # Get the parent nodes
get_children()                                  # Get child nodes
get_node()                                      # Retrieve another node
add_child()                                     # Add a child node
remove_child()                                  # Remove a child node
get_tree()                                      # Access the scene tree
is_inside_tree()                                # Check whether a node is in the scene tree
set_process()                                   # Enable or disable frame processing
rotate(value)                                   # Rotate the target (use radians value(0-1))

#-------------------------------------------------------------------------------------------------------------