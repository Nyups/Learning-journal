#-------------------------------------------------------------------------------------------------------------

# [Variable]
# To declare most variable we go :
var player_name = "Nyun"
var health = 100
var speed = 200.5
var is_alive = true
const i_cannot_change = true            # const is the classic way to declare a variable that doesn't change
@export var player_mood = "happy"       # @export is used when we want to expose a variable in Godot's inspector

# [Modifying Variable]
# We can modify variable value like so :
var health = 100

health = 80
health += 10
health -= 20

print(health) # Output: 70

# We can also explicitly declare type like so :
var player_name: String = "nyun"
var health: int = 100
var speed: float = 200.5
var is_alive: bool = true

# Speaking of type :
#-"int"        :                        Integer                (example: 42)
#-"float"      :                        Decimal number         (example: 3.14)
#-"String"     :                        Text                   (example: "Hello)
#-"bool"       :                        True or False          (example: true / false)
#-"Array"      :                        Collection of value    (example: [1, 2, 3])
#-"Dictionary" :                        Key-value collection   (example: "hp": 100)
#-"Vector2"    :                        2D coordinates         (example: Vector2(10, 20))
#-"Vector3"    :                        3D coordinates         (example: Vector3(10, 20, 30))

#-------------------------------------------------------------------------------------------------------------

# [Arrays]
# To declare Arrays we go  like :
var inventory = ["Laptop", "Energy Drink", "Noodle"]

# We can access the array using their index. (starting from 0)
print(inventory[O]) # Laptop
print(inventory[1]) # Energy Drink

# [Modifying Arrays]
# We can modify Arrays like so :
var bag = ["Laptop", "Energy Drink", "ID"]

bag.append("Candy")             # Add an element (in this case "Candy")
bag.remove_at(0)                # Remove the element at index 0
bag.clear()                     # Remove everything

# [Getting Array Size]
# We can get the current array size(length) like so :
print(bag.size())               # Output: 0 (we cleared sooner)

# [Typed Arrays]
# Just like variable we can explicitly declare an Array type:
var inventory: Array[String] = ["Sword", "Potion"]
var scores: Array[int] = [100, 200, 500]

#-------------------------------------------------------------------------------------------------------------

# [Dictionaries [Object / Key-value collections]]
# To declare a Dictionaries(Object) we go :
var player = {
    "name": "Nyun",
    "health": 100,
    "speed": 200.0,
    "is_alive": true
}

# We can retrieve information using its Keys :
print(player["name"])               # Output: Nyun
print(player["health"])             # Output: 100

# We can also modify them like so :
player["health"] = 80               # Health is now 80
player["level"] = 5                 # Level have been added to the Player libraries

#-------------------------------------------------------------------------------------------------------------

# [If / Else condition]