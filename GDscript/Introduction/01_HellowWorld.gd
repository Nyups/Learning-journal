# Unlike my dear JavaScript, function body aren't stored in {}.
# In godotScript, they're stored next line defined by space
func _ready():
    print("Hello world") # In the function

print("I'm out of the function.") # Out the function (stick to the wall)

#-"func"        : Function declaration
#-"_ready()"    : Special godot function (lifecycle fallback) automatically called,
#                 when a node and it's children entered the scene***
#-"print"       : Console.log equivalent