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
# We can write an if we go :
var health = 50

if health > 0:
    print("PLayer is alive")


# [IF else] statement look like :
var health = 0

if health > 0:
    print("Player is alive")
else:
    print("Player is dead")


# [elif statement] look like :
var health = 50

if health > 75:
    print("Healthy")
elif health > 25:
    print("Injured")
else:
    print("Critical condition")

# Comparison operatos :
#- "=="   :                           Equale to
#- "!="   :                           Not equal to
#- ">"    :                           Greater than
#- "<"    :                           Less than
#- ">="   :                           Greater than or equal
#- "<="   :                           Less than or equal

# [Logical operator]
# We can combine condition like so:
var health = 80
var has_potion = true

if health < 50 and has_potion:
    print("I could drink a potion right now...")

# Operators
# "and"   :                             Both conditions must be true
# "or"    :                             At least one condition must be true
# "not"   :                             Reverses a boolean

#-------------------------------------------------------------------------------------------------------------

# [Switch[Match]]
# GDScript uses a similar structure called "match" :
var character_class = "warrior"

match character_class:
    "warrior":
        print("Uses swords")
    "Mage":
        print("Uses magic")
    "Archer":
        print("Uses bows")
    _: # default when nothing match
        print("Unknown class") 

# We can also combine multiple possibilities :
var day = "Saturday"

match day:
    "Saturday", "Sunday":
        print("Weekend!")
    _:
        print("Weekday!")

#-------------------------------------------------------------------------------------------------------------

# [Loops]
# Execute code repeatedly

# [For Loop]
# To write a for loop we can go like :
for i in range(5):
    print(i) # Output will be : 1 2 3 4 5

# We can also loop through Arrays like so :
var inventory = ["Laptop", "Potion", "Shield"]

for item in inventory:
    print(item)


# [While Loop]
# A loop that repeat as long its condition remain true.
var health = 100

while health > 0:
    health -= 25
    print(health)

#-------------------------------------------------------------------------------------------------------------

# [Function and return values]
# Declaring a function look like so :
func calculate_damage(attack, defense):
    return attack - defense

func _ready():
    var damage = calculate_damage(50, 20)
    print(damage) # Output 30

# We can also specify the return type :
func calculate_damage(attack: int, defense: int) -> int:
    return attack - defense
# This is called Static typing.

#-------------------------------------------------------------------------------------------------------------